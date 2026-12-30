#!/usr/bin/env python3
"""
Independent hook: gpu_acceleration_predictive_back

1. Ensures full GPU hardware acceleration across Miku UI, blurs, shimmer layouts,
   banners, and button animations without unnecessary changes.
2. Hardens Android 7 (API 24) through Android 17 (API 37) compatibility:
   - Eliminates deprecated RenderScript usage in RealtimeBlurView on all APIs.
   - Upgrades DockStylePatch and RealtimeBlurView to GPU RenderNode + RenderEffect
     on API 31+ (Android 12-17) and hardware-bitmap-safe GPU-clipped fallbacks on
     API 24-30 (Android 7-11).
   - Caches static frames in ProgressiveBlurHeaderView$Api31Helper to avoid
     redundant ViewPager2 re-recording on non-scrolling frames.
   - Caches static Interpolator instances in BounceAnimationHelper and
     ComposeBounceIndication to eliminate per-touch GC churn.
3. Implements Predictive Back gestures (Android 13-17 / API 33-37):
   - Enables android:enableOnBackInvokedCallback="true" in AndroidManifest.xml.
   - Migrates MainActivity back handling to PredictiveBackHelper so the first
     swipe shows the "Tap again to exit" prompt with a smooth GPU preview and
     the second swipe triggers the native predictive back-to-launcher animation.
   - Syncs player & search OnBackPressedCallbacks with actual fullscreen/substate
     so normal detail/search screens use native cross-activity predictive back,
     while fullscreen players & search substates play interactive GPU swipe previews.
   - Adds interactive GPU swipe-down predictive back previews to BaseDialog sheets.
"""

from __future__ import annotations

import os
import re
from pathlib import Path
from typing import Callable, Optional


def _read(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="ignore")


