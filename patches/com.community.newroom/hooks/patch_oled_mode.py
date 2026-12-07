#!/usr/bin/env python3
"""
Independent hook: oled_mode

Enables pure OLED black (#000000) app backgrounds instead of the default dark
background (#0B0B0F / #101114 / #12141C) at runtime across screens, fragments,
dialogs, status/navigation bars, and bottom sheets, paired with a Settings
("OLED Mode") switch row (enabled by default, instant live apply without
restarting the app).
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


# Canonical base canvas color tokens; normalized to toggleable #ff0b0b0f when not already dark
OLED_BASE_COLOR_NAMES = (
    "ad_bg_01",
    "background_material_dark",
    "background_material_light",
    "bg_01",
    "color_bg_01",
    "color_video_detail_bg",
    "common_window_background_color",
    "design_dark_default_color_background",
    "design_default_color_background",
    "gray_0",
    "gray_0_1",
    "gray_dark_00",
    "gray_dark_10",
    "lib_web_gray_00",
    "m3_sys_color_dark_background",
    "m3_sys_color_dark_surface",
    "m3_sys_color_light_background",
    "m3_sys_color_light_surface",
    "material_personalized_color_background",
    "module_01",
    "rank_all_list_background",
    "short_tv_gray_0",
    "short_tv_gray_10",
    "short_tv_gray_20",
    "short_tv_module_01",
)

_OLED_COLOR_NAME_RE = re.compile(
    r'(<color\s+name="(?:' + "|".join(re.escape(n) for n in OLED_BASE_COLOR_NAMES) + r')">)([^<]+)(</color>)'
)


def _patch_file(
    path: Path,
    transform: Callable[[str], Optional[str]],
    *,
    verbose: bool = False,
    tag: str = "",
) -> bool:
    if not path.is_file():
        return False
    original = path.read_text(encoding="utf-8", errors="ignore")
    updated = transform(original)
    if updated is None or updated == original:
        return False
    path.write_text(updated, encoding="utf-8")
    if verbose and tag:
        print(f"    [OK] {tag} ({path.name})")
    return True


def _transform_colors_xml(text: str) -> str:
    # Keep default dark canvas #ff0b0b0f in XML so disabling OLED Mode in Settings
    # cleanly restores #0B0B0F live; normalize light/variant tokens if netflix_dark_theme is off.
    def repl(match: re.Match[str]) -> str:
        val = match.group(2).strip()
        if val.lower() == "#ff0b0b0f":
            return match.group(0)
        return f"{match.group(1)}#ff0b0b0f{match.group(3)}"

    return _OLED_COLOR_NAME_RE.sub(repl, text)


def _find_smali(root: Path, rel_path: str) -> Optional[Path]:
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            candidate = entry / rel_path
            if candidate.is_file():
                return candidate
    return None


def _patch_myapp(root: Path, verbose: bool) -> bool:
    myapp = _find_smali(root, "com/mymovie/MyApp.smali")
    if myapp is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "OledModeHelper;->install" in text:
            return None
        anchor = (
            ".method public onCreate()V\n"
            "    .locals 2\n\n"
            "    iget-object v0, p0, Lcom/mymovie/MyApp;->app:Landroid/app/Application;"
        )
        if anchor not in text:
            raise RuntimeError("MyApp.onCreate anchor not found for oled_mode")
        replacement = (
            anchor
            + "\n\n    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->install(Landroid/app/Application;)V"
        )
        return text.replace(anchor, replacement, 1)

    return _patch_file(myapp, transform, verbose=verbose, tag="MyApp OledModeHelper install")


def _patch_sheet_helper(root: Path, verbose: bool) -> bool:
    sheet_smali = _find_smali(root, "app/patches/ui/PortraitSettingsSheetHelper.smali")
    if sheet_smali is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "OledModeHelper;->resolveBgColor" in text:
            return None
        method_re = re.compile(
            r"\.method private static resolveBgColor\(Landroid/content/Context;\)I.*?\.end method",
            re.DOTALL,
        )
        replacement = (
            ".method private static resolveBgColor(Landroid/content/Context;)I\n"
            "    .locals 0\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->resolveBgColor(Landroid/content/Context;)I\n\n"
            "    move-result p0\n\n"
            "    return p0\n"
            ".end method"
        )
        updated, count = method_re.subn(replacement, text, count=1)
        if count == 0:
            raise RuntimeError("resolveBgColor method not found in PortraitSettingsSheetHelper")
        return updated

    return _patch_file(
        sheet_smali,
        transform,
        verbose=verbose,
        tag="PortraitSettingsSheetHelper runtime OLED resolveBgColor",
    )


def _patch_setting_switch_adapter(root: Path, verbose: bool) -> bool:
    provider = _find_smali(root, "com/transsion/usercenter/setting/adapter/g.smali")
    if provider is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "cond_miku_oled_title" in text:
            return None
        anchor = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V"
        )
        if anchor not in text:
            raise RuntimeError("Switch title binding anchor not found in setting/adapter/g.smali")
        replacement = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :cond_miku_oled_title\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n\n"
            "    goto :cond_miku_oled_title_done\n\n"
            "    :cond_miku_oled_title\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextWithString(Ljava/lang/CharSequence;)V\n\n"
            "    :cond_miku_oled_title_done"
        )
        return text.replace(anchor, replacement, 1)

    return _patch_file(provider, transform, verbose=verbose, tag="Setting switch custom string title support")


def _patch_setting_activity(root: Path, verbose: bool) -> bool:
    setting_act = _find_smali(root, "com/transsion/usercenter/setting/SettingActivity.smali")
    if setting_act is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "oledModeItem:Lvw/b;" in text:
            return None

        updated = text

        # A. Add oledModeItem field
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor + "\n\n.field private oledModeItem:Lvw/b;",
            1,
        )

        # B. Insert OLED Mode switch row at the bottom of the App Settings card in initData()
        oled_item_injection = (
            "\n    # Convert preceding bottom row background to middle row (white_6)\n"
            "    invoke-interface {v1}, Ljava/util/List;->size()I\n\n"
            "    move-result v2\n\n"
            "    add-int/lit8 v2, v2, -0x1\n\n"
            "    if-ltz v2, :cond_miku_oled_no_prev\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    check-cast v2, Lvw/b;\n\n"
            "    sget v3, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
            "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-virtual {v2, v3}, Lvw/b;->l(Ljava/lang/Integer;)V\n\n"
            "    :cond_miku_oled_no_prev\n"
            "    # Add OLED Mode switch row (rounded bottom card, ON by default)\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            '    const-string v5, "Pure black background"\n\n'
            "    sget v13, Lcom/transsion/baseui/R$drawable;->bg_radius_bottom_6_color_white_6p:I\n\n"
            "    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v7, 0x3\n\n"
            '    const-string v8, "OLED Mode"\n\n'
            "    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;\n\n"
            "    move-result-object v9\n\n"
            "    invoke-virtual {v9}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;\n\n"
            "    move-result-object v9\n\n"
            '    const-string v10, "hi"\n\n'
            "    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v9\n\n"
            "    if-eqz v9, :cond_miku_oled_en\n\n"
            '    const-string v8, "OLED \\u092e\\u094b\\u0921"\n\n'
            '    const-string v5, "\\u0936\\u0941\\u0926\\u094d\\u0927 \\u0915\\u093e\\u0932\\u093e \\u092c\\u0948\\u0915\\u0917\\u094d\\u0930\\u093e\\u0909\\u0902\\u0921"\n\n'
            "    :cond_miku_oled_en\n"
            "    const/4 v9, 0x0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v10\n\n"
            "    const/4 v11, 0x1\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->oledModeItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        cache_anchor = (
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->clearCacheItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )
        clean_anchor = (
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    iget-object v2, v0, Lcom/transsion/usercenter/setting/SettingActivity;->p:Lvw/b;\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
            "    # Hide login button"
        )
        stock_anchor = (
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-direct/range {p0 .. p0}, Lcom/transsion/usercenter/setting/SettingActivity;->O0()Lvw/b;\n\n"
            "    move-result-object v2\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        if cache_anchor in updated:
            updated = updated.replace(cache_anchor, cache_anchor + "\n" + oled_item_injection, 1)
        elif clean_anchor in updated:
            prefix = clean_anchor.replace("\n\n    # Hide login button", "")
            updated = updated.replace(
                clean_anchor,
                prefix + "\n" + oled_item_injection + "\n\n    # Hide login button",
                1,
            )
        elif stock_anchor in updated:
            updated = updated.replace(stock_anchor, stock_anchor + "\n" + oled_item_injection, 1)
        else:
            raise RuntimeError("App settings card tail anchor not found in SettingActivity.initData()")

        # C. Keep oledModeItem synced on onResume()
        resume_re = re.compile(
            r"(\.method public onResume\(\)V\n\s+\.locals )(\d+)(.*?)(    return-void\n\.end method)",
            re.DOTALL,
        )
        m_res = resume_re.search(updated)
        if not m_res:
            raise RuntimeError("onResume method not found in SettingActivity.smali")
        new_locals = max(int(m_res.group(2)), 2)
        sync_code = (
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->oledModeItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_oled_resume_done\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    :cond_miku_oled_resume_done\n"
        )
        updated = (
            updated[: m_res.start()]
            + f"{m_res.group(1)}{new_locals}{m_res.group(3)}{sync_code}{m_res.group(4)}"
            + updated[m_res.end() :]
        )

        # D. Intercept OLED Mode row clicks in g1() cleanly without restarting app
        click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
        if click_anchor not in updated:
            raise RuntimeError("Click handler anchor not found in SettingActivity.g1")

        click_injection = (
            "    :cond_0\n"
            "    check-cast p1, Lvw/b;\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->oledModeItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_oled_skip\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->toggle(Landroid/app/Activity;)Z\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_oled_skip"
        )
        updated = updated.replace(click_anchor, click_injection, 1)

        return updated

    return _patch_file(setting_act, transform, verbose=verbose, tag="SettingActivity OLED Mode switch")


def apply_hook(decompiled_dir: str | Path, app_profile, verbose: bool = False) -> bool:
    """Apply runtime OLED pure-black theming and Settings toggle independently."""
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying oled_mode hook...")

    changes = 0

    for rel in ("res/values/colors.xml", "res/values-night/colors.xml"):
        if _patch_file(root / rel, _transform_colors_xml, verbose=verbose, tag="OLED base canvas normalization"):
            changes += 1

    if _patch_myapp(root, verbose):
        changes += 1
    if _patch_sheet_helper(root, verbose):
        changes += 1
    if _patch_setting_switch_adapter(root, verbose):
        changes += 1
    if _patch_setting_activity(root, verbose):
        changes += 1

    if verbose:
        print(f"  [OK] oled_mode applied across {changes} file edits")
    return changes > 0
