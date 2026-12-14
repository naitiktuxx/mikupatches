from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional

# ==============================================================================
# CONFIGURATION: WEBSITE / UPDATE REDIRECT URL
# ==============================================================================
WEBSITE_URL = "https://naitiktuxx.github.io/mikupatches/"
WEBSITE_SUB_HOST = "naitiktuxx.github.io"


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


def _patch_setting_title_adapter(root: Path, verbose: bool) -> bool:
    provider = _find_smali(root, "com/transsion/usercenter/setting/adapter/h.smali")

    def transform(text: str) -> Optional[str]:
        if "cond_miku_title_str" in text:
            return None
        updated = text.replace(".locals 1\n\n    const-string v0, \"helper\"", ".locals 2\n\n    const-string v0, \"helper\"", 1)
        anchor = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result p2\n\n"
            "    invoke-virtual {p1, p2}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V"
        )
        if anchor not in updated:
            return None
        replacement = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_title_str\n\n"
            "    invoke-virtual {p1, v0}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n\n"
            "    goto :cond_miku_title_done\n\n"
            "    :cond_miku_title_str\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {p1, v1}, Lcom/tn/lib/widget/TnTextView;->setTextWithString(Ljava/lang/CharSequence;)V\n\n"
            "    :cond_miku_title_done"
        )
        return updated.replace(anchor, replacement, 1)

    return _patch_file(provider, transform, verbose=verbose, tag="Setting section title custom string support")


def _patch_setting_item_adapter(root: Path, verbose: bool) -> bool:
    provider = _find_smali(root, "com/transsion/usercenter/setting/adapter/e.smali")

    def transform(text: str) -> Optional[str]:
        if "cond_miku_arrow_title" in text:
            return None
        anchor_title = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V"
        )
        anchor_tips = (
            "    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V\n\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;"
        )
        if anchor_title not in text or anchor_tips not in text:
            return None

        repl_title = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :cond_miku_arrow_title\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n\n"
            "    goto :cond_miku_arrow_title_done\n\n"
            "    :cond_miku_arrow_title\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextWithString(Ljava/lang/CharSequence;)V\n\n"
            "    :cond_miku_arrow_title_done"
        )
        repl_tips = (
            "    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V\n\n"
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_5\n\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;"
        )
        updated = text.replace(anchor_title, repl_title, 1).replace(anchor_tips, repl_tips, 1)
        return updated

    return _patch_file(provider, transform, verbose=verbose, tag="Setting item custom string title support")


