#!/usr/bin/env python3
"""
Independent hook: permissions_manager

Consolidates all runtime permission controls and granular notification routing
for MovieBox / Miku into an independent Settings -> Permissions screen
(`app.patches.ui.PermissionsActivity`):
1. Replaces "Notifications" with "Permissions" (showing live `granted/total` badge)
   and removes the standalone "Download in background" toggle from Settings.
2. Enforces Master app notifications disable + per-category notification gates
   across download progress, download completion, suggestions/reminders,
   notification toolbar widget, and media player controls.
3. Routes permanently-denied storage permission recovery cleanly across OEM ROMs
   via PermissionsHelper instead of hardcoded Google PermissionController intents.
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


# ---------------------------------------------------------------------------
# 1. AndroidManifest.xml: register PermissionsActivity
# ---------------------------------------------------------------------------

def _patch_manifest(root: Path, verbose: bool) -> bool:
    manifest = root / "AndroidManifest.xml"

    def transform(text: str) -> Optional[str]:
        if "app.patches.ui.PermissionsActivity" in text:
            return None

        activity_tag = (
            '        <activity android:exported="false" android:launchMode="singleTask" '
            'android:name="app.patches.ui.PermissionsActivity" '
            'android:screenOrientation="portrait" />'
        )
        anchor = 'android:name="com.transsion.usercenter.setting.SettingNoticeActivity"'
        idx = text.find(anchor)
        if idx != -1:
            line_start = text.rfind("\n", 0, idx)
            insert_pos = line_start + 1 if line_start != -1 else idx
            return text[:insert_pos] + activity_tag + "\n" + text[insert_pos:]

        end_app = "    </application>"
        if end_app in text:
            return text.replace(end_app, activity_tag + "\n" + end_app, 1)

        if "</application>" in text:
            return text.replace("</application>", activity_tag + "\n</application>", 1)

        raise RuntimeError("</application> anchor not found in AndroidManifest.xml")

    return _patch_file(manifest, transform, verbose=verbose, tag="Register PermissionsActivity in AndroidManifest")


# ---------------------------------------------------------------------------
# 2. Setting arrow adapter: allow custom string title when titleResId == 0
# ---------------------------------------------------------------------------

def _patch_arrow_setting_adapter(root: Path, verbose: bool) -> bool:
    adapter = _find_smali(root, "com/transsion/usercenter/setting/adapter/e.smali")

    def transform(text: str) -> Optional[str]:
        if "styleSettingsArrowRow" in text:
            return None

        updated = text
        if "cond_miku_arrow_title" not in updated:
            title_anchor = (
                "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
                "    move-result v1\n\n"
                "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V"
            )
            if title_anchor not in updated:
                raise RuntimeError("Arrow title binding anchor not found in setting/adapter/e.smali")

            title_replacement = (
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
            updated = updated.replace(title_anchor, title_replacement, 1)

        tips_anchor = (
            "    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V\n\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;"
        )
        if tips_anchor in updated:
            tips_replacement = (
                "    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V\n\n"
                "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_5\n\n"
                "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;"
            )
            updated = updated.replace(tips_anchor, tips_replacement, 1)

        style_anchor = "    sget v0, Lcom/transsion/usercenter/R$id;->tv_tips:I"
        if style_anchor in updated and "styleSettingsArrowRow" not in updated:
            style_block = (
                "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                "    sget v1, Lcom/transsion/usercenter/R$id;->tv_title:I\n\n"
                "    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
                "    move-result-object v1\n\n"
                "    check-cast v1, Landroid/widget/TextView;\n\n"
                "    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-virtual {p2}, Lvw/b;->b()Ljava/lang/String;\n\n"
                "    move-result-object v2\n\n"
                "    invoke-virtual {p2}, Lvw/b;->a()Ljava/lang/Integer;\n\n"
                "    move-result-object v3\n\n"
                "    if-eqz v3, :cond_miku_arrow_bg0\n\n"
                "    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I\n\n"
                "    move-result v3\n\n"
                "    goto :goto_miku_arrow_bg\n\n"
                "    :cond_miku_arrow_bg0\n"
                "    const/4 v3, 0x0\n\n"
                "    :goto_miku_arrow_bg\n"
                "    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/PermissionsHelper;->styleSettingsArrowRow(Landroid/view/View;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V\n\n"
                "    const/4 v1, 0x0\n\n"
                "    const/4 v3, 0x1\n\n"
                "    sget v0, Lcom/transsion/usercenter/R$id;->tv_tips:I"
            )
            updated = updated.replace(style_anchor, style_block, 1)

        return updated

    return _patch_file(adapter, transform, verbose=verbose, tag="Setting arrow custom string title support")


def _patch_switch_setting_adapter(root: Path, verbose: bool) -> bool:
    adapter = _find_smali(root, "com/transsion/usercenter/setting/adapter/g.smali")

    def transform(text: str) -> Optional[str]:
        if "styleSettingsSwitchRow" in text:
            return None

        updated = text

        payload_anchor = (
            "    check-cast p1, Lcom/tn/lib/view/SwitchButton;\n\n"
            "    if-eqz p1, :cond_0\n\n"
            "    invoke-virtual {p2}, Lvw/b;->f()Z\n\n"
            "    move-result p2\n\n"
            "    invoke-virtual {p1, p2}, Lcom/tn/lib/view/SwitchButton;->setChecked(Z)V"
        )
        if payload_anchor in updated:
            payload_header_anchor = ".method public A(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/b;Ljava/util/List;)V\n    .locals 1"
            if payload_header_anchor in updated:
                updated = updated.replace(
                    payload_header_anchor,
                    ".method public A(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/b;Ljava/util/List;)V\n    .locals 2",
                    1,
                )
            payload_repl = (
                "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
                "    move-result-object p3\n\n"
                "    invoke-virtual {p2}, Lvw/b;->b()Ljava/lang/String;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-static {v0, p3, v1}, Lapp/patches/ui/PermissionsHelper;->refreshSettingsSwitchRow(Landroid/view/View;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V\n\n"
                "    sget p3, Lcom/transsion/usercenter/R$id;->switchBtn:I\n\n"
                "    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;\n\n"
                "    move-result-object p1\n\n"
                "    check-cast p1, Lapp/patches/ui/MikuSwitchView;\n\n"
                "    if-eqz p1, :cond_0\n\n"
                "    invoke-virtual {p2}, Lvw/b;->f()Z\n\n"
                "    move-result p2\n\n"
                "    invoke-virtual {p1, p2}, Lapp/patches/ui/MikuSwitchView;->setCheckedAnimated(Z)V"
            )
            payload_full_target = (
                "    sget p3, Lcom/transsion/usercenter/R$id;->switchBtn:I\n\n"
                "    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;\n\n"
                "    move-result-object p1\n\n"
                + payload_anchor
            )
            if payload_full_target in updated:
                updated = updated.replace(payload_full_target, payload_repl, 1)
            else:
                updated = updated.replace(
                    payload_anchor,
                    "    check-cast p1, Lapp/patches/ui/MikuSwitchView;\n\n"
                    "    if-eqz p1, :cond_0\n\n"
                    "    invoke-virtual {p2}, Lvw/b;->f()Z\n\n"
                    "    move-result p2\n\n"
                    "    invoke-virtual {p1, p2}, Lapp/patches/ui/MikuSwitchView;->setCheckedAnimated(Z)V",
                    1,
                )

        bind_anchor = (
            "    check-cast v0, Lcom/tn/lib/view/SwitchButton;\n\n"
            "    new-instance v1, Lcom/transsion/usercenter/setting/adapter/f;\n\n"
            "    invoke-direct {v1, p1}, Lcom/transsion/usercenter/setting/adapter/f;-><init>(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V\n\n"
            "    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n"
            "    invoke-virtual {p2}, Lvw/b;->f()Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/view/SwitchButton;->setChecked(Z)V"
        )
        if bind_anchor in updated:
            bind_repl = (
                "    check-cast v0, Lapp/patches/ui/MikuSwitchView;\n\n"
                "    new-instance v1, Lcom/transsion/usercenter/setting/adapter/f;\n\n"
                "    invoke-direct {v1, p1}, Lcom/transsion/usercenter/setting/adapter/f;-><init>(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V\n\n"
                "    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n"
                "    invoke-virtual {p2}, Lvw/b;->f()Z\n\n"
                "    move-result v1\n\n"
                "    invoke-virtual {v0, v1}, Lapp/patches/ui/MikuSwitchView;->setCheckedInstant(Z)V"
            )
            updated = updated.replace(bind_anchor, bind_repl, 1)

        bg_anchor = (
            "    sget v0, Lcom/transsion/usercenter/R$id;->bgView:I\n\n"
            "    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;"
        )
        if bg_anchor not in updated:
            return None

        style_block = (
            "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
            "    sget v1, Lcom/transsion/usercenter/R$id;->tvTitle:I\n\n"
            "    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
            "    move-result-object v1\n\n"
            "    check-cast v1, Landroid/widget/TextView;\n\n"
            "    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {p2}, Lvw/b;->b()Ljava/lang/String;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-virtual {p2}, Lvw/b;->a()Ljava/lang/Integer;\n\n"
            "    move-result-object p2\n\n"
            "    const/4 v2, 0x0\n\n"
            "    if-eqz p2, :cond_miku_sw_bg0\n\n"
            "    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I\n\n"
            "    move-result v2\n\n"
            "    :cond_miku_sw_bg0\n"
            "    invoke-static {v0, v1, v3, v2}, Lapp/patches/ui/PermissionsHelper;->styleSettingsSwitchRow(Landroid/view/View;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V\n\n"
            "    return-void\n\n"
            "    sget v0, Lcom/transsion/usercenter/R$id;->bgView:I\n\n"
            "    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;"
        )
        return updated.replace(bg_anchor, style_block, 1)

    return _patch_file(adapter, transform, verbose=verbose, tag="Setting switch card & subtitle styling")


# ---------------------------------------------------------------------------
# 3. SettingActivity: Notifications -> Permissions, remove Download row, live refresh
# ---------------------------------------------------------------------------

def _patch_setting_activity(root: Path, verbose: bool) -> bool:
    setting_act = _find_smali(root, "com/transsion/usercenter/setting/SettingActivity.smali")

    def transform(text: str) -> Optional[str]:
        if "permissionsItem:Lvw/b;" in text:
            return None

        updated = text

        # A. Add permissionsItem & mediaControlsItem fields
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor + "\n\n.field private permissionsItem:Lvw/b;\n\n.field private mediaControlsItem:Lvw/b;",
            1,
        )

        # B. Replace UserSettingType;->NOTIFICATION row in initData()
        notif_block_re = re.compile(
            r"    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            r"    sget v3, Lcom/transsion/usercenter/R\$string;->notifications:I\n\n"
            r"    sget-object v4, Lcom/transsion/usercenter/setting/bean/UserSettingType;->NOTIFICATION:Lcom/transsion/usercenter/setting/bean/UserSettingType;\n\n"
            r"    sget v2, [^\n]+\n\n"
            r"    new-instance v15, Lvw/b;\n\n"
            r"    invoke-static \{v2\}[^\n]+\n\n"
            r"    move-result-object v6\n\n"
            r"    const/16 v13, 0x[0-9a-f]+\n\n"
            r"    const/4 v7, 0x0\n\n"
            r"    move-object v2, v15\n\n"
            r"    invoke-direct/range \{v2 \.\. v14\}, Lvw/b;-><init>\([^\n]+\n\n"
            r"    invoke-interface \{v1, v15\}, Ljava/util/List;->add\(Ljava/lang/Object;\)Z",
            re.DOTALL,
        )
        m_notif = notif_block_re.search(updated)
        if not m_notif:
            raise RuntimeError("NOTIFICATION row anchor not found in SettingActivity.initData()")

        perm_row_block = (
            "    # Miku Permissions row (replaces Notifications, live status count)\n"
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->getSummaryLabel(Landroid/content/Context;)Ljava/lang/String;\n\n"
            "    move-result-object v5\n\n"
            "    sget v2, Lcom/transsion/baseui/R$drawable;->bg_radius_top_6_color_white_6p:I\n\n"
            "    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v7, 0x1\n\n"
            "    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z\n\n"
            "    move-result v8\n\n"
            "    if-eqz v8, :cond_miku_perm_title_en\n\n"
            '    const-string v8, "\\u0905\\u0928\\u0941\\u092e\\u0924\\u093f\\u092f\\u093e\\u0901"\n\n'
            "    goto :cond_miku_perm_title_done\n\n"
            "    :cond_miku_perm_title_en\n"
            '    const-string v8, "Permissions"\n\n'
            "    :cond_miku_perm_title_done\n"
            "    const/4 v9, 0x0\n\n"
            "    const/4 v10, 0x0\n\n"
            "    const/4 v11, 0x0\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->permissionsItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
            "    # Restore shared zeroed registers expected by the following Language row constructor\n"
            "    const/4 v5, 0x0\n\n"
            "    const/4 v7, 0x0\n\n"
            "    const/4 v8, 0x0"
        )
        updated = updated[: m_notif.start()] + perm_row_block + updated[m_notif.end() :]

        # C. Remove standalone "Download in background" (p) switch from initData()
        p_add_anchor = (
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    iget-object v2, v0, Lcom/transsion/usercenter/setting/SettingActivity;->p:Lvw/b;\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )
        if p_add_anchor in updated:
            updated = updated.replace(
                p_add_anchor,
                "    # Download in background (SettingActivity;->p) moved under Permissions\n\n"
                "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;",
                1,
            )

        # C2. Insert Media Player Controls toggle directly below pipModeItem (if present)
        pip_add_anchor = (
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->pipModeItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )
        if pip_add_anchor in updated:
            media_item_block = (
                pip_add_anchor
                + "\n\n    # Convert pipModeItem row background to middle row (white_6)\n"
                "    sget v3, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
                "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
                "    move-result-object v3\n\n"
                "    invoke-virtual {v15, v3}, Lvw/b;->l(Ljava/lang/Integer;)V\n\n"
                "    # Add Media Player Controls row (strictly linked to PiP, rounded bottom card)\n"
                "    new-instance v15, Lvw/b;\n\n"
                "    const/4 v3, 0x0\n\n"
                "    const/4 v4, 0x0\n\n"
                "    const/4 v5, 0x0\n\n"
                "    sget v13, Lcom/transsion/baseui/R$drawable;->bg_radius_bottom_6_color_white_6p:I\n\n"
                "    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
                "    move-result-object v6\n\n"
                "    const/4 v7, 0x3\n\n"
                '    const-string v8, "Media Player Controls"\n\n'
                "    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z\n\n"
                "    move-result v9\n\n"
                "    if-eqz v9, :cond_miku_media_title_en\n\n"
                '    const-string v8, "\\u092e\\u0940\\u0921\\u093f\\u092f\\u093e \\u092a\\u094d\\u0932\\u0947\\u092f\\u0930 \\u0915\\u0902\\u091f\\u094d\\u0930\\u094b\\u0932"\n\n'
                "    :cond_miku_media_title_en\n"
                "    const/4 v9, 0x0\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result v10\n\n"
                "    const/4 v11, 0x1\n\n"
                "    const/4 v12, 0x0\n\n"
                "    move-object v2, v15\n\n"
                "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
                "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->mediaControlsItem:Lvw/b;\n\n"
                "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
            )
            updated = updated.replace(pip_add_anchor, media_item_block, 1)

        # D. Prevent stale index-1 i1(Long) callback from overwriting permissionsItem.c
        i1_anchor = (
            "    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lvw/b;"
        )
        if i1_anchor in updated:
            updated = updated.replace(
                i1_anchor,
                i1_anchor
                + "\n\n    iget-object v2, p0, Lcom/transsion/usercenter/setting/SettingActivity;->permissionsItem:Lvw/b;\n\n"
                "    if-ne v0, v2, :cond_miku_i1_not_perm\n\n"
                "    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
                "    return-object p0\n\n"
                "    :cond_miku_i1_not_perm",
                1,
            )

        # E. Sync Permissions summary badge on onResume()
        resume_re = re.compile(
            r"(\.method public onResume\(\)V\n\s+\.locals )(\d+)(.*?)(    return-void\n\.end method)",
            re.DOTALL,
        )
        m_res = resume_re.search(updated)
        if not m_res:
            raise RuntimeError("onResume method not found in SettingActivity.smali")
        new_locals = max(int(m_res.group(2)), 2)
        sync_code = (
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->permissionsItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_perm_resume_done\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getSummaryLabel(Landroid/content/Context;)Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->m(Ljava/lang/String;)V\n\n"
            "    iget-object v1, p0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I\n\n"
            "    move-result v0\n\n"
            "    if-ltz v0, :cond_miku_perm_resume_done\n\n"
            "    iget-object v1, p0, Lcom/transsion/usercenter/setting/SettingActivity;->a:Lcom/transsion/usercenter/setting/adapter/d;\n\n"
            "    if-eqz v1, :cond_miku_perm_resume_done\n\n"
            "    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V\n\n"
            "    :cond_miku_perm_resume_done\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->mediaControlsItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_media_resume_done\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    :cond_miku_media_resume_done\n"
        )
        updated = (
            updated[: m_res.start()]
            + f"{m_res.group(1)}{new_locals}{m_res.group(3)}{sync_code}{m_res.group(4)}"
            + updated[m_res.end() :]
        )

        # F. Intercept Permissions row clicks in g1() to launch PermissionsActivity
        click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
        if click_anchor not in updated:
            raise RuntimeError("Click handler anchor not found in SettingActivity.g1")
        click_injection = (
            "    :cond_0\n"
            "    check-cast p1, Lvw/b;\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->permissionsItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_perm_skip\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->openPermissionsActivity(Landroid/content/Context;)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_perm_skip\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->mediaControlsItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_media_ctrl_skip\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->toggleMediaControlsEnabled(Landroid/content/Context;)Z\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_media_ctrl_skip"
        )
        updated = updated.replace(click_anchor, click_injection, 1)

        # F2. Sync mediaControlsItem immediately when pipModeItem is toggled
        pip_click_anchor = (
            "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->togglePipEnabled()Z\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    return-void"
        )
        if pip_click_anchor in updated:
            pip_click_repl = (
                "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->togglePipEnabled()Z\n\n"
                "    move-result v0\n\n"
                "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
                "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
                "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->mediaControlsItem:Lvw/b;\n\n"
                "    if-eqz v0, :cond_miku_pip_media_synced\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result v1\n\n"
                "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
                "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
                "    :cond_miku_pip_media_synced\n"
                "    return-void"
            )
            updated = updated.replace(pip_click_anchor, pip_click_repl, 1)

        # G. Style Settings top bar to match PermissionsActivity chrome
        chrome_anchor = "    invoke-virtual {v0, v1}, Lcom/tn/lib/view/TitleLayout;->setTitleText(I)Lcom/tn/lib/view/TitleLayout;"
        if chrome_anchor in updated:
            updated = updated.replace(
                chrome_anchor,
                chrome_anchor + "\n\n    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->applySettingsChrome(Landroid/app/Activity;Landroid/view/View;)V",
                1,
            )

        return updated

    return _patch_file(setting_act, transform, verbose=verbose, tag="SettingActivity Permissions row")


# ---------------------------------------------------------------------------
# 4. Granular Notification Category Routing & Master Switch Enforcement
# ---------------------------------------------------------------------------

def _patch_download_notifications(root: Path, verbose: bool) -> int:
    edits = 0

    # A. DownloadNotificationUtils: gate G() (suggestions) & I() (custom status notification)
    dnu = _find_smali(root, "com/transsnet/downloader/notification/DownloadNotificationUtils.smali")

    def transform_dnu(text: str) -> Optional[str]:
        if "allowDownloadCustomViewStatus" in text:
            return None

        updated = text

        g_anchor = ".method public final G()V\n    .locals 2"
        if g_anchor in updated:
            g_repl = (
                ".method public final G()V\n"
                "    .locals 2\n\n"
                "    const/4 v0, 0x0\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->allowSuggestions(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-nez v0, :cond_miku_allow_g\n\n"
                "    return-void\n\n"
                "    :cond_miku_allow_g"
            )
            updated = updated.replace(g_anchor, g_repl, 1)

        i_anchor = (
            "    invoke-virtual {v4, v0}, Landroidx/core/app/NotificationCompat$m;->r(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$m;\n\n"
            "    const-string v0, \"download_notify\""
        )
        if i_anchor not in updated:
            raise RuntimeError("Notification post anchor not found in DownloadNotificationUtils.I()")

        i_repl = (
            "    invoke-virtual {v4, v0}, Landroidx/core/app/NotificationCompat$m;->r(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$m;\n\n"
            "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I\n\n"
            "    move-result v4\n\n"
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v6\n\n"
            "    invoke-static {v6, v4}, Lapp/patches/ui/PermissionsHelper;->allowDownloadCustomViewStatus(Landroid/content/Context;I)Z\n\n"
            "    move-result v4\n\n"
            "    if-nez v4, :cond_miku_allow_i_notify\n\n"
            "    add-int/lit8 v4, v1, -0x1\n\n"
            "    invoke-direct {p0, v4}, Lcom/transsnet/downloader/notification/DownloadNotificationUtils;->l(I)V\n\n"
            "    invoke-direct {p0}, Lcom/transsnet/downloader/notification/DownloadNotificationUtils;->B()Landroid/app/NotificationManager;\n\n"
            "    move-result-object v4\n\n"
            "    invoke-virtual {v4, v1}, Landroid/app/NotificationManager;->cancel(I)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_allow_i_notify\n"
            "    const-string v0, \"download_notify\""
        )
        updated = updated.replace(i_anchor, i_repl, 1)
        return updated

    if _patch_file(dnu, transform_dnu, verbose=verbose, tag="DownloadNotificationUtils routing"):
        edits += 1

    # B. DownloadNotificationUtils$a: gate Glide-backed completion/suggestion notifications
    dnu_a = _find_smali(root, "com/transsnet/downloader/notification/DownloadNotificationUtils$a.smali")

    def transform_dnu_a(text: str) -> Optional[str]:
        if "allowDownloadStatusPost" in text:
            return None

        anchor = (
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-static {v1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$m;->c()Landroid/app/Notification;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-virtual {v1, v14, v0}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V"
        )
        if anchor not in text:
            raise RuntimeError("onResourceReady notify anchor not found in DownloadNotificationUtils$a.smali")

        repl = (
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v1\n\n"
            "    move-object/from16 v2, p0\n\n"
            "    iget-boolean v2, v2, Lcom/transsnet/downloader/notification/DownloadNotificationUtils$a;->b:Z\n\n"
            "    invoke-static {v1, v2}, Lapp/patches/ui/PermissionsHelper;->allowDownloadStatusPost(Landroid/content/Context;Z)Z\n\n"
            "    move-result v2\n\n"
            "    if-eqz v2, :cond_miku_skip_a_notify\n\n"
            "    invoke-static {v1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$m;->c()Landroid/app/Notification;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-virtual {v1, v14, v0}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
            "    :cond_miku_skip_a_notify"
        )
        return text.replace(anchor, repl, 1)

    if _patch_file(dnu_a, transform_dnu_a, verbose=verbose, tag="DownloadNotificationUtils$a status/suggestion gate"):
        edits += 1

    # C. DownloadGuard$progress$1
    dg_prog = _find_smali(root, "com/transsnet/downloader/guard/DownloadGuard$progress$1.smali")

    def transform_dg_prog(text: str) -> Optional[str]:
        if "allowDownloadProgress" in text:
            return None

        anchor = (
            "    iget v0, p0, Lcom/transsnet/downloader/guard/DownloadGuard$progress$1;->$nofId:I\n\n"
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-static {v1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v1, v0, p1}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V"
        )
        if anchor not in text:
            raise RuntimeError("Progress notify anchor not found in DownloadGuard$progress$1.smali")

        repl = (
            "    iget v0, p0, Lcom/transsnet/downloader/guard/DownloadGuard$progress$1;->$nofId:I\n\n"
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-static {v1}, Lapp/patches/ui/PermissionsHelper;->allowDownloadProgress(Landroid/content/Context;)Z\n\n"
            "    move-result v2\n\n"
            "    if-eqz v2, :cond_miku_guard_prog_skip\n\n"
            "    invoke-static {v1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v1, v0, p1}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
            "    goto :cond_miku_guard_prog_done\n\n"
            "    :cond_miku_guard_prog_skip\n"
            "    invoke-static {v1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v1, v0}, Landroidx/core/app/t;->b(I)V\n\n"
            "    :cond_miku_guard_prog_done"
        )
        return text.replace(anchor, repl, 1)

    if _patch_file(dg_prog, transform_dg_prog, verbose=verbose, tag="DownloadGuard$progress$1 gate"):
        edits += 1

    # D. DownloadGuard$otherStatus$1
    dg_other = _find_smali(root, "com/transsnet/downloader/guard/DownloadGuard$otherStatus$1.smali")

    def transform_dg_other(text: str) -> Optional[str]:
        if "allowDownloadProgress" in text:
            return None

        anchor = (
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v0\n\n"
            "    const/16 v1, 0x2766\n\n"
            "    invoke-virtual {v0, v1, p1}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V"
        )
        if anchor not in text:
            raise RuntimeError("otherStatus notify anchor not found in DownloadGuard$otherStatus$1.smali")

        repl = (
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->allowDownloadProgress(Landroid/content/Context;)Z\n\n"
            "    move-result v2\n\n"
            "    const/16 v1, 0x2766\n\n"
            "    if-eqz v2, :cond_miku_guard_other_skip\n\n"
            "    invoke-static {v0}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-virtual {v0, v1, p1}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
            "    goto :goto_miku_guard_other_done\n\n"
            "    :cond_miku_guard_other_skip\n"
            "    invoke-static {v0}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-virtual {v0, v1}, Landroidx/core/app/t;->b(I)V\n\n"
            "    :goto_miku_guard_other_done"
        )
        return text.replace(anchor, repl, 1)

    if _patch_file(dg_other, transform_dg_other, verbose=verbose, tag="DownloadGuard$otherStatus$1 gate"):
        edits += 1

    # E. DownloadGuardService: keep API 26-28 startForeground intact, gate NotificationManagerCompat.f()
    dg_svc = _find_smali(root, "com/transsnet/downloader/guard/DownloadGuardService.smali")

    def transform_dg_svc(text: str) -> Optional[str]:
        if "allowDownloadProgress" in text:
            return None

        method_header = ".method public onStartCommand(Landroid/content/Intent;II)I\n    .locals 0"
        if method_header not in text:
            return None

        updated = text.replace(
            method_header,
            ".method public onStartCommand(Landroid/content/Intent;II)I\n    .locals 1",
            1,
        )

        post_block = (
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object p1\n\n"
            "    invoke-static {p1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
            "    move-result-object p1\n\n"
            "    invoke-direct {p0}, Lcom/transsnet/downloader/guard/DownloadGuardService;->a()Landroid/app/Notification;\n\n"
            "    move-result-object p3\n\n"
            "    invoke-virtual {p1, p2, p3}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V"
        )
        idx = 0
        while post_block in updated:
            idx += 1
            lbl = f"cond_miku_guard_svc_skip_{idx}"
            repl = (
                "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                "    move-result-object p1\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowDownloadProgress(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                f"    if-eqz v0, :{lbl}\n\n"
                "    invoke-static {p1}, Landroidx/core/app/t;->d(Landroid/content/Context;)Landroidx/core/app/t;\n\n"
                "    move-result-object p1\n\n"
                "    invoke-direct {p0}, Lcom/transsnet/downloader/guard/DownloadGuardService;->a()Landroid/app/Notification;\n\n"
                "    move-result-object p3\n\n"
                "    invoke-virtual {p1, p2, p3}, Landroidx/core/app/t;->f(ILandroid/app/Notification;)V\n\n"
                f"    :{lbl}"
            )
            updated = updated.replace(post_block, repl, 1)

        return updated if idx > 0 else None

    if _patch_file(dg_svc, transform_dg_svc, verbose=verbose, tag="DownloadGuardService notification gate"):
        edits += 1

    return edits


def _patch_toolbar_notification(root: Path, verbose: bool) -> bool:
    toolbar_cb = _find_smali(
        root,
        "com/transsion/push/feature/toolbar/ToolbarNotificationUtils$checkNotice$1$1$1.smali",
    )

    def transform(text: str) -> Optional[str]:
        if "allowNotificationWidget" in text:
            return None

        anchor = (
            "    invoke-static {p1}, Lkotlin/ResultKt;->b(Ljava/lang/Object;)V\n\n"
            "    const/4 p1, 0x1"
        )
        if anchor not in text:
            raise RuntimeError("checkNotice invokeSuspend anchor not found")

        repl = (
            "    invoke-static {p1}, Lkotlin/ResultKt;->b(Ljava/lang/Object;)V\n\n"
            "    const/4 p1, 0x0\n\n"
            "    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->allowNotificationWidget(Landroid/content/Context;)Z\n\n"
            "    move-result p1\n\n"
            "    if-nez p1, :cond_miku_allow_widget\n\n"
            "    sget-object p1, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
            "    return-object p1\n\n"
            "    :cond_miku_allow_widget\n"
            "    const/4 p1, 0x1"
        )
        return text.replace(anchor, repl, 1)

    return _patch_file(toolbar_cb, transform, verbose=verbose, tag="ToolbarNotificationUtils widget gate")


def _patch_mediasession(root: Path, verbose: bool) -> int:
    edits = 0

    media_h = _find_smali(root, "com/transsion/player/mediasession/h.smali")

    def transform_h(text: str) -> Optional[str]:
        if "cond_miku_m_allow" in text and "allowMediaControls" in text:
            return None
        updated = text
        # 1. Gate o() notification & session activation (skip if disable_media_player_status neutralized o())
        anchor_o = "    :cond_play_state\n    if-eqz p4, :cond_session_active"
        if "allowMediaControls" not in updated and anchor_o in updated:
            repl_o = (
                "    :cond_play_state\n"
                "    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-nez v0, :cond_miku_allow_media\n\n"
                "    goto :goto_stop_notify\n\n"
                "    :cond_miku_allow_media\n"
                "    if-eqz p4, :cond_session_active"
            )
            updated = updated.replace(anchor_o, repl_o, 1)

        # 2. Gate direct notification builder m() as well
        anchor_m = ".method private final m(Lcom/transsion/player/mediasession/MediaService;Lcom/transsion/player/mediasession/MediaItem;Ljava/lang/Integer;Landroid/support/v4/media/session/MediaSessionCompat;)V\n    .locals 6"
        if "cond_miku_m_allow" not in updated and anchor_m in updated:
            repl_m = (
                anchor_m
                + "\n\n    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-nez v0, :cond_miku_m_allow\n\n"
                "    invoke-virtual {p0}, Lcom/transsion/player/mediasession/h;->p()V\n\n"
                "    return-void\n\n"
                "    :cond_miku_m_allow"
            )
            updated = updated.replace(anchor_m, repl_m, 1)

        # 3. Clear MediaSession metadata in p() when dismissing notification/session
        anchor_p = "    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->d(Z)V"
        if "->h(Landroid/support/v4/media/MediaMetadataCompat;)V" not in updated and anchor_p in updated:
            repl_p = (
                "    const/4 v1, 0x0\n\n"
                "    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->h(Landroid/support/v4/media/MediaMetadataCompat;)V\n\n"
                "    const/4 v1, 0x0\n\n"
                + anchor_p
            )
            updated = updated.replace(anchor_p, repl_p, 1)

        return updated if updated != text else None

    if _patch_file(media_h, transform_h, verbose=verbose, tag="Media player notification controls gate"):
        edits += 1

    # 2. MediaBrowserCompatHelper: do not bind MediaService or dispatch playback updates when disabled
    mbh = _find_smali(root, "com/transsion/player/mediasession/MediaBrowserCompatHelper.smali")

    def transform_mbh(text: str) -> Optional[str]:
        if "cond_miku_mbh_allow" in text:
            return None
        updated = text
        for sig, tag in (
            (".method public final p(Lkotlin/jvm/functions/Function1;)V\n    .locals 9", "p"),
            (".method public final r(Lcom/transsion/player/mediasession/MediaItem;)V\n    .locals 1", "r"),
            (".method public final t(Lcom/transsion/player/mediasession/MediaItem;)V\n    .locals 1", "t"),
        ):
            if sig in updated:
                guard = (
                    sig
                    + "\n\n    const/4 v0, 0x0\n\n"
                    "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                    "    move-result v0\n\n"
                    f"    if-nez v0, :cond_miku_mbh_allow_{tag}\n\n"
                    "    sget-object v0, Lcom/transsion/player/mediasession/h;->a:Lcom/transsion/player/mediasession/h;\n\n"
                    "    invoke-virtual {v0}, Lcom/transsion/player/mediasession/h;->p()V\n\n"
                    "    return-void\n\n"
                    f"    :cond_miku_mbh_allow_{tag}"
                )
                updated = updated.replace(sig, guard, 1)
        return updated if updated != text else None

    if _patch_file(mbh, transform_mbh, verbose=verbose, tag="MediaBrowserCompatHelper strict MediaControls gate"):
        edits += 1

    # 3. MediaService: refuse session creation & root binding when disabled
    ms = _find_smali(root, "com/transsion/player/mediasession/MediaService.smali")

    def transform_ms(text: str) -> Optional[str]:
        if "cond_miku_ms_allow" in text:
            return None
        updated = text
        on_create_anchor = ".method public onCreate()V\n    .locals 3\n\n    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onCreate()V"
        if on_create_anchor in updated:
            on_create_repl = (
                on_create_anchor
                + "\n\n    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-nez v0, :cond_miku_ms_allow_create\n\n"
                "    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V\n\n"
                "    return-void\n\n"
                "    :cond_miku_ms_allow_create"
            )
            updated = updated.replace(on_create_anchor, on_create_repl, 1)

        get_root_anchor = ".method public f(Ljava/lang/String;ILandroid/os/Bundle;)Landroidx/media/MediaBrowserServiceCompat$e;\n    .locals 0"
        if get_root_anchor in updated:
            get_root_repl = (
                ".method public f(Ljava/lang/String;ILandroid/os/Bundle;)Landroidx/media/MediaBrowserServiceCompat$e;\n"
                "    .locals 0\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result p2\n\n"
                "    if-nez p2, :cond_miku_ms_allow_root\n\n"
                "    const/4 p1, 0x0\n\n"
                "    return-object p1\n\n"
                "    :cond_miku_ms_allow_root"
            )
            updated = updated.replace(get_root_anchor, get_root_repl, 1)
        return updated if updated != text else None

    if _patch_file(ms, transform_ms, verbose=verbose, tag="MediaService strict MediaSessionCompat gate"):
        edits += 1

    # 4. mediasession/f.smali: block PlaybackStateCompat updates & play action dispatch when disabled
    media_f = _find_smali(root, "com/transsion/player/mediasession/f.smali")

    def transform_f(text: str) -> Optional[str]:
        if "cond_miku_f_allow" in text:
            return None
        updated = text
        e_anchor = ".method public e(Ljava/lang/String;Landroid/os/Bundle;)V\n    .locals 3\n\n    invoke-super {p0, p1, p2}, Landroid/support/v4/media/session/MediaSessionCompat$b;->e(Ljava/lang/String;Landroid/os/Bundle;)V"
        if e_anchor in updated:
            e_repl = (
                e_anchor
                + "\n\n    const/4 v0, 0x0\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-nez v0, :cond_miku_f_allow_e\n\n"
                "    sget-object v0, Lcom/transsion/player/mediasession/h;->a:Lcom/transsion/player/mediasession/h;\n\n"
                "    invoke-virtual {v0}, Lcom/transsion/player/mediasession/h;->p()V\n\n"
                "    return-void\n\n"
                "    :cond_miku_f_allow_e"
            )
            updated = updated.replace(e_anchor, e_repl, 1)

        g_anchor = (
            "    iget-object v0, p0, Lcom/transsion/player/mediasession/f;->f:Landroid/support/v4/media/session/MediaSessionCompat;\n\n"
            "    if-eqz v0, :cond_1\n\n"
            "    invoke-virtual {v0, p1}, Landroid/support/v4/media/session/MediaSessionCompat;->i(Landroid/support/v4/media/session/PlaybackStateCompat;)V"
        )
        if g_anchor in updated:
            g_repl = (
                "    const/4 v0, 0x0\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_miku_f_g_dismiss\n\n"
                + g_anchor
                + "\n\n    goto :cond_1\n\n"
                "    :cond_miku_f_g_dismiss\n"
                "    sget-object v0, Lcom/transsion/player/mediasession/h;->a:Lcom/transsion/player/mediasession/h;\n\n"
                "    invoke-virtual {v0}, Lcom/transsion/player/mediasession/h;->p()V"
            )
            updated = updated.replace(g_anchor, g_repl, 1)
        return updated if updated != text else None

    if _patch_file(media_f, transform_f, verbose=verbose, tag="mediasession/f.smali PlaybackState strict gate"):
        edits += 1

    return edits


# ---------------------------------------------------------------------------
# 5. Storage & Battery Recovery Fallbacks Across OEM ROMs
# ---------------------------------------------------------------------------

def _patch_recovery_helpers(root: Path, verbose: bool) -> int:
    edits = 0

    vm_a0 = _find_smali(root, "com/transsnet/downloader/viewmodel/a0.smali")

    def transform_a0(text: str) -> Optional[str]:
        if "openStorageRecoverySettings" in text:
            return None

        pattern = re.compile(
            r"(\.method public final x\(\)V\n)(.*?)(^\.end method)",
            re.MULTILINE | re.DOTALL,
        )
        m = pattern.search(text)
        if not m:
            return None
        body = (
            "    .locals 1\n\n"
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->openStorageRecoverySettings(Landroid/content/Context;)V\n\n"
            "    return-void\n"
        )
        return text[: m.start()] + m.group(1) + body + m.group(3) + text[m.end() :]

    if _patch_file(vm_a0, transform_a0, verbose=verbose, tag="OEM-safe storage recovery in a0.x()"):
        edits += 1

    util_d = _find_smali(root, "com/transsnet/downloader/util/d.smali")

    def transform_d(text: str) -> Optional[str]:
        if "openBatteryOptimizationSettings" in text:
            return None

        anchor = (
            "    :catchall_0\n"
            "    move-exception p1\n\n"
            "    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V"
        )
        if anchor not in text:
            return None

        repl = (
            "    :catchall_0\n"
            "    move-exception p1\n\n"
            "    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V\n\n"
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object p1\n\n"
            "    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->openBatteryOptimizationSettings(Landroid/content/Context;)V"
        )
        return text.replace(anchor, repl, 1)

    if _patch_file(util_d, transform_d, verbose=verbose, tag="OEM-safe battery optimization fallback"):
        edits += 1

    return edits


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

def apply_hook(decompiled_dir: str | Path, app_profile, verbose: bool = False) -> bool:
    """Apply Permissions Hub UI, Settings integration, notification routing, and recovery hooks."""
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying permissions_manager hook...")

    changes = 0
    if _patch_manifest(root, verbose):
        changes += 1
    if _patch_arrow_setting_adapter(root, verbose):
        changes += 1
    if _patch_switch_setting_adapter(root, verbose):
        changes += 1
    if _patch_setting_activity(root, verbose):
        changes += 1
    changes += _patch_download_notifications(root, verbose)
    if _patch_toolbar_notification(root, verbose):
        changes += 1
    changes += _patch_mediasession(root, verbose)
    changes += _patch_recovery_helpers(root, verbose)

    if verbose:
        print(f"  [OK] permissions_manager applied across {changes} file edits")
    return changes > 0
