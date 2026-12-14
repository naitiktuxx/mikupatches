"""Runtime toggle hook for all NSFW filters and stream Family Mode blocks."""

from __future__ import annotations

from pathlib import Path
import re
from typing import Callable, Optional


def _find_smali(root: Path, rel_class_path: str) -> Optional[Path]:
    for smali_dir in sorted(root.glob("smali*")):
        if not smali_dir.is_dir():
            continue
        candidate = smali_dir / rel_class_path
        if candidate.exists():
            return candidate
    return None


def _patch_file(path: Path, transform: Callable[[str], Optional[str]], verbose: bool, tag: str) -> bool:
    if not path.exists():
        return False
    original = path.read_text(encoding="utf-8")
    updated = transform(original)
    if updated is None or updated == original:
        return False
    path.write_text(updated, encoding="utf-8")
    if verbose:
        print(f"  -> {tag}: {path}")
    return True


def _patch_setting_switch_adapter(root: Path, verbose: bool) -> bool:
    """Ensure setting/adapter/g.smali supports custom string titles when text resId == 0."""
    provider = _find_smali(root, "com/transsion/usercenter/setting/adapter/g.smali")
    if provider is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "cond_miku_oled_title" in text or "cond_miku_custom_title" in text:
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
            "    if-eqz v1, :cond_miku_custom_title\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n\n"
            "    goto :cond_miku_custom_title_done\n\n"
            "    :cond_miku_custom_title\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextWithString(Ljava/lang/CharSequence;)V\n\n"
            "    :cond_miku_custom_title_done"
        )
        return text.replace(anchor, replacement, 1)

    return _patch_file(provider, transform, verbose=verbose, tag="Setting switch custom string title support")


def _patch_subject_family_mode(root: Path, verbose: bool) -> bool:
    """Route Subject.isFamilyModeIntercept() through NsfwFilterToggleHelper.isEnabled()."""
    subject_smali = _find_smali(root, "com/transsion/moviedetailapi/bean/Subject.smali")
    if subject_smali is None:
        return False

    def transform(text: str) -> Optional[str]:
        method_re = re.compile(
            r"(\.method public final isFamilyModeIntercept\(\)Z\n\s+\.locals \d+\n\n)(.*?)(\n\.end method)",
            re.DOTALL,
        )
        match = method_re.search(text)
        if not match:
            raise RuntimeError("Subject.isFamilyModeIntercept() method not found")

        body = match.group(2)
        if "Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled()Z" in body:
            return None

        helper_call = (
            "invoke-static {}, Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled()Z\n\n"
            "    move-result v0"
        )
        stock_call = "invoke-static {}, Lak/l;->a()Z\n\n    move-result v0"
        locked_call = "const/4 v0, 0x1"

        if stock_call in body:
            new_body = body.replace(stock_call, helper_call, 1)
        elif locked_call in body:
            new_body = body.replace(locked_call, helper_call, 1)
        else:
            raise RuntimeError("Unexpected Subject.isFamilyModeIntercept() body")

        return text[: match.start()] + match.group(1) + new_body + match.group(3) + text[match.end() :]

    return _patch_file(subject_smali, transform, verbose=verbose, tag="Subject dynamic NSFW stream guard")


def _patch_ugc_family_mode(root: Path, verbose: bool) -> bool:
    """Gate UGCVideo.isFamilyModeIntercept() with NsfwFilterToggleHelper.isEnabled()."""
    ugc_smali = _find_smali(root, "com/transsion/ugcvideodetail/api/bean/UGCVideo.smali")
    if ugc_smali is None:
        return False

    def transform(text: str) -> Optional[str]:
        method_re = re.compile(
            r"(\.method public final isFamilyModeIntercept\(\)Z\n\s+\.locals \d+\n\n)(.*?)(\n\.end method)",
            re.DOTALL,
        )
        match = method_re.search(text)
        if not match:
            return None

        body = match.group(2)
        if "Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled()Z" in body:
            return None

        stock_prefix = "invoke-static {}, Lak/l;->a()Z\n\n    move-result v0\n\n    if-eqz v0, :cond_0"
        if stock_prefix not in body:
            return None

        gated_prefix = (
            "invoke-static {}, Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled()Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_0\n\n"
            "    " + stock_prefix
        )
        new_body = body.replace(stock_prefix, gated_prefix, 1)
        return text[: match.start()] + match.group(1) + new_body + match.group(3) + text[match.end() :]

    return _patch_file(ugc_smali, transform, verbose=verbose, tag="UGCVideo dynamic NSFW stream guard")