def _patch_setting_activity(root: Path, verbose: bool) -> bool:
    setting_act = _find_smali(root, "com/transsion/usercenter/setting/SettingActivity.smali")
    if setting_act is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "officialWebsiteItem:Lvw/b;" in text:
            return None

        updated = text

        # A. Add officialWebsiteItem field
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor + "\n\n.field private officialWebsiteItem:Lvw/b;",
            1,
        )

        # B. Add top 'Update and Official Website' section + standalone 'Official Website' row,
        #    and rename 'Your App and Preferences' (user_setting_title_app) -> 'Settings' (user_setting)
        header_anchor = (
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    sget v3, Lcom/transsion/usercenter/R$string;->user_setting_title_app:I"
        )
        if header_anchor not in updated:
            raise RuntimeError("Section header anchor (user_setting_title_app) not found in SettingActivity.initData()")

        top_section_injection = (
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    # Top section: Update and Official Website\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/4 v5, 0x0\n\n"
            "    const/4 v6, 0x0\n\n"
            "    const/4 v7, 0x2\n\n"
            '    const-string v8, "Update and Official Website"\n\n'
            "    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;\n\n"
            "    move-result-object v2\n\n"
            "    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;\n\n"
            "    move-result-object v2\n\n"
            '    const-string v9, "hi"\n\n'
            "    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v2\n\n"
            "    if-eqz v2, :cond_miku_upd_hdr_en\n\n"
            '    const-string v8, "\\u0905\\u092a\\u0921\\u0947\\u091f \\u0914\\u0930 \\u0906\\u0927\\u093f\\u0915\\u093e\\u0930\\u093f\\u0915 \\u0935\\u0947\\u092c\\u0938\\u093e\\u0907\\u091f"\n\n'
            "    :cond_miku_upd_hdr_en\n"
            "    const/4 v9, 0x0\n\n"
            "    const/4 v10, 0x0\n\n"
            "    const/4 v11, 0x0\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    # Top card row: Official Website\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MikuUpdateHelper;->getSettingRightText(Landroid/content/Context;)Ljava/lang/String;\n\n"
            "    move-result-object v5\n\n"
            "    sget v2, Lcom/transsion/baseui/R$drawable;->bg_radius_6_color_white_6p:I\n\n"
            "    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v7, 0x1\n\n"
            '    const-string v8, "Official Website"\n\n'
            "    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;\n\n"
            "    move-result-object v2\n\n"
            "    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;\n\n"
            "    move-result-object v2\n\n"
            '    const-string v9, "hi"\n\n'
            "    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v2\n\n"
            "    if-eqz v2, :cond_miku_site_row_en\n\n"
            '    const-string v8, "\\u0906\\u0927\\u093f\\u0915\\u093e\\u0930\\u093f\\u0915 \\u0935\\u0947\\u092c\\u0938\\u093e\\u0907\\u091f"\n\n'
            "    :cond_miku_site_row_en\n"
            "    const/4 v9, 0x0\n\n"
            "    const/4 v10, 0x0\n\n"
            "    const/4 v11, 0x0\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->officialWebsiteItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
            "    # Preferences section header renamed to 'Settings'\n"
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    sget v3, Lcom/transsion/usercenter/R$string;->user_setting:I"
        )
        updated = updated.replace(header_anchor, top_section_injection, 1)

        # C. Intercept Official Website clicks cleanly in g1()
        click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
        if click_anchor not in updated:
            raise RuntimeError("Click handler anchor not found in SettingActivity.g1")

        click_injection = (
            "    :cond_0\n"
            "    check-cast p1, Lvw/b;\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->officialWebsiteItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_website_skip\n\n"
            "    new-instance v0, Landroid/content/Intent;\n\n"
            '    const-string v1, "android.intent.action.VIEW"\n\n'
            f'    const-string v2, "{WEBSITE_URL}"\n\n'
            "    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;\n\n"
            "    move-result-object v2\n\n"
            "    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V\n\n"
            "    const/high16 v1, 0x10000000\n\n"
            "    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;\n\n"
            "    :try_start_miku_site\n"
            "    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V\n"
            "    :try_end_miku_site\n"
            "    .catchall {:try_start_miku_site .. :try_end_miku_site} :catch_miku_site\n\n"
            "    :catch_miku_site\n"
            "    return-void\n\n"
            "    :cond_miku_website_skip"
        )
        updated = updated.replace(click_anchor, click_injection, 1)

        # D. Keep officialWebsiteItem badge synced and check GitHub releases on onResume()
        resume_re = re.compile(
            r"(\.method public onResume\(\)V\n\s+\.locals )(\d+)(.*?)(    return-void\n\.end method)",
            re.DOTALL,
        )
        m_res = resume_re.search(updated)
        if not m_res:
            raise RuntimeError("onResume method not found in SettingActivity.smali")
        new_locals = max(int(m_res.group(2)), 2)
        resume_sync = (
            "    invoke-virtual {p0}, Lcom/transsion/usercenter/setting/SettingActivity;->onMikuUpdateStateChanged()V\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->syncOnSettingResume(Landroid/app/Activity;)V\n\n"
        )
        updated = (
            updated[: m_res.start()]
            + f"{m_res.group(1)}{new_locals}{m_res.group(3)}{resume_sync}{m_res.group(4)}"
            + updated[m_res.end() :]
        )

        # E. Append callback invoked on UI thread when GitHub release check finishes
        if ".method public final onMikuUpdateStateChanged()V" not in updated:
            callback_method = (
                "\n\n.method public final onMikuUpdateStateChanged()V\n"
                "    .locals 3\n\n"
                "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->officialWebsiteItem:Lvw/b;\n\n"
                "    if-eqz v0, :cond_done\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->getSettingRightText(Landroid/content/Context;)Ljava/lang/String;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-virtual {v0, v1}, Lvw/b;->m(Ljava/lang/String;)V\n\n"
                "    iget-object v1, p0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
                "    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I\n\n"
                "    move-result v1\n\n"
                "    if-ltz v1, :cond_done\n\n"
                "    iget-object v2, p0, Lcom/transsion/usercenter/setting/SettingActivity;->a:Lcom/transsion/usercenter/setting/adapter/d;\n\n"
                "    if-eqz v2, :cond_done\n\n"
                "    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V\n\n"
                "    :cond_done\n"
                "    return-void\n"
                ".end method\n"
            )
            updated = updated.rstrip() + callback_method

        return updated

    return _patch_file(setting_act, transform, verbose=verbose, tag="SettingActivity Update & Official Website section")


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """
    Hook: Places Official Website cleanly in Settings ('Update and Official Website'
    section at the very top) and renames 'Your App and Preferences' to 'Settings'.
    (The Me tab exposes Official Website via its top-right Miku logo icon button
    in modern_me_redesign, avoiding bottom-dock overlap.)
    """
    root = Path(decompiled_dir)
    changes = 0
    if _patch_setting_title_adapter(root, verbose):
        changes += 1
    if _patch_setting_item_adapter(root, verbose):
        changes += 1
    if _patch_setting_activity(root, verbose):
        changes += 1

    if verbose:
        print(f"  [OK] me_website_redirect applied across {changes} file edits")
    return changes > 0