def _write(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")


def _patch_file(
    root: Path,
    rel_path: str,
    transform: Callable[[str], Optional[str]],
    *,
    verbose: bool = False,
    tag: str = "",
) -> bool:
    path = root / rel_path
    if not path.is_file():
        return False
    original = _read(path)
    updated = transform(original)
    if updated is None or updated == original:
        return False
    _write(path, updated)
    if verbose and tag:
        print(f"    [OK] {tag} ({rel_path})")
    return True


def _find_smali_rel(root: Path, class_rel: str) -> Optional[str]:
    """Locate a smali file across smali/ and smali_classes* directories."""
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            candidate = entry / class_rel
            if candidate.is_file():
                return f"{entry.name}/{class_rel}"
    return None


def _bump_min_locals(method_body: str, min_locals: int) -> str:
    m = re.search(r"^(\s*\.locals\s+)(\d+)", method_body, re.MULTILINE)
    if m:
        cur = int(m.group(2))
        if cur < min_locals:
            return method_body[:m.start(2)] + str(min_locals) + method_body[m.end(2):]
    return method_body


# ---------------------------------------------------------------------------
# 1. AndroidManifest.xml (GPU acceleration + Predictive Back opt-in)
# ---------------------------------------------------------------------------


def _patch_manifest(root: Path, verbose: bool) -> int:
    def transform(text: str) -> Optional[str]:
        updated = text
        # Normalize any hardwareAccelerated="false" -> "true"
        updated = re.sub(
            r'android:hardwareAccelerated="false"',
            'android:hardwareAccelerated="true"',
            updated,
        )
        # Normalize any enableOnBackInvokedCallback="false" -> "true"
        updated = re.sub(
            r'android:enableOnBackInvokedCallback="false"',
            'android:enableOnBackInvokedCallback="true"',
            updated,
        )

        # Ensure <application ...> has both attributes
        app_match = re.search(r"<application\b([^>]*)>", updated)
        if app_match:
            attrs = app_match.group(1)
            new_attrs = attrs
            if "android:hardwareAccelerated=" not in new_attrs:
                new_attrs += ' android:hardwareAccelerated="true"'
            if "android:enableOnBackInvokedCallback=" not in new_attrs:
                new_attrs += ' android:enableOnBackInvokedCallback="true"'
            if new_attrs != attrs:
                updated = (
                    updated[: app_match.start(1)]
                    + new_attrs
                    + updated[app_match.end(1) :]
                )
        return updated

    return 1 if _patch_file(root, "AndroidManifest.xml", transform, verbose=verbose, tag="Manifest GPU & Predictive Back") else 0


# ---------------------------------------------------------------------------
# 2. Remove android:layerType="software" from XML layouts
# ---------------------------------------------------------------------------


def _patch_layouts(root: Path, verbose: bool) -> int:
    res_dir = root / "res"
    if not res_dir.is_dir():
        return 0
    count = 0
    for xml_path in res_dir.glob("layout*/*.xml"):
        text = _read(xml_path)
        if 'android:layerType="software"' not in text:
            continue
        updated = re.sub(r'\s+android:layerType="software"', "", text)
        if updated != text:
            _write(xml_path, updated)
            count += 1
            if verbose:
                print(f"    [OK] Removed software layerType ({xml_path.relative_to(root)})")
    return count


# ---------------------------------------------------------------------------
# 3. Shimmer widgets & BlurredSectorView
# ---------------------------------------------------------------------------


def _patch_shimmer_and_sector(root: Path, verbose: bool) -> int:
    changed = 0
    shimmer_classes = [
        "com/transsion/baseui/widget/shimmer/ShimmerFrameLayout.smali",
        "com/transsion/baseui/widget/shimmer/ShimmerConstraintLayout.smali",
        "com/transsion/baseui/widget/shimmer/ShimmerLinearLayout.smali",
        "com/transsion/shorttv/base/widget/shimmer/ShimmerFrameLayout.smali",
        "com/transsion/shorttv/base/widget/shimmer/ShimmerConstraintLayout.smali",
        "com/transsion/shorttv/base/widget/shimmer/ShimmerLinearLayout.smali",
        "com/transsion/shorttv_pugc/base/widget/shimmer/ShimmerFrameLayout.smali",
        "com/transsion/shorttv_pugc/base/widget/shimmer/ShimmerConstraintLayout.smali",
        "com/transsion/shorttv_pugc/base/widget/shimmer/ShimmerLinearLayout.smali",
    ]

    def upgrade_shimmer(text: str) -> Optional[str]:
        pattern = re.compile(
            r"(\.method private a\(Landroid/content/Context;Landroid/util/AttributeSet;\)V.*?"
            r"const/4 v0, )0x1(\s+const/4 v1, 0x0\s+invoke-virtual \{p0, v0, v1\}, Landroid/view/View;->setLayerType\(ILandroid/graphics/Paint;\)V)",
            re.DOTALL,
        )
        updated, n = pattern.subn(r"\g<1>0x2\g<2>", text, count=1)
        return updated if n > 0 else None

    for cls_rel in shimmer_classes:
        rel = _find_smali_rel(root, cls_rel)
        if rel and _patch_file(root, rel, upgrade_shimmer, verbose=verbose, tag="Shimmer hardware layer"):
            changed += 1

    sector_rel = _find_smali_rel(root, "com/transsion/baseui/widget/BlurredSectorView.smali")
    if sector_rel:
        def fix_sector(text: str) -> Optional[str]:
            if ".method protected onDraw(Landroid/graphics/Canvas;)V\n    .locals 12\n\n    return-void" not in text:
                return None
            # Switch LAYER_TYPE_SOFTWARE (v1=1) -> LAYER_TYPE_NONE (0) when neutralized
            updated = re.sub(
                r"(invoke-virtual \{p0, )v1(, v3\}, Landroid/view/View;->setLayerType\(ILandroid/graphics/Paint;\)V)",
                r"const/4 v1, 0x0\n\n    \g<1>v1\g<2>",
                text,
                count=1,
            )
            return updated if updated != text else None

        if _patch_file(root, sector_rel, fix_sector, verbose=verbose, tag="BlurredSectorView drop software layer"):
            changed += 1

    return changed


# ---------------------------------------------------------------------------
# 4. RealtimeBlurView: Drop RenderScript + GPU RenderEffect on API 31+
# ---------------------------------------------------------------------------


def _patch_realtime_blur(root: Path, verbose: bool) -> int:
    changed = 0
    rt_rel = _find_smali_rel(root, "com/github/mmin18/widget/RealtimeBlurView.smali")
    if rt_rel:
        def transform_rt(text: str) -> Optional[str]:
            if "gpuHolder:[Ljava/lang/Object;" in text:
                return None
            updated = text

            # Add gpuHolder field
            updated = updated.replace(
                ".field private final o:Landroid/view/ViewTreeObserver$OnPreDrawListener;\n",
                ".field private final o:Landroid/view/ViewTreeObserver$OnPreDrawListener;\n\n.field private gpuHolder:[Ljava/lang/Object;\n",
                1,
            )

            # Initialize gpuHolder in constructor
            updated = updated.replace(
                "    iput-object p1, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->j:Landroid/graphics/Paint;\n\n    return-void",
                "    iput-object p1, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->j:Landroid/graphics/Paint;\n\n"
                "    const/4 p1, 0x1\n\n    new-array p1, p1, [Ljava/lang/Object;\n\n"
                "    iput-object p1, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->gpuHolder:[Ljava/lang/Object;\n\n    return-void",
                1,
            )

            # Replace getBlurImpl() to return com.github.mmin18.widget.d directly (no RenderScript)
            updated = re.sub(
                r"^\.method protected getBlurImpl\(\)Lcom/github/mmin18/widget/c;.*?^\.end method",
                ".method protected getBlurImpl()Lcom/github/mmin18/widget/c;\n"
                "    .locals 1\n\n"
                "    new-instance v0, Lcom/github/mmin18/widget/d;\n\n"
                "    invoke-direct {v0}, Lcom/github/mmin18/widget/d;-><init>()V\n\n"
                "    return-object v0\n"
                ".end method",
                updated,
                count=1,
                flags=re.MULTILINE | re.DOTALL,
            )

            # Upgrade onDraw() to use GPU RenderEffect on API 31+
            ondraw_pat = re.compile(
                r"^\.method protected onDraw\(Landroid/graphics/Canvas;\)V.*?^\.end method",
                re.MULTILINE | re.DOTALL,
            )
            ondraw_new = (
                ".method protected onDraw(Landroid/graphics/Canvas;)V\n"
                "    .locals 7\n\n"
                "    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/GpuUiCompat;->shouldUseApi31RealtimeBlur(Landroid/view/View;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_cpu\n\n"
                "    iget-object v2, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->m:Landroid/view/View;\n\n"
                "    if-eqz v2, :cond_cpu\n\n"
                "    iget v3, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->c:F\n\n"
                "    iget v4, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->a:F\n\n"
                "    iget v5, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->b:I\n\n"
                "    iget-object v6, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->gpuHolder:[Ljava/lang/Object;\n\n"
                "    move-object v0, p0\n\n"
                "    move-object v1, p1\n\n"
                "    invoke-static/range {v0 .. v6}, Lapp/patches/ui/GpuUiCompat;->drawRealtimeBlurApi31(Landroid/view/View;Landroid/graphics/Canvas;Landroid/view/View;FFI[Ljava/lang/Object;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_cpu\n\n"
                "    return-void\n\n"
                "    :cond_cpu\n"
                "    iget-object v0, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->g:Landroid/graphics/Bitmap;\n\n"
                "    iget v1, p0, Lcom/github/mmin18/widget/RealtimeBlurView;->b:I\n\n"
                "    invoke-virtual {p0, p1, v0, v1}, Lcom/github/mmin18/widget/RealtimeBlurView;->k(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;I)V\n\n"
                "    return-void\n"
                ".end method"
            )
            updated, n = ondraw_pat.subn(ondraw_new, updated, count=1)
            return updated if n > 0 else None

        if _patch_file(root, rt_rel, transform_rt, verbose=verbose, tag="RealtimeBlurView API31 GPU & no RenderScript"):
            changed += 1

    rt_predraw_rel = _find_smali_rel(root, "com/github/mmin18/widget/RealtimeBlurView$a.smali")
    if rt_predraw_rel:
        def transform_predraw(text: str) -> Optional[str]:
            if "shouldUseApi31RealtimeBlur" in text:
                return None
            marker = ".method public onPreDraw()Z\n    .locals 11\n"
            if marker not in text:
                return None
            inject = (
                ".method public onPreDraw()Z\n"
                "    .locals 11\n\n"
                "    iget-object v0, p0, Lcom/github/mmin18/widget/RealtimeBlurView$a;->a:Lcom/github/mmin18/widget/RealtimeBlurView;\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/GpuUiCompat;->shouldUseApi31RealtimeBlur(Landroid/view/View;)Z\n\n"
                "    move-result v1\n\n"
                "    if-eqz v1, :cond_legacy_rt\n\n"
                "    invoke-virtual {v0}, Landroid/view/View;->isShown()Z\n\n"
                "    move-result v1\n\n"
                "    if-eqz v1, :cond_rt_ret_true\n\n"
                "    invoke-virtual {v0}, Landroid/view/View;->invalidate()V\n\n"
                "    :cond_rt_ret_true\n"
                "    const/4 v0, 0x1\n\n"
                "    return v0\n\n"
                "    :cond_legacy_rt\n"
            )
            return text.replace(marker, inject, 1)

        if _patch_file(root, rt_predraw_rel, transform_predraw, verbose=verbose, tag="RealtimeBlurView$a skip CPU predraw on API 31+"):
            changed += 1

    return changed


# ---------------------------------------------------------------------------
# 5. DockStylePatch: API 31+ GPU RenderEffect + API 24-30 pill outline & safe capture
# ---------------------------------------------------------------------------


def _patch_dock_style(root: Path, verbose: bool) -> int:
    dock_rel = _find_smali_rel(root, "app/patches/ui/DockStylePatch.smali")
    if not dock_rel:
        return 0

    def transform_dock(text: str) -> Optional[str]:
        if "gpuDrawable:Landroid/graphics/drawable/Drawable;" in text:
            return None
        updated = text

        # 1. Add gpuDrawable field
        updated = updated.replace(
            ".field private outputDrawable:Landroid/graphics/drawable/BitmapDrawable;\n",
            ".field private gpuDrawable:Landroid/graphics/drawable/Drawable;\n\n.field private outputDrawable:Landroid/graphics/drawable/BitmapDrawable;\n",
            1,
        )

        # 2. In init(): apply GPU pill outline + create Api31DockDrawable
        init_hook_target = "    :goto_49\n    iget-object v0, p0, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;"
        if init_hook_target not in updated:
            return None
        init_hook_repl = (
            "    :goto_49\n"
            "    iget-object v0, p0, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    iget v1, p0, Lapp/patches/ui/DockStylePatch;->cornerRadiusPx:F\n\n"
            "    invoke-static {v0, v1}, Lapp/patches/ui/GpuUiCompat;->applyPillOutline(Landroid/view/View;F)V\n\n"
            "    iget-object v0, p0, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    const v1, -0x3fedede8\n\n"
            "    iget v2, p0, Lapp/patches/ui/DockStylePatch;->cornerRadiusPx:F\n\n"
            "    iget v3, p0, Lapp/patches/ui/DockStylePatch;->strokeWidthPx:F\n\n"
            "    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/GpuUiCompat;->createDockGlassDrawable(Landroid/view/View;IFF)Landroid/graphics/drawable/Drawable;\n\n"
            "    move-result-object v0\n\n"
            "    iput-object v0, p0, Lapp/patches/ui/DockStylePatch;->gpuDrawable:Landroid/graphics/drawable/Drawable;\n\n"
            "    if-eqz v0, :cond_no_gpu_dock\n\n"
            "    iget-object v1, p0, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V\n\n"
            "    :cond_no_gpu_dock\n"
            "    iget-object v0, p0, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;"
        )
        updated = updated.replace(init_hook_target, init_hook_repl, 1)
        # Ensure init() has .registers >= 5 (v0..v3 locals + p0)
        init_reg_m = re.search(r"(\.method private init\(\)V\s+\.registers )(\d+)", updated)
        if init_reg_m and int(init_reg_m.group(2)) < 5:
            updated = (
                updated[: init_reg_m.start(2)] + "5" + updated[init_reg_m.end(2) :]
            )

        # 3. In onPreDraw(): fast GPU path when gpuDrawable != null, and sibling+safe capture on API < 31
        predraw_anchor = "    :cond_2e\n    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;"
        if predraw_anchor not in updated:
            return None
        gpu_fast_path = (
            "    :cond_2e\n"
            "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->gpuDrawable:Landroid/graphics/drawable/Drawable;\n\n"
            "    if-eqz v0, :cond_legacy_dock\n\n"
            "    iget-object v3, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    invoke-virtual {v3}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;\n\n"
            "    move-result-object v3\n\n"
            "    if-eq v3, v0, :cond_gpu_bg_ok\n\n"
            "    iget-object v3, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    invoke-virtual {v3, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V\n\n"
            "    :cond_gpu_bg_ok\n"
            "    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J\n\n"
            "    move-result-wide v3\n\n"
            "    iget-wide v7, v1, Lapp/patches/ui/DockStylePatch;->lastActiveMs:J\n\n"
            "    sub-long v7, v3, v7\n\n"
            "    const-wide/16 v9, 0x258\n\n"
            "    cmp-long v0, v7, v9\n\n"
            "    if-gez v0, :cond_gpu_idle_iv\n\n"
            "    const-wide/16 v7, 0x20\n\n"
            "    goto :goto_gpu_iv\n\n"
            "    :cond_gpu_idle_iv\n"
            "    const-wide/16 v7, 0x1f4\n\n"
            "    :goto_gpu_iv\n"
            "    iget-wide v5, v1, Lapp/patches/ui/DockStylePatch;->lastBlurTime:J\n\n"
            "    sub-long v5, v3, v5\n\n"
            "    cmp-long v0, v5, v7\n\n"
            "    if-ltz v0, :cond_gpu_done\n\n"
            "    iput-wide v3, v1, Lapp/patches/ui/DockStylePatch;->lastBlurTime:J\n\n"
            "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    invoke-virtual {v0}, Landroid/view/View;->invalidate()V\n\n"
            "    :cond_gpu_done\n"
            "    return v2\n\n"
            "    :cond_legacy_dock\n"
            "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/GpuUiCompat;->findDockBackdropSibling(Landroid/view/View;)Landroid/view/View;\n\n"
            "    move-result-object v0\n\n"
            "    if-nez v0, :cond_37\n\n"
            "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;"
        )
        updated = updated.replace(predraw_anchor, gpu_fast_path, 1)

        # In legacy capture (API < 31): only setAlpha(0/1) if we didn't find a sibling, and use safeCaptureView
        old_capture = (
            "    iput-boolean v2, v1, Lapp/patches/ui/DockStylePatch;->isCapturingBlur:Z\n\n"
            "    .line 269\n"
            "    iget-object v6, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    const/4 v9, 0x0\n\n"
            "    invoke-virtual {v6, v9}, Landroid/view/View;->setAlpha(F)V\n\n"
            "    .line 272\n"
            "    const/high16 v6, 0x3f800000    # 1.0f\n\n"
            "    :try_start_a0\n"
            "    iget-object v10, v1, Lapp/patches/ui/DockStylePatch;->blurCanvas:Landroid/graphics/Canvas;\n\n"
            "    invoke-virtual {v10}, Landroid/graphics/Canvas;->save()I\n\n"
            "    move-result v10\n\n"
            "    .line 273\n"
            "    iget-object v11, v1, Lapp/patches/ui/DockStylePatch;->blurCanvas:Landroid/graphics/Canvas;\n\n"
            "    const/16 v12, 0x8\n\n"
            "    int-to-float v12, v12\n\n"
            "    div-float v12, v6, v12\n\n"
            "    invoke-virtual {v11, v12, v12}, Landroid/graphics/Canvas;->scale(FF)V\n\n"
            "    .line 274\n"
            "    iget-object v11, v1, Lapp/patches/ui/DockStylePatch;->blurCanvas:Landroid/graphics/Canvas;\n\n"
            "    neg-float v8, v8\n\n"
            "    neg-float v5, v5\n\n"
            "    invoke-virtual {v11, v8, v5}, Landroid/graphics/Canvas;->translate(FF)V\n\n"
            "    .line 275\n"
            "    iget-object v5, v1, Lapp/patches/ui/DockStylePatch;->blurCanvas:Landroid/graphics/Canvas;\n\n"
            "    invoke-virtual {v0, v5}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V\n\n"
            "    .line 276\n"
            "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->blurCanvas:Landroid/graphics/Canvas;\n\n"
            "    invoke-virtual {v0, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V\n"
            "    :try_end_c1\n"
            "    .catchall {:try_start_a0 .. :try_end_c1} :catchall_c2\n\n"
            "    goto :goto_c3\n\n"
            "    .line 277\n"
            "    :catchall_c2\n"
            "    move-exception v0\n\n"
            "    .line 279\n"
            "    :goto_c3\n"
            "    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
            "    invoke-virtual {v0, v6}, Landroid/view/View;->setAlpha(F)V"
        )
        if old_capture in updated:
            new_capture = (
                "    iput-boolean v2, v1, Lapp/patches/ui/DockStylePatch;->isCapturingBlur:Z\n\n"
                "    const/4 v9, 0x0\n\n"
                "    const/high16 v6, 0x3f800000    # 1.0f\n\n"
                "    iget-object v10, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
                "    invoke-virtual {v10}, Landroid/view/View;->getRootView()Landroid/view/View;\n\n"
                "    move-result-object v10\n\n"
                "    if-ne v0, v10, :cond_skip_hide\n\n"
                "    iget-object v10, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
                "    invoke-virtual {v10, v9}, Landroid/view/View;->setAlpha(F)V\n\n"
                "    :cond_skip_hide\n"
                "    iget-object v11, v1, Lapp/patches/ui/DockStylePatch;->blurCanvas:Landroid/graphics/Canvas;\n\n"
                "    float-to-int v12, v8\n\n"
                "    float-to-int v13, v5\n\n"
                "    const/high16 v14, 0x3e000000    # 0.125f\n\n"
                "    move v15, v14\n\n"
                "    move-object v10, v0\n\n"
                "    invoke-static/range {v10 .. v15}, Lapp/patches/ui/GpuUiCompat;->safeCaptureView(Landroid/view/View;Landroid/graphics/Canvas;IIFF)V\n\n"
                "    iget-object v10, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
                "    invoke-virtual {v10}, Landroid/view/View;->getRootView()Landroid/view/View;\n\n"
                "    move-result-object v10\n\n"
                "    if-ne v0, v10, :cond_skip_restore"
                "\n\n    iget-object v0, v1, Lapp/patches/ui/DockStylePatch;->targetView:Landroid/view/View;\n\n"
                "    invoke-virtual {v0, v6}, Landroid/view/View;->setAlpha(F)V\n\n"
                "    :cond_skip_restore"
            )
            updated = updated.replace(old_capture, new_capture, 1)

        # 4. Cache interpolators in onTouch()
        updated = updated.replace(
            "    new-instance p2, Landroid/view/animation/DecelerateInterpolator;\n\n"
            "    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V",
            "    invoke-static {}, Lapp/patches/ui/GpuUiCompat;->decel()Landroid/view/animation/Interpolator;\n\n"
            "    move-result-object p2",
        )
        updated = updated.replace(
            "    new-instance p2, Landroid/view/animation/OvershootInterpolator;\n\n"
            "    invoke-direct {p2, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V",
            "    invoke-static {}, Lapp/patches/ui/GpuUiCompat;->overshoot()Landroid/view/animation/Interpolator;\n\n"
            "    move-result-object p2",
        )
        return updated

    return 1 if _patch_file(root, dock_rel, transform_dock, verbose=verbose, tag="DockStylePatch API31 GPU & cached interpolators") else 0


# ---------------------------------------------------------------------------
# 6. ProgressiveBlurHeaderView: cache static RenderNodes + safe API 24-30 capture
# ---------------------------------------------------------------------------


def _patch_progressive_blur(root: Path, verbose: bool) -> int:
    changed = 0
    api31_rel = _find_smali_rel(root, "app/patches/ui/ProgressiveBlurHeaderView$Api31Helper.smali")
    if api31_rel:
        def transform_api31(text: str) -> Optional[str]:
            if ".field private dirty:Z" in text:
                return None
            updated = text
            updated = updated.replace(
                ".field private bh:I\n",
                ".field private bh:I\n\n.field private dirty:Z\n",
                1,
            )
            # Initialize dirty = true in constructor & add markDirty()
            updated = updated.replace(
                ".method public constructor <init>()V\n    .locals 0\n\n    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n    return-void\n.end method",
                ".method public constructor <init>()V\n"
                "    .locals 1\n\n"
                "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n"
                "    const/4 v0, 0x1\n\n"
                "    iput-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->dirty:Z\n\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public markDirty()V\n"
                "    .locals 1\n\n"
                "    const/4 v0, 0x1\n\n"
                "    iput-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->dirty:Z\n\n"
                "    return-void\n"
                ".end method",
                1,
            )
            # Mark dirty on size change, skip re-recording when clean and displayLists already exist
            old_rec_start = "    :cond_3\n    iget-object v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->sourceNode:Landroid/graphics/RenderNode;"
            old_rec_end = "    invoke-virtual {v8}, Landroid/graphics/RenderNode;->endRecording()V\n\n    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I"
            if old_rec_start in updated and old_rec_end in updated:
                updated = updated.replace(
                    "    :cond_1\n    iput v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lastW:I",
                    "    :cond_1\n    const/4 v4, 0x1\n\n    iput-boolean v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->dirty:Z\n\n    iput v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lastW:I",
                    1,
                )
                updated = updated.replace(
                    old_rec_start,
                    "    :cond_3\n"
                    "    iget-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lightNode:Landroid/graphics/RenderNode;\n\n"
                    "    iget-object v8, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->heavyNode:Landroid/graphics/RenderNode;\n\n"
                    "    iget-boolean v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->dirty:Z\n\n"
                    "    if-nez v4, :cond_do_rec\n\n"
                    "    invoke-virtual {v7}, Landroid/graphics/RenderNode;->hasDisplayList()Z\n\n"
                    "    move-result v4\n\n"
                    "    if-eqz v4, :cond_do_rec\n\n"
                    "    invoke-virtual {v8}, Landroid/graphics/RenderNode;->hasDisplayList()Z\n\n"
                    "    move-result v4\n\n"
                    "    if-nez v4, :cond_skip_rec\n\n"
                    "    :cond_do_rec\n"
                    "    const/4 v4, 0x0\n\n"
                    "    iput-boolean v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->dirty:Z\n\n"
                    "    iget-object v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->sourceNode:Landroid/graphics/RenderNode;",
                    1,
                )
                updated = updated.replace(
                    old_rec_end,
                    "    invoke-virtual {v8}, Landroid/graphics/RenderNode;->endRecording()V\n\n"
                    "    :cond_skip_rec\n"
                    "    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I",
                    1,
                )
            return updated

        if _patch_file(root, api31_rel, transform_api31, verbose=verbose, tag="ProgressiveBlurHeaderView$Api31Helper RenderNode cache"):
            changed += 1

    pb_rel = _find_smali_rel(root, "app/patches/ui/ProgressiveBlurHeaderView.smali")
    if pb_rel:
        def transform_pb(text: str) -> Optional[str]:
            if "safeCaptureView" in text and "markDirty" in text:
                return None
            updated = text
            # Safe capture for API < 31 (hardware bitmap protection)
            old_draw = (
                "    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;\n\n"
                "    invoke-virtual {v4, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V"
            )
            if old_draw in updated:
                capture_block_pat = re.compile(
                    r"    iget-object v8, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;\s+"
                    r"invoke-virtual \{v8\}, Landroid/graphics/Canvas;->save\(\)I.*?"
                    r"invoke-virtual \{v0, v8\}, Landroid/graphics/Canvas;->restoreToCount\(I\)V",
                    re.DOTALL,
                )
                capture_block_repl = (
                    "    int-to-float v8, v2\n\n"
                    "    int-to-float v9, v0\n\n"
                    "    div-float v11, v8, v9\n\n"
                    "    int-to-float v8, v5\n\n"
                    "    int-to-float v9, v1\n\n"
                    "    div-float v12, v8, v9\n\n"
                    "    iget-object v8, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;\n\n"
                    "    move v9, v6\n\n"
                    "    move v10, v7\n\n"
                    "    move-object v7, v4\n\n"
                    "    invoke-static/range {v7 .. v12}, Lapp/patches/ui/GpuUiCompat;->safeCaptureView(Landroid/view/View;Landroid/graphics/Canvas;IIFF)V"
                )
                updated = capture_block_pat.sub(capture_block_repl, updated, count=1)

            # Call markDirty() on gpuHelper when onPreDraw or onScrollChanged invalidates
            updated = updated.replace(
                "    iput-wide v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastCaptureTime:J\n\n    invoke-virtual {p0}, Landroid/view/View;->invalidate()V",
                "    iput-wide v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastCaptureTime:J\n\n"
                "    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->gpuHelper:Ljava/lang/Object;\n\n"
                "    instance-of v1, v0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;\n\n"
                "    if-eqz v1, :cond_skip_md\n\n"
                "    check-cast v0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;\n\n"
                "    invoke-virtual {v0}, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->markDirty()V\n\n"
                "    :cond_skip_md\n"
                "    invoke-virtual {p0}, Landroid/view/View;->invalidate()V",
                1,
            )
            updated = updated.replace(
                ".method public onScrollChanged()V\n    .locals 1\n\n    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z\n\n    if-nez v0, :cond_0\n\n    invoke-virtual {p0}, Landroid/view/View;->invalidate()V",
                ".method public onScrollChanged()V\n    .locals 2\n\n    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z\n\n    if-nez v0, :cond_0\n\n"
                "    invoke-virtual {p0}, Landroid/view/View;->isShown()Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_0\n\n"
                "    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->gpuHelper:Ljava/lang/Object;\n\n"
                "    instance-of v1, v0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;\n\n"
                "    if-eqz v1, :cond_sc_md\n\n"
                "    check-cast v0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;\n\n"
                "    invoke-virtual {v0}, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->markDirty()V\n\n"
                "    :cond_sc_md\n"
                "    invoke-virtual {p0}, Landroid/view/View;->invalidate()V",
                1,
            )
            return updated

        if _patch_file(root, pb_rel, transform_pb, verbose=verbose, tag="ProgressiveBlurHeaderView safe capture & dirty sync"):
            changed += 1

    return changed


# ---------------------------------------------------------------------------
# 7. BounceAnimationHelper & ComposeBounceIndication cached interpolators
# ---------------------------------------------------------------------------


def _patch_bounce_interpolators(root: Path, verbose: bool) -> int:
    changed = 0
    bounce_files = [
        "com/miku/animation/BounceAnimationHelper.smali",
        "com/miku/animation/BounceAnimationHelper$1.smali",
        "com/miku/animation/BounceAnimationHelper$2.smali",
        "com/miku/animation/BounceAnimationHelper$3.smali",
        "app/patches/ui/ComposeBounceIndication$Node.smali",
    ]

    def replace_interpolators(text: str) -> Optional[str]:
        updated = text
        # DecelerateInterpolator() -> GpuUiCompat.decel()
        updated = re.sub(
            r"new-instance (v\d+|p\d+), Landroid/view/animation/DecelerateInterpolator;\s+"
            r"invoke-direct \{\1\}, Landroid/view/animation/DecelerateInterpolator;-><init>\(\)V",
            r"invoke-static {}, Lapp/patches/ui/GpuUiCompat;->decel()Landroid/view/animation/Interpolator;\n\n    move-result-object \1",
            updated,
        )
        # OvershootInterpolator(F) -> GpuUiCompat.overshoot() or overshootSubtle()
        def _repl_overshoot(m: re.Match) -> str:
            reg = m.group(1)
            const_val = m.group(2)
            # Subtle if < 2.6f (1.15f / 1.8f / 2.2f), else standard 3.2f
            fn = "overshootSubtle" if const_val in ("0x3f933333", "0x3fe66666", "0x400ccccd") else "overshoot"
            return (
                f"invoke-static {{}}, Lapp/patches/ui/GpuUiCompat;->{fn}()Landroid/view/animation/Interpolator;\n\n"
                f"    move-result-object {reg}"
            )

        updated = re.sub(
            r"new-instance (v\d+|p\d+), Landroid/view/animation/OvershootInterpolator;\s+"
            r"const(?:/16)? (?:v\d+|p\d+), (0x[0-9a-fA-F]+)[^\n]*\s+"
            r"invoke-direct \{\1, (?:v\d+|p\d+)\}, Landroid/view/animation/OvershootInterpolator;-><init>\(F\)V",
            _repl_overshoot,
            updated,
        )
        return updated if updated != text else None

    for cls_rel in bounce_files:
        rel = _find_smali_rel(root, cls_rel)
        if rel and _patch_file(root, rel, replace_interpolators, verbose=verbose, tag="Cached GPU bounce interpolators"):
            changed += 1

    return changed


# ---------------------------------------------------------------------------
# 8. Predictive Back Integration
# ---------------------------------------------------------------------------


def _patch_main_activity_back(root: Path, verbose: bool) -> int:
    rel = _find_smali_rel(root, "com/transsion/subroom/activity/MainActivity.smali")
    if not rel:
        return 0

    def transform(text: str) -> Optional[str]:
        if "selectMainTab(I)V" in text and "onMainTabSelected" in text:
            return None
        updated = text

        # Add MainBackDelegate interface
        if "PredictiveBackHelper$MainBackDelegate" not in updated:
            updated = updated.replace(
                ".implements Lvl/b;\n",
                ".implements Lvl/b;\n.implements Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;\n",
                1,
            )

        # Install PredictiveBackHelper in onCreate right after super.onCreate
        updated = updated.replace(
            "    invoke-super {p0, p1}, Lcom/transsion/baseui/activity/BaseActivity;->onCreate(Landroid/os/Bundle;)V\n",
            "    invoke-super {p0, p1}, Lcom/transsion/baseui/activity/BaseActivity;->onCreate(Landroid/os/Bundle;)V\n\n"
            "    invoke-static {p0, p0}, Lapp/patches/ui/PredictiveBackHelper;->installMainBack(Landroidx/activity/ComponentActivity;Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;)V\n",
            1,
        )

        # Record initial tab in e1(List) right after P1(v0, v2)
        e1_pat = re.compile(
            r"(\.method private final e1\(Ljava/util/List;\)V.*?"
            r"invoke-direct \{p0, v0, v2\}, Lcom/transsion/subroom/activity/MainActivity;->P1\(Landroidx/fragment/app/Fragment;Ljava/lang/String;\)V)",
            re.DOTALL,
        )
        e1_repl = (
            r"\1\n\n"
            r"    iget v1, p0, Lcom/transsion/subroom/activity/MainActivity;->f:I\n\n"
            r"    instance-of v2, v0, Lcom/transsion/home/fragment/home/HomeFragment;\n\n"
            r"    invoke-static {p0, v1, v2}, Lapp/patches/ui/PredictiveBackHelper;->onMainTabSelected(Landroidx/activity/ComponentActivity;IZ)V"
        )
        updated = e1_pat.sub(e1_repl, updated, count=1)

        # Record tab selection in z1(TabLayout$Tab) right after BottomTabType.HOME comparison
        z1_pat = re.compile(
            r"(\.method private final z1\(Lcom/google/android/material/tabs/TabLayout\$Tab;\)V.*?"
            r"sget-object v4, Lcom/transsion/home/enum/BottomTabType;->HOME:Lcom/transsion/home/enum/BottomTabType;\s+"
            r"invoke-virtual \{v4\}, Lcom/transsion/home/enum/BottomTabType;->getValue\(\)Ljava/lang/String;\s+"
            r"move-result-object v5\s+"
            r"invoke-static \{p1, v5\}, Lkotlin/jvm/internal/Intrinsics;->c\(Ljava/lang/Object;Ljava/lang/Object;\)Z\s+"
            r"move-result p1)",
            re.DOTALL,
        )
        z1_repl = (
            r"\1\n\n"
            r"    iget v6, p0, Lcom/transsion/subroom/activity/MainActivity;->f:I\n\n"
            r"    invoke-static {p0, v6, p1}, Lapp/patches/ui/PredictiveBackHelper;->onMainTabSelected(Landroidx/activity/ComponentActivity;IZ)V"
        )
        updated = z1_pat.sub(z1_repl, updated, count=1)

        # Replace onBackPressed() with thin super + handleWebBackIfNeeded()Z + selectMainTab(I)V
        on_back_pat = re.compile(
            r"^\.method public onBackPressed\(\)V.*?^\.end method",
            re.MULTILINE | re.DOTALL,
        )
        if not on_back_pat.search(updated):
            return None

        replacement = (
            ".method public onBackPressed()V\n"
            "    .locals 0\n\n"
            "    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V\n\n"
            "    return-void\n"
            ".end method\n\n"
            ".method public handleWebBackIfNeeded()Z\n"
            "    .locals 2\n\n"
            "    iget-object v0, p0, Lcom/transsion/subroom/activity/MainActivity;->d:Landroidx/fragment/app/Fragment;\n\n"
            "    instance-of v1, v0, Lcom/transsion/web/fragment/WebFragmentV2;\n\n"
            "    if-eqz v1, :cond_hw_home\n\n"
            "    check-cast v0, Lcom/transsion/web/fragment/WebFragmentV2;\n\n"
            "    invoke-virtual {v0}, Lcom/transsion/web/fragment/WebFragmentV2;->u1()Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_hw_home\n\n"
            "    const/4 v0, 0x1\n\n"
            "    return v0\n\n"
            "    :cond_hw_home\n"
            "    iget-object v0, p0, Lcom/transsion/subroom/activity/MainActivity;->d:Landroidx/fragment/app/Fragment;\n\n"
            "    instance-of v1, v0, Lcom/transsion/home/fragment/home/HomeFragment;\n\n"
            "    if-eqz v1, :cond_hw_false\n\n"
            "    check-cast v0, Lcom/transsion/home/fragment/home/HomeFragment;\n\n"
            "    invoke-virtual {v0}, Lcom/transsion/home/fragment/home/HomeFragment;->Y0()Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_hw_false\n\n"
            "    const/4 v0, 0x1\n\n"
            "    return v0\n\n"
            "    :cond_hw_false\n"
            "    const/4 v0, 0x0\n\n"
            "    return v0\n"
            ".end method\n\n"
            ".method public selectMainTab(I)V\n"
            "    .locals 0\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/subroom/activity/MainActivity;->H1(I)V\n\n"
            "    return-void\n"
            ".end method"
        )
        updated = on_back_pat.sub(replacement, updated, count=1)
        return updated

    return 1 if _patch_file(root, rel, transform, verbose=verbose, tag="MainActivity Tab Stack & System Predictive Back") else 0


def _patch_player_predictive_back(root: Path, verbose: bool) -> int:
    changed = 0

    # 1. LocalVideoDetailActivity: ensure IFloatingApi.e() runs when finishing via predictive back
    lvd_act_rel = _find_smali_rel(root, "com/transsion/postdetail/ui/activity/LocalVideoDetailActivity.smali")
    if lvd_act_rel:
        def fix_lvd_act(text: str) -> Optional[str]:
            if "if-eqz v0, :cond_1" not in text or "cond_pb_float" in text:
                return None
            updated = text.replace(
                ".method public onPause()V\n    .locals 1\n",
                ".method public onPause()V\n    .locals 2\n",
                1,
            )
            updated = updated.replace(
                "    invoke-interface {v0, p0}, Lox/e;->i(Landroidx/fragment/app/FragmentActivity;)V\n\n    :cond_1",
                "    invoke-interface {v0, p0}, Lox/e;->i(Landroidx/fragment/app/FragmentActivity;)V\n\n"
                "    const/4 v0, 0x0\n\n"
                "    new-array v0, v0, [Ljava/lang/Object;\n\n"
                "    const-class v1, Lcom/transsion/room/api/IFloatingApi;\n\n"
                "    invoke-static {v1, v0}, Lcom/therouter/TheRouter;->d(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;\n\n"
                "    move-result-object v0\n\n"
                "    check-cast v0, Lcom/transsion/room/api/IFloatingApi;\n\n"
                "    if-eqz v0, :cond_pb_float\n\n"
                "    invoke-interface {v0}, Lcom/transsion/room/api/IFloatingApi;->e()V\n\n"
                "    :cond_pb_float\n"
                "    :cond_1",
                1,
            )
            return updated if updated != text else None

        if _patch_file(root, lvd_act_rel, fix_lvd_act, verbose=verbose, tag="LocalVideoDetailActivity predictive back cleanup"):
            changed += 1

    # 2. LongVodPlayerView: sync PredictiveBackHelper when switching MIDDLE <-> LAND or TvPro mode
    lvp_rel = _find_smali_rel(root, "com/transsion/player/longvideo/ui/LongVodPlayerView.smali")
    if lvp_rel:
        def sync_lvp(text: str) -> Optional[str]:
            if "syncPlayerState" in text:
                return None
            updated = text
            helper_method = (
                ".method private final syncPredictiveBackState()V\n"
                "    .locals 3\n\n"
                "    iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->E0:Z\n\n"
                "    if-nez v0, :cond_intercept\n\n"
                "    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->n:Lcom/transsion/player/longvideo/ui/LongVodUiType;\n\n"
                "    sget-object v1, Lcom/transsion/player/longvideo/ui/LongVodUiType;->MIDDLE:Lcom/transsion/player/longvideo/ui/LongVodUiType;\n\n"
                "    if-eq v0, v1, :cond_no_intercept\n\n"
                "    :cond_intercept\n"
                "    const/4 v0, 0x1\n\n"
                "    goto :goto_sync\n\n"
                "    :cond_no_intercept\n"
                "    const/4 v0, 0x0\n\n"
                "    :goto_sync\n"
                "    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->syncPlayerState(Landroid/view/View;Z)V\n\n"
                "    return-void\n"
                ".end method\n\n"
            )
            # Insert helper method before onBackPressed()
            updated = updated.replace(
                ".method public onBackPressed()Z",
                helper_method + ".method public onBackPressed()Z",
                1,
            )
            # Call syncPredictiveBackState() at end of a2(Z, LongVodUiType)
            a2_pat = re.compile(
                r"(\.method private final a2\(ZLcom/transsion/player/longvideo/ui/LongVodUiType;\)V.*?)(\n    return-void\n\.end method)",
                re.DOTALL,
            )
            updated = a2_pat.sub(
                r"\1\n\n    invoke-direct {p0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->syncPredictiveBackState()V\2",
                updated,
                count=1,
            )
            # Call syncPredictiveBackState() at end of y0()
            y0_pat = re.compile(
                r"(\.method private final y0\(\)V.*?)(\n    return-void\n\.end method)",
                re.DOTALL,
            )
            updated = y0_pat.sub(
                r"\1\n\n    invoke-direct {p0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->syncPredictiveBackState()V\2",
                updated,
                count=1,
            )
            return updated if updated != text else None

        if _patch_file(root, lvp_rel, sync_lvp, verbose=verbose, tag="LongVodPlayerView predictive back sync"):
            changed += 1

    # 3. Detail Fragment callbacks: disable unconditional interception in portrait & add GPU swipe preview in fullscreen
    player_callbacks = [
        (
            "com/transsion/moviedetail/fragment/MovieDetailFragment.smali",
            "com/transsion/moviedetail/fragment/MovieDetailFragment$c.smali",
            "Lcom/transsion/moviedetail/fragment/MovieDetailFragment;",
            "K0",
            "Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->K0(Lcom/transsion/moviedetail/fragment/MovieDetailFragment;)Lfo/a;",
        ),
        (
            "com/transsion/videodetail/StreamDetailFragment.smali",
            "com/transsion/videodetail/StreamDetailFragment$c.smali",
            "Lcom/transsion/videodetail/StreamDetailFragment;",
            "Q0",
            "Lcom/transsion/videodetail/StreamDetailFragment;->Q0(Lcom/transsion/videodetail/StreamDetailFragment;)Lfo/a;",
        ),
        (
            "com/transsion/videodetail/music/ui/MusicDetailFragment.smali",
            "com/transsion/videodetail/music/ui/MusicDetailFragment$d.smali",
            "Lcom/transsion/videodetail/music/ui/MusicDetailFragment;",
            "T0",
            "Lcom/transsion/videodetail/music/ui/MusicDetailFragment;->T0(Lcom/transsion/videodetail/music/ui/MusicDetailFragment;)Lfo/a;",
        ),
        (
            "com/transsion/ugcvideodetail/fragment/UGCVideoDetailBaseFragment.smali",
            "com/transsion/ugcvideodetail/fragment/UGCVideoDetailBaseFragment$a.smali",
            "Lcom/transsion/ugcvideodetail/fragment/UGCVideoDetailBaseFragment;",
            "y0",
            "Lcom/transsion/ugcvideodetail/fragment/UGCVideoDetailBaseFragment;->y0()Lfo/a;",
        ),
    ]

    for frag_cls, cb_cls, frag_type, player_getter, _ in player_callbacks:
        frag_rel = _find_smali_rel(root, frag_cls)
        cb_rel = _find_smali_rel(root, cb_cls)
        cb_type = "L" + cb_cls[:-6] + ";"

        if frag_rel:
            def patch_frag(text: str, c_type: str = cb_type, f_type: str = frag_type, getter: str = player_getter) -> Optional[str]:
                if "registerPlayerCallback" in text:
                    return None
                # Match registration block creating cb_type and calling OnBackPressedDispatcher.i(p0, v0/v1)
                pat = re.compile(
                    rf"(new-instance (v\d+), {re.escape(c_type)}\s+"
                    rf"invoke-direct \{{\2, p0\}}, {re.escape(c_type)}-><init>\({re.escape(f_type)}\)V.*?"
                    rf"invoke-virtual \{{(v\d+), p0, \2\}}, Landroidx/activity/OnBackPressedDispatcher;->i\(Landroidx/lifecycle/u;Landroidx/activity/u;\)V)",
                    re.DOTALL,
                )
                m = pat.search(text)
                if not m:
                    return None
                cb_reg = m.group(2)
                tmp_view_reg = "v0" if cb_reg == "v1" else "v1"
                tmp_flag_reg = "v2"
                is_static_getter = getter != "y0"
                if is_static_getter:
                    get_call = f"    invoke-static {{p0}}, {f_type}->{getter}({f_type})Lfo/a;\n"
                else:
                    get_call = f"    invoke-virtual {{p0}}, {f_type}->{getter}()Lfo/a;\n"
                inject = (
                    f"{m.group(1)}\n\n"
                    f"{get_call}\n"
                    f"    move-result-object {tmp_view_reg}\n\n"
                    f"    instance-of {tmp_flag_reg}, {tmp_view_reg}, Landroid/view/View;\n\n"
                    f"    if-eqz {tmp_flag_reg}, :cond_pb_null_{getter}\n\n"
                    f"    check-cast {tmp_view_reg}, Landroid/view/View;\n\n"
                    f"    goto :goto_pb_reg_{getter}\n\n"
                    f"    :cond_pb_null_{getter}\n"
                    f"    const/4 {tmp_view_reg}, 0x0\n\n"
                    f"    :goto_pb_reg_{getter}\n"
                    f"    const/4 {tmp_flag_reg}, 0x0\n\n"
                    f"    invoke-static {{p0, {cb_reg}, {tmp_view_reg}, {tmp_flag_reg}}}, Lapp/patches/ui/PredictiveBackHelper;->registerPlayerCallback(Landroidx/fragment/app/Fragment;Landroidx/activity/u;Landroid/view/View;Z)V"
                )
                updated = text[: m.start(1)] + inject + text[m.end(1) :]
                # Bump enclosing method's .locals to >= 3 so v0, v1, v2 never collide with p0
                meth_start = updated.rfind("\n.method ", 0, m.start(1))
                if meth_start == -1 and updated.startswith(".method "):
                    meth_start = 0
                elif meth_start != -1:
                    meth_start += 1
                meth_end = updated.find("\n.end method", m.start(1))
                if meth_start != -1 and meth_end != -1:
                    meth_body = updated[meth_start : meth_end + len("\n.end method")]
                    bumped = _bump_min_locals(meth_body, 3)
                    updated = updated[:meth_start] + bumped + updated[meth_end + len("\n.end method") :]
                return updated

            if _patch_file(root, frag_rel, patch_frag, verbose=verbose, tag="Register player predictive back"):
                changed += 1

        if cb_rel:
            def patch_cb(text: str, f_type: str = frag_type) -> Optional[str]:
                if "onPlayerBackStarted" in text:
                    return None
                updated = text
                # Add GPU preview methods + commit reset
                preview_methods = (
                    ".method public handleOnBackCancelled()V\n"
                    "    .locals 1\n\n"
                    f"    iget-object v0, p0, {cb_type}->a:{f_type}\n\n"
                    "    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackCancelled(Landroidx/fragment/app/Fragment;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                    ".method public handleOnBackProgressed(Landroidx/activity/b;)V\n"
                    "    .locals 1\n\n"
                    f"    iget-object v0, p0, {cb_type}->a:{f_type}\n\n"
                    "    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackProgressed(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                    ".method public handleOnBackStarted(Landroidx/activity/b;)V\n"
                    "    .locals 1\n\n"
                    f"    iget-object v0, p0, {cb_type}->a:{f_type}\n\n"
                    "    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackStarted(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                )
                updated = updated.replace(
                    ".method public handleOnBackPressed()V\n    .locals 2\n",
                    preview_methods
                    + ".method public handleOnBackPressed()V\n    .locals 2\n\n"
                    + f"    iget-object v0, p0, {cb_type}->a:{f_type}\n\n"
                    + "    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackCommitted(Landroidx/fragment/app/Fragment;)V\n",
                    1,
                )
                return updated if updated != text else None

            if _patch_file(root, cb_rel, patch_cb, verbose=verbose, tag="Player predictive back swipe animation"):
                changed += 1

    # 4. LocalVideoDetailFragment & LocalVideoDetailFragment$f
    lvd_frag_rel = _find_smali_rel(root, "com/transsion/postdetail/ui/fragment/LocalVideoDetailFragment.smali")
    lvd_cb_rel = _find_smali_rel(root, "com/transsion/postdetail/ui/fragment/LocalVideoDetailFragment$f.smali")
    if lvd_frag_rel:
        def patch_lvd_frag(text: str) -> Optional[str]:
            if "registerPlayerCallback" in text:
                return None
            updated = text
            updated = updated.replace(
                "    invoke-virtual {v0, p0, p1}, Landroidx/activity/OnBackPressedDispatcher;->i(Landroidx/lifecycle/u;Landroidx/activity/u;)V\n",
                "    invoke-virtual {v0, p0, p1}, Landroidx/activity/OnBackPressedDispatcher;->i(Landroidx/lifecycle/u;Landroidx/activity/u;)V\n\n"
                "    const/4 v0, 0x0\n\n"
                "    const/4 v1, 0x0\n\n"
                "    invoke-static {p0, p1, v0, v1}, Lapp/patches/ui/PredictiveBackHelper;->registerPlayerCallback(Landroidx/fragment/app/Fragment;Landroidx/activity/u;Landroid/view/View;Z)V\n",
                1,
            )
            c3_pat = re.compile(
                r"(\.method public final C3\(Lcom/transsion/postdetail/layer/local/LocalUiType;\)V\s+\.locals )0(\s+iput-object p1, p0, Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment;->Q:Lcom/transsion/postdetail/layer/local/LocalUiType;\s+return-void\s+\.end method)",
                re.DOTALL,
            )
            c3_repl = (
                r"\g<1>2\n\n"
                r"    iput-object p1, p0, Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment;->Q:Lcom/transsion/postdetail/layer/local/LocalUiType;\n\n"
                r"    sget-object v0, Lcom/transsion/postdetail/layer/local/LocalUiType;->LAND:Lcom/transsion/postdetail/layer/local/LocalUiType;\n\n"
                r"    if-ne p1, v0, :cond_pb_not_land\n\n"
                r"    const/4 v1, 0x1\n\n"
                r"    goto :goto_pb_sync\n\n"
                r"    :cond_pb_not_land\n"
                r"    const/4 v1, 0x0\n\n"
                r"    :goto_pb_sync\n"
                r"    invoke-static {p0, v1}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V\n\n"
                r"    return-void\n\n"
                r".end method"
            )
            updated = c3_pat.sub(c3_repl, updated, count=1)
            return updated if updated != text else None

        if _patch_file(root, lvd_frag_rel, patch_lvd_frag, verbose=verbose, tag="LocalVideoDetailFragment predictive back sync"):
            changed += 1

    if lvd_cb_rel:
        def patch_lvd_cb(text: str) -> Optional[str]:
            if "onPlayerBackStarted" in text:
                return None
            preview_methods = (
                ".method public handleOnBackCancelled()V\n"
                "    .locals 1\n\n"
                "    iget-object v0, p0, Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment$f;->a:Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment;\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackCancelled(Landroidx/fragment/app/Fragment;)V\n\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public handleOnBackProgressed(Landroidx/activity/b;)V\n"
                "    .locals 1\n\n"
                "    iget-object v0, p0, Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment$f;->a:Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment;\n\n"
                "    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackProgressed(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V\n\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public handleOnBackStarted(Landroidx/activity/b;)V\n"
                "    .locals 1\n\n"
                "    iget-object v0, p0, Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment$f;->a:Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment;\n\n"
                "    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackStarted(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V\n\n"
                "    return-void\n"
                ".end method\n\n"
            )
            updated = text.replace(
                ".method public handleOnBackPressed()V\n    .locals 6\n",
                preview_methods
                + ".method public handleOnBackPressed()V\n    .locals 6\n\n"
                + "    iget-object v0, p0, Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment$f;->a:Lcom/transsion/postdetail/ui/fragment/LocalVideoDetailFragment;\n\n"
                + "    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->onPlayerBackCommitted(Landroidx/fragment/app/Fragment;)V\n",
                1,
            )
            return updated if updated != text else None

        if _patch_file(root, lvd_cb_rel, patch_lvd_cb, verbose=verbose, tag="LocalVideoDetailFragment$f swipe preview"):
            changed += 1

    return changed


def _patch_search_predictive_back(root: Path, verbose: bool) -> int:
    changed = 0
    search_variants = [
        (
            "com/transsion/search/fragment/SearchSubjectFragment.smali",
            "com/transsion/search/fragment/SearchSubjectFragment$b.smali",
            "Lcom/transsion/search/fragment/SearchSubjectFragment;",
            "Lcom/transsion/search/fragment/hot/SearchHotFragment;",
            "s0",
            "f",
            "F0",
            "k",
            "j",
        ),
        (
            "com/transsion/search_pugc/fragment/SearchSubjectFragment.smali",
            "com/transsion/search_pugc/fragment/SearchSubjectFragment$b.smali",
            "Lcom/transsion/search_pugc/fragment/SearchSubjectFragment;",
            "Lcom/transsion/search_pugc/fragment/hot/SearchHotFragment;",
            "x0",
            "g",
            "N0",
            "l",
            "k",
        ),
    ]

    for (
        frag_cls,
        cb_cls,
        frag_type,
        hot_type,
        reg_method,
        page_field,
        switch_method,
        suggest_flag,
        ignore_flag,
    ) in search_variants:
        frag_rel = _find_smali_rel(root, frag_cls)
        cb_rel = _find_smali_rel(root, cb_cls)
        cb_type = "L" + cb_cls[:-6] + ";"

        if frag_rel:
            def patch_search_frag(
                text: str,
                r_method: str = reg_method,
                f_type: str = frag_type,
                h_type: str = hot_type,
                p_field: str = page_field,
                s_method: str = switch_method,
                s_flag: str = suggest_flag,
                i_flag: str = ignore_flag,
            ) -> Optional[str]:
                updated = text
                # In s0/x0: registerSearchCallback(this, v0, <page_field> instanceof SearchHotFragment)
                if "registerSearchCallback" not in updated:
                    reg_pat = re.compile(
                        rf"(\.method private final {re.escape(r_method)}\(Landroidx/lifecycle/u;Lkotlin/jvm/functions/Function0;\)Landroidx/activity/u;\s+\.locals )1("
                        rf".*?invoke-virtual \{{p2, p1, v0\}}, Landroidx/activity/OnBackPressedDispatcher;->i\(Landroidx/lifecycle/u;Landroidx/activity/u;\)V)",
                        re.DOTALL,
                    )
                    reg_repl = (
                        r"\g<1>2\g<2>\n\n"
                        f"    iget-object v1, p0, {f_type}->{p_field}:Landroidx/fragment/app/Fragment;\n\n"
                        f"    instance-of v1, v1, {h_type}\n\n"
                        f"    invoke-static {{p0, v0, v1}}, Lapp/patches/ui/PredictiveBackHelper;->registerSearchCallback(Landroidx/fragment/app/Fragment;Landroidx/activity/u;Z)V"
                    )
                    updated = reg_pat.sub(reg_repl, updated, count=1)

                # In F0/N0(Fragment): syncSearchState(this, p1 instanceof SearchHotFragment)
                if "syncSearchState" not in updated:
                    f0_pat = re.compile(
                        rf"(\.method private final {re.escape(s_method)}\(Landroidx/fragment/app/Fragment;\)V\s+\.locals \d+\s+if-eqz p1, :cond_\d+.*?"
                        rf"iput-object p1, p0, {re.escape(f_type)}->{re.escape(p_field)}:Landroidx/fragment/app/Fragment;)",
                        re.DOTALL,
                    )
                    f0_repl = (
                        r"\g<1>\n\n"
                        f"    instance-of v0, p1, {h_type}\n\n"
                        f"    invoke-static {{p0, v0}}, Lapp/patches/ui/PredictiveBackHelper;->syncSearchState(Landroidx/fragment/app/Fragment;Z)V"
                    )
                    updated = f0_pat.sub(f0_repl, updated, count=1)

                # Hide IME before clearing EditText focus when switching to SearchResultFragment
                updated = updated.replace(
                    "    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V\n\n"
                    "    invoke-static {p1}, Lcom/blankj/utilcode/util/KeyboardUtils;->e(Landroid/view/View;)V\n",
                    "    invoke-static {p1}, Lcom/blankj/utilcode/util/KeyboardUtils;->e(Landroid/view/View;)V\n\n"
                    "    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V\n",
                    1,
                )

                # In SearchBack (x0/D0): returning from SearchResultFragment/SearchSuggestFragment clears query -> Recent (SearchHotFragment)
                updated = updated.replace(
                    f"    iget-boolean v1, p0, {f_type}->{s_flag}:Z\n",
                    "    const/4 v1, 0x0\n",
                    1,
                )
                # Ensure ignoreEditChanged is cleared before setText("") so TextWatcher transitions back to Recent
                if f"iput-boolean v0, p0, {f_type}->{i_flag}:Z" not in updated:
                    updated = updated.replace(
                        f"    iput-boolean v0, p0, {f_type}->{s_flag}:Z\n",
                        f"    iput-boolean v0, p0, {f_type}->{s_flag}:Z\n\n"
                        f"    iput-boolean v0, p0, {f_type}->{i_flag}:Z\n",
                        1,
                    )
                return updated if updated != text else None

            if _patch_file(root, frag_rel, patch_search_frag, verbose=verbose, tag="SearchSubjectFragment predictive back sync"):
                changed += 1

        if cb_rel:
            def patch_search_cb(text: str, c_type: str = cb_type, f_type: str = frag_type) -> Optional[str]:
                if "onSearchBackCommittedAndConsumeIme" in text:
                    return None
                updated = text.replace(
                    "    const/4 p1, 0x1\n\n    invoke-direct {p0, p1}, Landroidx/activity/u;-><init>(Z)V\n",
                    "    const/4 p1, 0x0\n\n    invoke-direct {p0, p1}, Landroidx/activity/u;-><init>(Z)V\n",
                    1,
                )
                preview_methods = (
                    ".method public handleOnBackCancelled()V\n"
                    "    .locals 1\n\n"
                    f"    iget-object v0, p0, {c_type}->b:{f_type}\n\n"
                    "    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->onSearchBackCancelled(Landroidx/fragment/app/Fragment;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                    ".method public handleOnBackProgressed(Landroidx/activity/b;)V\n"
                    "    .locals 1\n\n"
                    f"    iget-object v0, p0, {c_type}->b:{f_type}\n\n"
                    "    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper;->onSearchBackProgressed(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                    ".method public handleOnBackStarted(Landroidx/activity/b;)V\n"
                    "    .locals 1\n\n"
                    f"    iget-object v0, p0, {c_type}->b:{f_type}\n\n"
                    "    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper;->onSearchBackStarted(Landroidx/fragment/app/Fragment;Landroidx/activity/b;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                )
                updated = updated.replace(
                    ".method public handleOnBackPressed()V\n    .locals 1\n",
                    preview_methods
                    + ".method public handleOnBackPressed()V\n    .locals 1\n\n"
                    + f"    iget-object v0, p0, {c_type}->b:{f_type}\n\n"
                    + "    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->onSearchBackCommittedAndConsumeIme(Landroidx/fragment/app/Fragment;)Z\n\n"
                    + "    move-result v0\n\n"
                    + "    if-eqz v0, :cond_ime_clear\n\n"
                    + "    return-void\n\n"
                    + "    :cond_ime_clear\n",
                    1,
                )
                return updated if updated != text else None

            if _patch_file(root, cb_rel, patch_search_cb, verbose=verbose, tag="SearchSubjectFragment$b swipe preview"):
                changed += 1

    return changed


def _patch_base_dialog_predictive_back(root: Path, verbose: bool) -> int:
    rel = _find_smali_rel(root, "com/transsion/baseui/dialog/BaseDialog.smali")
    if not rel:
        return 0

    def transform(text: str) -> Optional[str]:
        if "attachDialogPredictiveBack" in text:
            return None
        updated = text

        # Attach onStart()
        updated = updated.replace(
            ".method public onStart()V\n    .locals 2\n\n    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V\n",
            ".method public onStart()V\n    .locals 2\n\n    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->attachDialogPredictiveBack(Landroidx/fragment/app/DialogFragment;)V\n",
            1,
        )

        # Detach onDismiss()
        updated = updated.replace(
            ".method public onDismiss(Landroid/content/DialogInterface;)V\n    .locals 1\n",
            ".method public onDismiss(Landroid/content/DialogInterface;)V\n    .locals 1\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->detachDialogPredictiveBack(Landroidx/fragment/app/DialogFragment;)V\n",
            1,
        )

        # Add onStop() to detach cleanly if dismissed via lifecycle
        if ".method public onStop()V" not in updated:
            updated = updated.replace(
                ".method public onResume()V",
                ".method public onStop()V\n"
                "    .locals 0\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/PredictiveBackHelper;->detachDialogPredictiveBack(Landroidx/fragment/app/DialogFragment;)V\n\n"
                "    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStop()V\n\n"
                "    return-void\n"
                ".end method\n\n"
                ".method public onResume()V",
                1,
            )

        return updated if updated != text else None

    return 1 if _patch_file(root, rel, transform, verbose=verbose, tag="BaseDialog Predictive Back") else 0


# ---------------------------------------------------------------------------
# 10. RoundedConstraintLayout: fix unbounded Path leak + use GPU outline clip
# ---------------------------------------------------------------------------


def _patch_rounded_constraint_layouts(root: Path, verbose: bool) -> int:
    """Fix missing path.reset() leak and promote uniform cornerRadius to GPU clipToOutline."""
    targets = [
        "com/transsion/baseui/widget/RoundedConstraintLayout.smali",
        "com/transsion/shorttv/base/widget/ShortTvRoundedConstraintLayout.smali",
        "com/transsion/shorttv_pugc/base/widget/ShortTvRoundedConstraintLayout.smali",
    ]
    changed = 0
    for cls_rel in targets:
        rel = _find_smali_rel(root, cls_rel)
        if not rel:
            continue
        desc = "L" + cls_rel[:-6] + ";"

        def make_transform(class_desc: str):
            def transform(text: str) -> Optional[str]:
                if "applyPillOutline" in text and "Landroid/graphics/Path;->reset()V" in text:
                    return None
                updated = text
                # 1. In <init>: apply hardware ViewOutlineProvider when uniform cornerRadius (b) > 0
                ctor_end = (
                    "    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V\n\n"
                    "    return-void"
                )
                if ctor_end not in updated:
                    return None
                ctor_repl = (
                    "    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V\n\n"
                    f"    iget v0, p0, {class_desc}->b:F\n\n"
                    "    const/4 v1, 0x0\n\n"
                    "    cmpl-float v1, v0, v1\n\n"
                    "    if-lez v1, :cond_miku_rcl_no_ol\n\n"
                    "    invoke-static {p0, v0}, Lapp/patches/ui/GpuUiCompat;->applyPillOutline(Landroid/view/View;F)V\n\n"
                    "    :cond_miku_rcl_no_ol\n"
                    "    return-void"
                )
                updated = updated.replace(ctor_end, ctor_repl, 1)

                # 2. In dispatchDraw(Canvas): skip clipPath on hardware canvas when b > 0 (GPU outline clips it),
                #    and ALWAYS reset path before addRoundRect to stop unbounded contour growth leak!
                uniform_anchor = (
                    f"    cmpl-float v0, v0, v1\n\n"
                    f"    if-lez v0, :cond_0\n\n"
                    f"    iget-object v1, p0, {class_desc}->a:Landroid/graphics/Path;"
                )
                if uniform_anchor not in updated:
                    return None
                uniform_repl = (
                    "    cmpl-float v0, v0, v1\n\n"
                    "    if-lez v0, :cond_0\n\n"
                    "    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :cond_miku_rcl_sw\n\n"
                    "    invoke-virtual {p0}, Landroid/view/View;->getClipToOutline()Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :cond_miku_rcl_sw\n\n"
                    "    goto :goto_0\n\n"
                    "    :cond_miku_rcl_sw\n"
                    f"    iget-object v1, p0, {class_desc}->a:Landroid/graphics/Path;\n\n"
                    "    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V"
                )
                updated = updated.replace(uniform_anchor, uniform_repl, 1)

                nonuniform_anchor = (
                    f"    iget-object v5, p0, {class_desc}->a:Landroid/graphics/Path;\n\n"
                    "    invoke-virtual {p0}, Landroid/view/View;->getWidth()I"
                )
                if nonuniform_anchor not in updated:
                    return None
                nonuniform_repl = (
                    f"    iget-object v5, p0, {class_desc}->a:Landroid/graphics/Path;\n\n"
                    "    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V\n\n"
                    "    invoke-virtual {p0}, Landroid/view/View;->getWidth()I"
                )
                updated = updated.replace(nonuniform_anchor, nonuniform_repl, 1)
                return updated if updated != text else None

            return transform

        if _patch_file(root, rel, make_transform(desc), verbose=verbose, tag=f"Fix Path leak & GPU outline ({cls_rel.split('/')[-1]})"):
            changed += 1
    return changed


# ---------------------------------------------------------------------------
# 11. Dead SDK cold-start stubbing & shared Home carousel RecycledViewPools
# ---------------------------------------------------------------------------


def _patch_dead_sdk_init(root: Path, verbose: bool) -> int:
    """Short-circuit leftover Hisavana / Athena analytics cold-start initialization."""
    changed = 0
    stubs = [
        (
            "a7/c.smali",
            [
                r"(\.method private static d\(La7/c\$a;\)V\s+\.locals \d+\n)([\s\S]*?)(\n\.end method)",
                r"(\.method private static f\(\)V\s+\.locals \d+\n)([\s\S]*?)(\n\.end method)",
            ],
            "Hisavana init (a7/c)",
        ),
        (
            "com/cloud/hisavana/sdk/common/athena/AthenaTracker.smali",
            [
                r"(\.method public static o\(ZLandroid/content/Context;\)V\s+\.locals \d+\n)([\s\S]*?)(\n\.end method)",
                r"(\.method public static R\(\)V\s+\.locals \d+\n)([\s\S]*?)(\n\.end method)",
            ],
            "Hisavana AthenaTracker init",
        ),
        (
            "com/transsion/ga/AthenaAnalytics.smali",
            [
                r"(\.method public static Q\(Landroid/content/Context;Ljava/lang/String;IZZ\)V\s+\.locals \d+\n)([\s\S]*?)(\n\.end method)",
            ],
            "AthenaAnalytics init",
        ),
    ]
    for cls_rel, patterns, tag in stubs:
        rel = _find_smali_rel(root, cls_rel)
        if not rel:
            continue

        def make_tf(pats):
            def tf(text: str) -> Optional[str]:
                updated = text
                for pat in pats:
                    def repl(m: re.Match) -> str:
                        if m.group(2).strip() == "return-void":
                            return m.group(0)
                        return m.group(1) + "\n    return-void\n" + m.group(3)
                    updated = re.sub(pat, repl, updated, count=1)
                return updated if updated != text else None
            return tf

        if _patch_file(root, rel, make_tf(patterns), verbose=verbose, tag=tag):
            changed += 1
    return changed


def _patch_home_carousel_pools(root: Path, verbose: bool) -> int:
    """Attach context-scoped shared RecycledViewPool across horizontal Home carousels."""
    providers = [
        "com/transsion/home/adapter/suboperate/provider/b0.smali",
        "com/transsion/home/adapter/suboperate/provider/k.smali",
        "com/transsion/home/adapter/suboperate/provider/c.smali",
        "com/transsion/home/adapter/suboperate/provider/k0.smali",
        "com/transsion/home/adapter/suboperate/provider/SubRankingProvider.smali",
        "com/transsion/home/adapter/suboperate/provider/SubRankListProvider.smali",
        "com/transsion/home/adapter/trending/provider/l0.smali",
        "com/transsion/home/adapter/trending/provider/p.smali",
        "com/transsion/home/adapter/trending/provider/b.smali",
    ]
    changed = 0
    call_pat = re.compile(
        r"(    invoke-virtual \{(v\d+|p\d+), (v\d+|p\d+)\}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter\(Landroidx/recyclerview/widget/RecyclerView\$Adapter;\)V)"
    )
    for cls_rel in providers:
        rel = _find_smali_rel(root, cls_rel)
        if not rel:
            continue

        def tf(text: str) -> Optional[str]:
            if "attachSharedCarouselPool" in text:
                return None

            # Key pool by adapter instance class so two distinct nested lists never mix ViewHolders
            def repl(m: re.Match) -> str:
                rv_reg = m.group(2)
                adapter_reg = m.group(3)
                return (
                    f"    invoke-static {{{rv_reg}, {adapter_reg}}}, Lapp/patches/ui/GpuUiCompat;->attachSharedCarouselPool(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/Object;)V\n\n"
                    f"{m.group(1)}"
                )

            updated = call_pat.sub(repl, text)
            return updated if updated != text else None

        if _patch_file(root, rel, tf, verbose=verbose, tag=f"Shared RecycledViewPool ({cls_rel.split('/')[-1]})"):
            changed += 1
    return changed


def _patch_upgrade_rounded_image(root: Path, verbose: bool) -> int:
    """Use hardware clipToOutline in UpgradeRoundedImageView on hardware canvases."""
    rel = _find_smali_rel(root, "com/transsion/upgradesdk/view/UpgradeRoundedImageView.smali")
    if not rel:
        return 0

    def tf(text: str) -> Optional[str]:
        if "applyPillOutline" in text:
            return None
        updated = text
        old_end = "    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V\n\n    return-void"
        if old_end not in updated:
            return None
        updated = updated.replace(
            old_end,
            "    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V\n\n"
            "    iget v0, p0, Lcom/transsion/upgradesdk/view/UpgradeRoundedImageView;->a:F\n\n"
            "    const/4 v1, 0x0\n\n"
            "    cmpl-float v1, v0, v1\n\n"
            "    if-lez v1, :cond_miku_uriv_no_ol\n\n"
            "    invoke-static {p0, v0}, Lapp/patches/ui/GpuUiCompat;->applyPillOutline(Landroid/view/View;F)V\n\n"
            "    :cond_miku_uriv_no_ol\n"
            "    return-void",
            1,
        )
        old_draw = (
            "    new-instance v0, Landroid/graphics/Path;\n\n"
            "    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V"
        )
        if old_draw not in updated:
            return None
        updated = updated.replace(
            old_draw,
            "    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_uriv_sw\n\n"
            "    invoke-virtual {p0}, Landroid/view/View;->getClipToOutline()Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_uriv_sw\n\n"
            "    const/4 v4, 0x0\n\n"
            "    goto :goto_miku_uriv_super\n\n"
            "    :cond_miku_uriv_sw\n"
            "    new-instance v0, Landroid/graphics/Path;\n\n"
            "    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V",
            1,
        )
        updated = updated.replace(
            "    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V",
            "    :goto_miku_uriv_super\n    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V",
            1,
        )
        return updated if updated != text else None

    return 1 if _patch_file(root, rel, tf, verbose=verbose, tag="UpgradeRoundedImageView GPU outline") else 0


def _patch_home_viewpager_limit(root: Path, verbose: bool) -> int:
    """Keep all 4 Home tabs warm in ViewPager2 to eliminate swipe-time inflation lag."""
    rel = _find_smali_rel(root, "com/transsion/home/fragment/home/HomeFragment.smali")
    if not rel:
        return 0

    def tf(text: str) -> Optional[str]:
        old = (
            "    iget-object v0, v0, Lgl/r;->s:Landroidx/viewpager2/widget/ViewPager2;\n\n"
            "    if-eqz v0, :cond_11\n\n"
            "    const/4 v1, 0x1\n\n"
            "    invoke-virtual {v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->setOffscreenPageLimit(I)V"
        )
        new = (
            "    iget-object v0, v0, Lgl/r;->s:Landroidx/viewpager2/widget/ViewPager2;\n\n"
            "    if-eqz v0, :cond_11\n\n"
            "    const/4 v1, 0x3\n\n"
            "    invoke-virtual {v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->setOffscreenPageLimit(I)V"
        )
        if old not in text:
            return None
        return text.replace(old, new, 1)

    return 1 if _patch_file(root, rel, tf, verbose=verbose, tag="HomeFragment ViewPager2 offscreenPageLimit=3") else 0


# ---------------------------------------------------------------------------
# Entry Point
# ---------------------------------------------------------------------------


def apply_hook(decompiled_dir: str, app_profile, verbose: bool = False) -> None:
    root = Path(decompiled_dir)
    total = 0
    total += _patch_manifest(root, verbose)
    total += _patch_layouts(root, verbose)
    total += _patch_shimmer_and_sector(root, verbose)
    total += _patch_realtime_blur(root, verbose)
    total += _patch_dock_style(root, verbose)
    total += _patch_progressive_blur(root, verbose)
    total += _patch_bounce_interpolators(root, verbose)
    total += _patch_rounded_constraint_layouts(root, verbose)
    total += _patch_upgrade_rounded_image(root, verbose)
    total += _patch_dead_sdk_init(root, verbose)
    total += _patch_home_carousel_pools(root, verbose)
    total += _patch_main_activity_back(root, verbose)
    total += _patch_player_predictive_back(root, verbose)
    total += _patch_search_predictive_back(root, verbose)
    total += _patch_base_dialog_predictive_back(root, verbose)

    if verbose or total > 0:
        print(f"  -> Applied GPU acceleration, Android 7-17 compat & Predictive Back across {total} target file(s)")