def _patch_setting_activity(root: Path, verbose: bool) -> bool:
    """Add 'NSFW Filter' toggle row (ON by default) to SettingActivity."""
    setting_act = _find_smali(root, "com/transsion/usercenter/setting/SettingActivity.smali")
    if setting_act is None:
        return False

    def transform(text: str) -> Optional[str]:
        if "nsfwContentItem:Lvw/b;" in text:
            return None

        updated = text

        # A. Add nsfwContentItem field
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor + "\n\n.field private nsfwContentItem:Lvw/b;",
            1,
        )

        # B. Insert NSFW content switch row at the bottom of the App Settings card in initData()
        nsfw_item_injection = (
            "\n    # Convert preceding bottom row background to middle row (white_6)\n"
            "    invoke-interface {v1}, Ljava/util/List;->size()I\n\n"
            "    move-result v2\n\n"
            "    add-int/lit8 v2, v2, -0x1\n\n"
            "    if-ltz v2, :cond_miku_nsfw_no_prev\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    check-cast v2, Lvw/b;\n\n"
            "    sget v3, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
            "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-virtual {v2, v3}, Lvw/b;->l(Ljava/lang/Integer;)V\n\n"
            "    :cond_miku_nsfw_no_prev\n"
            "    # Add NSFW Filter switch row (rounded bottom card, ON by default)\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/4 v5, 0x0\n\n"
            "    sget v13, Lcom/transsion/baseui/R$drawable;->bg_radius_bottom_6_color_white_6p:I\n\n"
            "    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v7, 0x3\n\n"
            '    const-string v8, "NSFW Filter"\n\n'
            "    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;\n\n"
            "    move-result-object v9\n\n"
            "    invoke-virtual {v9}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;\n\n"
            "    move-result-object v9\n\n"
            '    const-string v10, "hi"\n\n'
            "    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v9\n\n"
            "    if-eqz v9, :cond_miku_nsfw_en\n\n"
            '    const-string v8, "NSFW \\u092b\\u093f\\u0932\\u094d\\u091f\\u0930"\n\n'
            "    :cond_miku_nsfw_en\n"
            "    const/4 v9, 0x0\n\n"
            "    invoke-static {v0}, Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v10\n\n"
            "    const/4 v11, 0x1\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->nsfwContentItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        cache_block_anchor = "\n    # Miku Clear cache block"
        oled_anchor = (
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->oledModeItem:Lvw/b;\n\n"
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

        if cache_block_anchor in updated:
            updated = updated.replace(
                cache_block_anchor,
                nsfw_item_injection + "\n" + cache_block_anchor,
                1,
            )
        elif oled_anchor in updated:
            updated = updated.replace(oled_anchor, oled_anchor + "\n" + nsfw_item_injection, 1)
        elif clean_anchor in updated:
            prefix = clean_anchor.replace("\n\n    # Hide login button", "")
            updated = updated.replace(
                clean_anchor,
                prefix + "\n" + nsfw_item_injection + "\n\n    # Hide login button",
                1,
            )
        elif stock_anchor in updated:
            updated = updated.replace(stock_anchor, stock_anchor + "\n" + nsfw_item_injection, 1)
        else:
            raise RuntimeError("App settings card tail anchor not found in SettingActivity.initData()")

        # C. Keep nsfwContentItem synced on onResume()
        resume_re = re.compile(
            r"(\.method public onResume\(\)V\n\s+\.locals )(\d+)(.*?)(    return-void\n\.end method)",
            re.DOTALL,
        )
        m_res = resume_re.search(updated)
        if not m_res:
            raise RuntimeError("onResume method not found in SettingActivity.smali")
        new_locals = max(int(m_res.group(2)), 2)
        sync_code = (
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->nsfwContentItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_nsfw_resume_done\n\n"
            "    invoke-static {p0}, Lcom/miku/filter/NsfwFilterToggleHelper;->isEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    :cond_miku_nsfw_resume_done\n"
        )
        updated = (
            updated[: m_res.start()]
            + f"{m_res.group(1)}{new_locals}{m_res.group(3)}{sync_code}{m_res.group(4)}"
            + updated[m_res.end() :]
        )

        # D. Intercept NSFW content row clicks in g1() without requiring app restart
        click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
        if click_anchor not in updated:
            raise RuntimeError("Click handler anchor not found in SettingActivity.g1")

        click_injection = (
            "    :cond_0\n"
            "    check-cast p1, Lvw/b;\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->nsfwContentItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_nsfw_skip\n\n"
            "    invoke-static {p0}, Lcom/miku/filter/NsfwFilterToggleHelper;->toggle(Landroid/content/Context;)Z\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_nsfw_skip"
        )
        updated = updated.replace(click_anchor, click_injection, 1)

        return updated

    return _patch_file(setting_act, transform, verbose=verbose, tag="SettingActivity NSFW content switch")


def apply_hook(decompiled_dir: str | Path, app_profile, verbose: bool = False) -> bool:
    """Wire dynamic NSFW filter toggle into Settings and Family Mode stream guards."""
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying nsfw_content_toggle hook...")

    changes = 0
    if _patch_setting_switch_adapter(root, verbose):
        changes += 1
    if _patch_subject_family_mode(root, verbose):
        changes += 1
    if _patch_ugc_family_mode(root, verbose):
        changes += 1
    if _patch_setting_activity(root, verbose):
        changes += 1

    if verbose:
        print(f"  [OK] nsfw_content_toggle applied across {changes} file edits")
    return changes > 0
