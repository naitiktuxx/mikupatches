#!/usr/bin/env python3
"""
Independent hook: battery_saver_and_haptics

Implements:
  1. Battery Saver mode toggle in Settings (no separate Blur toggle):
     - Disables GPU/CPU blur across the app (ProgressiveBlurHeaderView,
       floating dock blur, RealtimeBlur, and API 31+ side-card RenderEffect blur),
       replacing them with crisp zero-capture flat surfaces.
     - Simplifies spring/overshoot scale animations to basic lightweight taps.
     - Forces Haptics OFF and automatically grays out the Haptics toggle in
       Settings (mirroring Picture-in-Picture -> Media Player Controls).
  2. Haptics toggle in Settings (directly below Battery Saver):
     - Enables crisp tactile mechanical CLOCK_TICK ("tak-tak") feedback across
       non-player UI interactions: Bottom Dock tabs, Home category tabs, Home
       search bar/buttons, Home "All" pills/headers, Watchlist & History,
       Downloads, Me cards/actions, Dialogs, and Settings rows/toggles.
     - Strictly excluded from video player controls.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


def _find_smali(root: Path, rel_path: str) -> Optional[Path]:
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            candidate = entry / rel_path
            if candidate.is_file():
                return candidate
    return None


def _patch_file(
    path: Optional[Path],
    transform: Callable[[str], Optional[str]],
    *,
    verbose: bool = False,
    tag: str = "",
) -> bool:
    if path is None or not path.is_file():
        return False
    original = path.read_text(encoding="utf-8", errors="ignore")
    updated = transform(original)
    if updated is None or updated == original:
        return False
    path.write_text(updated, encoding="utf-8")
    if verbose and tag:
        print(f"    [OK] {tag} ({path.name})")
    return True


def _patch_myapp(root: Path, verbose: bool) -> bool:
    path = _find_smali(root, "com/mymovie/MyApp.smali")

    def transform(text: str) -> Optional[str]:
        if "MikuFxHelper;->init" in text:
            return None
        anchor = "    iget-object v0, p0, Lcom/mymovie/MyApp;->app:Landroid/app/Application;"
        if anchor not in text:
            return None
        return text.replace(
            anchor,
            anchor + "\n\n    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->init(Landroid/content/Context;)V",
            1,
        )

    return _patch_file(path, transform, verbose=verbose, tag="MyApp MikuFxHelper init")


def _patch_progressive_blur_header(root: Path, verbose: bool) -> bool:
    path = _find_smali(root, "app/patches/ui/ProgressiveBlurHeaderView.smali")

    def transform(text: str) -> Optional[str]:
        if "MikuFxHelper;->isBatterySaverEnabled" in text:
            return None
        updated = text

        # 1. onDraw(Canvas): draw crisp flat scrim and bail when Battery Saver is ON
        draw_anchor = ".method protected onDraw(Landroid/graphics/Canvas;)V\n    .locals 7\n\n    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z\n\n    if-eqz v0, :cond_0\n\n    return-void\n\n    :cond_0"
        if draw_anchor in updated:
            updated = updated.replace(
                draw_anchor,
                draw_anchor
                + "\n\n    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_miku_pb_blur_on\n\n"
                "    invoke-static {p0, p1}, Lapp/patches/ui/MikuFxHelper;->drawBatterySaverFlatHeader(Landroid/view/View;Landroid/graphics/Canvas;)V\n\n"
                "    return-void\n\n"
                "    :cond_miku_pb_blur_on",
                1,
            )

        # 2. onPreDraw(): skip scroll signature & capture completely when Battery Saver is ON
        predraw_anchor = "    if-nez v0, :cond_0\n\n    goto :goto_0\n\n    :cond_0\n    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I"
        if predraw_anchor in updated:
            updated = updated.replace(
                predraw_anchor,
                "    if-nez v0, :cond_0\n\n"
                "    goto :goto_0\n\n"
                "    :cond_0\n"
                "    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_miku_pb_pd_on\n\n"
                "    const/4 v0, 0x1\n\n"
                "    return v0\n\n"
                "    :cond_miku_pb_pd_on\n"
                "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I",
                1,
            )

        # 3. onScrollChanged(): skip invalidating when Battery Saver is ON
        scroll_re = re.compile(
            r"(\.method public onScrollChanged\(\)V\n\s+\.locals \d+\n\n"
            r"    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z\n\n"
            r"    if-nez v0, :cond_0\n)",
        )
        updated = scroll_re.sub(
            r"\g<1>\n"
            "    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :cond_0\n",
            updated,
            count=1,
        )

        return updated if updated != text else None

    return _patch_file(path, transform, verbose=verbose, tag="ProgressiveBlurHeaderView Battery Saver gate")


def _patch_gpu_ui_compat(root: Path, verbose: bool) -> int:
    changes = 0

    # 1. Api31DockDrawable.draw(Canvas)
    dock_draw = _find_smali(root, "app/patches/ui/GpuUiCompat$Api31DockDrawable.smali")

    def transform_dock_draw(text: str) -> Optional[str]:
        if "MikuFxHelper;->isBatterySaverEnabled" in text:
            return None
        anchor = "    :cond_1f\n    iget v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastW:I"
        if anchor not in text:
            return None
        inject = (
            "    :cond_1f\n"
            "    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
            "    move-result-object v7\n\n"
            "    invoke-static {v7}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_dock_blur_on\n\n"
            "    iget v10, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->cornerRadiusPx:F\n\n"
            "    iget v11, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->strokeWidthPx:F\n\n"
            "    move-object v12, v7\n\n"
            "    move-object v7, p1\n\n"
            "    move v8, v2\n\n"
            "    move v9, v3\n\n"
            "    invoke-static/range {v7 .. v12}, Lapp/patches/ui/MikuFxHelper;->drawBatterySaverFlatPill(Landroid/graphics/Canvas;IIFFLandroid/content/Context;)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_dock_blur_on\n"
            "    iget v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastW:I"
        )
        return text.replace(anchor, inject, 1)

    if _patch_file(dock_draw, transform_dock_draw, verbose=verbose, tag="Api31DockDrawable flat pill under Battery Saver"):
        changes += 1

    # 2. Api31RealtimeBlur.draw(...)
    rt_blur = _find_smali(root, "app/patches/ui/GpuUiCompat$Api31RealtimeBlur.smali")

    def transform_rt(text: str) -> Optional[str]:
        if "MikuFxHelper;->isBatterySaverEnabled" in text:
            return None
        anchor = "    :cond_19\n    const/high16 v7, 0x3f800000    # 1.0f"
        if anchor not in text:
            return None
        inject = (
            "    :cond_19\n"
            "    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
            "    move-result-object v7\n\n"
            "    invoke-static {v7}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v7\n\n"
            "    if-eqz v7, :cond_miku_rt_blur_on\n\n"
            "    return v6\n\n"
            "    :cond_miku_rt_blur_on\n"
            "    const/high16 v7, 0x3f800000    # 1.0f"
        )
        return text.replace(anchor, inject, 1)

    if _patch_file(rt_blur, transform_rt, verbose=verbose, tag="Api31RealtimeBlur Battery Saver gate"):
        changes += 1

    return changes


def _patch_dock_style_patch(root: Path, verbose: bool) -> bool:
    path = _find_smali(root, "app/patches/ui/DockStylePatch.smali")

    def transform(text: str) -> Optional[str]:
        if "MikuFxHelper" in text:
            return None
        updated = text

        # 1. onTouch(View, MotionEvent): fire crisp tak haptic on ACTION_DOWN; skip bounce animation if Battery Saver ON
        down_anchor = "    if-nez p2, :cond_3c\n"
        if down_anchor in updated:
            down_inject = (
                "    if-nez p2, :cond_3c\n\n"
                "    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V\n\n"
                "    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
                "    move-result-object p2\n\n"
                "    invoke-static {p2}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
                "    move-result p2\n\n"
                "    if-eqz p2, :cond_miku_dock_anim_down\n\n"
                "    goto :goto_62\n\n"
                "    :cond_miku_dock_anim_down\n"
            )
            updated = updated.replace(down_anchor, down_inject, 1)

        # 2. In onPreDraw(): skip 32ms continuous GPU invalidation / CPU blur capture when Battery Saver is ON
        gpu_tick_anchor = "    :cond_gpu_bg_ok\n    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J"
        if gpu_tick_anchor in updated:
            updated = updated.replace(
                gpu_tick_anchor,
                "    :cond_gpu_bg_ok\n"
                "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->ctx:Landroid/content/Context;\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_miku_dock_gpu_tick\n\n"
                "    return v2\n\n"
                "    :cond_miku_dock_gpu_tick\n"
                "    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J",
                1,
            )

        legacy_anchor = "    :cond_legacy_dock\n"
        if legacy_anchor in updated:
            updated = updated.replace(
                legacy_anchor,
                "    :cond_legacy_dock\n"
                "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->ctx:Landroid/content/Context;\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_miku_dock_legacy_blur\n\n"
                "    return v2\n\n"
                "    :cond_miku_dock_legacy_blur\n",
                1,
            )

        return updated if updated != text else None

    return _patch_file(path, transform, verbose=verbose, tag="DockStylePatch Haptics + Battery Saver")


def _patch_bounce_and_compose(root: Path, verbose: bool) -> int:
    changes = 0

    # 1. BounceAnimationHelper.animateBounce(View)
    b0 = _find_smali(root, "com/miku/animation/BounceAnimationHelper.smali")

    def tf_b0(text: str) -> Optional[str]:
        if "MikuFxHelper" in text:
            return None
        anchor = "    :cond_0\n    :try_start_0"
        if anchor not in text:
            return None
        return text.replace(
            anchor,
            "    :cond_0\n"
            "    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V\n\n"
            "    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_b0_anim\n\n"
            "    return-void\n\n"
            "    :cond_miku_b0_anim\n"
            "    :try_start_0",
            1,
        )

    if _patch_file(b0, tf_b0, verbose=verbose, tag="BounceAnimationHelper animateBounce Haptics + Battery Saver"):
        changes += 1

    # 2 & 3. BounceAnimationHelper$2 & $3 onTouch(View, MotionEvent)
    for rel in (
        "com/miku/animation/BounceAnimationHelper$2.smali",
        "com/miku/animation/BounceAnimationHelper$3.smali",
    ):
        bp = _find_smali(root, rel)

        def tf_touch(text: str) -> Optional[str]:
            if "MikuFxHelper" in text:
                return None
            anchor = "    if-nez p2, :cond_up_or_cancel\n\n    :try_start_0"
            if anchor not in text:
                return None
            return text.replace(
                anchor,
                "    if-nez p2, :cond_up_or_cancel\n\n"
                "    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V\n\n"
                "    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
                "    move-result-object p2\n\n"
                "    invoke-static {p2}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
                "    move-result p2\n\n"
                "    if-eqz p2, :cond_miku_touch_anim\n\n"
                "    goto/16 :cond_exit\n\n"
                "    :cond_miku_touch_anim\n"
                "    :try_start_0",
                1,
            )

        if _patch_file(bp, tf_touch, verbose=verbose, tag=f"{rel} Haptics + Battery Saver"):
            changes += 1

    # 4. ComposeBounceIndication$Node.pressDown()
    cn = _find_smali(root, "app/patches/ui/ComposeBounceIndication$Node.smali")

    def tf_cn(text: str) -> Optional[str]:
        if "MikuFxHelper" in text:
            return None
        anchor = ".method public pressDown()V\n    .locals 3\n"
        if anchor not in text:
            return None
        return text.replace(
            anchor,
            anchor
            + "\n    invoke-static {}, Lapp/patches/ui/MikuFxHelper;->performTakFromCompose()V\n\n"
            "    const/4 v0, 0x0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_comp_anim\n\n"
            "    return-void\n\n"
            "    :cond_miku_comp_anim\n",
            1,
        )

    if _patch_file(cn, tf_cn, verbose=verbose, tag="ComposeBounceIndication$Node Haptics + Battery Saver"):
        changes += 1

    return changes


def _patch_home_extra_buttons(root: Path, verbose: bool) -> int:
    changes = 0

    # Home Trending/Rank "All >" (tvRankMore) synthetic onClick bridge
    i0 = _find_smali(root, "com/transsion/home/adapter/trending/provider/i0.smali")

    def tf_i0(text: str) -> Optional[str]:
        if "MikuFxHelper;->performTak" in text:
            return None
        anchor = ".method public final onClick(Landroid/view/View;)V\n    .locals 2\n"
        if anchor not in text:
            return None
        return text.replace(
            anchor,
            anchor + "\n    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V\n",
            1,
        )

    if _patch_file(i0, tf_i0, verbose=verbose, tag="Home section All/More haptic"):
        changes += 1

    return changes


def _patch_setting_switch_adapter(root: Path, verbose: bool) -> bool:
    provider = _find_smali(root, "com/transsion/usercenter/setting/adapter/g.smali")

    def transform(text: str) -> Optional[str]:
        if "Lvw/b;->g()Ljava/lang/String;" in text:
            return None
        anchor = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V"
        )
        if anchor not in text:
            return None
        replacement = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :cond_miku_bs_title\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n\n"
            "    goto :cond_miku_bs_title_done\n\n"
            "    :cond_miku_bs_title\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextWithString(Ljava/lang/CharSequence;)V\n\n"
            "    :cond_miku_bs_title_done"
        )
        return text.replace(anchor, replacement, 1)

    return _patch_file(provider, transform, verbose=verbose, tag="Setting switch custom string title support")


def _patch_setting_activity(root: Path, verbose: bool) -> bool:
    setting_act = _find_smali(root, "com/transsion/usercenter/setting/SettingActivity.smali")
    if setting_act is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "batterySaverItem:Lvw/b;" in text and "hapticsItem:Lvw/b;" in text:
            return None

        updated = text

        # A. Add batterySaverItem and hapticsItem fields
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor + "\n\n.field private batterySaverItem:Lvw/b;\n\n.field private hapticsItem:Lvw/b;",
            1,
        )

        # B. Insert Battery Saver & Haptics switches at the end of toggles (after independent
        #    toggles OLED/NSFW and PiP -> Media Controls, right before Clear Cache).
        has_clear_cache = "\n    # Miku Clear cache block" in updated

        bs_bg = (
            "    sget v13, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
        )
        hap_bg = (
            "    sget v13, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
            if has_clear_cache
            else "    sget v13, Lcom/transsion/baseui/R$drawable;->bg_radius_bottom_6_color_white_6p:I\n\n"
        )

        convert_prev = (
            "\n    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    # Convert preceding toggle row background to middle row (white_6)\n"
            "    invoke-interface {v1}, Ljava/util/List;->size()I\n\n"
            "    move-result v2\n\n"
            "    add-int/lit8 v2, v2, -0x1\n\n"
            "    if-ltz v2, :cond_miku_bs_no_prev\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    check-cast v2, Lvw/b;\n\n"
            "    sget v3, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
            "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-virtual {v2, v3}, Lvw/b;->l(Ljava/lang/Integer;)V\n\n"
            "    :cond_miku_bs_no_prev"
        )

        rows_injection = (
            f"{convert_prev}\n"
            "    # Add Battery Saver toggle switch row (OFF by default)\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/4 v5, 0x0\n\n"
            f"{bs_bg}"
            "    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v7, 0x3\n\n"
            '    const-string v8, "Battery Saver"\n\n'
            "    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;\n\n"
            "    move-result-object v9\n\n"
            "    invoke-virtual {v9}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;\n\n"
            "    move-result-object v9\n\n"
            '    const-string v10, "hi"\n\n'
            "    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v9\n\n"
            "    if-eqz v9, :cond_miku_bs_en\n\n"
            '    const-string v8, "\\u092c\\u0948\\u091f\\u0930\\u0940 \\u0938\\u0947\\u0935\\u0930"\n\n'
            "    :cond_miku_bs_en\n"
            "    const/4 v9, 0x0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v10\n\n"
            "    const/4 v11, 0x1\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->batterySaverItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
            "    # Add Haptics toggle switch row (directly below Battery Saver; grayed when Battery Saver ON)\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/4 v5, 0x0\n\n"
            f"{hap_bg}"
            "    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v7, 0x3\n\n"
            '    const-string v8, "Haptics"\n\n'
            "    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;\n\n"
            "    move-result-object v9\n\n"
            "    invoke-virtual {v9}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;\n\n"
            "    move-result-object v9\n\n"
            '    const-string v10, "hi"\n\n'
            "    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v9\n\n"
            "    if-eqz v9, :cond_miku_hap_en\n\n"
            '    const-string v8, "\\u0939\\u0948\\u092a\\u094d\\u091f\\u093f\\u0915\\u094d\\u0938"\n\n'
            "    :cond_miku_hap_en\n"
            "    const/4 v9, 0x0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isHapticsEffectiveEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v10\n\n"
            "    const/4 v11, 0x1\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->hapticsItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        cache_block_anchor = "\n    # Miku Clear cache block"
        hide_login_anchor = "\n    # Hide login button"
        oled_anchor = (
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->oledModeItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )
        if cache_block_anchor in updated:
            updated = updated.replace(cache_block_anchor, rows_injection + "\n" + cache_block_anchor, 1)
        elif hide_login_anchor in updated:
            updated = updated.replace(hide_login_anchor, rows_injection + "\n" + hide_login_anchor, 1)
        elif oled_anchor in updated:
            updated = updated.replace(oled_anchor, oled_anchor + "\n" + rows_injection, 1)
        else:
            raise RuntimeError("Anchor for Battery Saver / Haptics not found in SettingActivity.initData()")

        # C. Sync Battery Saver & Haptics items on onResume()
        resume_re = re.compile(
            r"(\.method public onResume\(\)V\n\s+\.locals )(\d+)(.*?)(    return-void\n\.end method)",
            re.DOTALL,
        )
        m_res = resume_re.search(updated)
        if not m_res:
            raise RuntimeError("onResume method not found in SettingActivity.smali")
        new_locals = max(int(m_res.group(2)), 2)
        sync_code = (
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->batterySaverItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_bs_resume_done\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    :cond_miku_bs_resume_done\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->hapticsItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_hap_resume_done\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isHapticsEffectiveEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    :cond_miku_hap_resume_done\n"
        )
        updated = (
            updated[: m_res.start()]
            + f"{m_res.group(1)}{new_locals}{m_res.group(3)}{sync_code}{m_res.group(4)}"
            + updated[m_res.end() :]
        )

        # D. Intercept Battery Saver & Haptics clicks in g1() + perform tak on enabled Settings rows
        click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
        if click_anchor not in updated:
            raise RuntimeError("Click handler anchor not found in SettingActivity.g1")

        media_guard = ""
        if "mediaControlsItem:Lvw/b;" in updated:
            media_guard = (
                "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->mediaControlsItem:Lvw/b;\n\n"
                "    if-ne p1, v0, :cond_miku_other_row_tak\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isAutoPipEnabled(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_miku_skip_row_tak\n\n"
                "    :cond_miku_other_row_tak\n"
            )
            skip_tak_label = "    :cond_miku_skip_row_tak\n"
        else:
            skip_tak_label = ""

        click_injection = (
            "    :cond_0\n"
            "    check-cast p1, Lvw/b;\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->batterySaverItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_bs_skip\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->toggleBatterySaver(Landroid/content/Context;)Z\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->hapticsItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_bs_click_done\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isHapticsEffectiveEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    :cond_miku_bs_click_done\n"
            "    return-void\n\n"
            "    :cond_miku_bs_skip\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->hapticsItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_hap_skip\n\n"
            "    const/4 v1, 0x0\n\n"
            "    invoke-static {p0, v1}, Lapp/patches/ui/MikuFxHelper;->toggleHaptics(Landroid/content/Context;Landroid/view/View;)Z\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_hap_skip\n"
            f"{media_guard}"
            "    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->performTakGlobal(Landroid/content/Context;)V\n\n"
            f"{skip_tak_label}"
        )
        updated = updated.replace(click_anchor, click_injection, 1)

        return updated

    return _patch_file(setting_act, transform, verbose=verbose, tag="SettingActivity Battery Saver & Haptics switches")


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying battery_saver_and_haptics hook...")

    changes = 0
    if _patch_myapp(root, verbose):
        changes += 1
    if _patch_progressive_blur_header(root, verbose):
        changes += 1
    changes += _patch_gpu_ui_compat(root, verbose)
    if _patch_dock_style_patch(root, verbose):
        changes += 1
    changes += _patch_bounce_and_compose(root, verbose)
    changes += _patch_home_extra_buttons(root, verbose)
    if _patch_setting_switch_adapter(root, verbose):
        changes += 1
    if _patch_setting_activity(root, verbose):
        changes += 1

    if verbose:
        print(f"  [OK] battery_saver_and_haptics applied across {changes} edit(s)")
    return changes > 0
