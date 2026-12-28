#!/usr/bin/env python3
"""
Hook: patch_settings_cards.py

Runs after all other SettingActivity hooks to:
1. Register app.patches.ui.NotificationsActivity in AndroidManifest.xml.
2. Add notificationsItem field and click routing to SettingActivity.
3. Call SettingsLayoutHelper.reorganize(this) at the end of initData(), in
   onResume() (after cache invalidation), and in onMikuUpdateStateChanged()
   to group rows into the 6 clean cards:
     - App & Updates (Miku + conditional Update Available)
     - Display (OLED Mode, Language)
     - Playback (Picture-in-Picture, Media Player Controls)
     - Content (NSFW Filter)
     - App access (Permissions, Notifications)
     - Device & storage (Haptics, Battery Saver, Clear cache)
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Optional


def _find_smali(root: Path, rel_path: str) -> Optional[Path]:
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            candidate = entry / rel_path
            if candidate.is_file():
                return candidate
    return None


def _patch_manifest(root: Path, verbose: bool = False) -> bool:
    manifest = root / "AndroidManifest.xml"
    if not manifest.is_file():
        return False
    text = manifest.read_text(encoding="utf-8", errors="ignore")
    if "app.patches.ui.NotificationsActivity" in text:
        return False

    tag = (
        '        <activity android:exported="false" android:launchMode="singleTask" '
        'android:name="app.patches.ui.NotificationsActivity" '
        'android:screenOrientation="portrait" />'
    )
    anchor = 'android:name="app.patches.ui.PermissionsActivity"'
    idx = text.find(anchor)
    if idx != -1:
        line_start = text.rfind("\n", 0, idx)
        insert_pos = line_start + 1 if line_start != -1 else idx
        updated = text[:insert_pos] + tag + "\n" + text[insert_pos:]
    elif "    </application>" in text:
        updated = text.replace("    </application>", tag + "\n    </application>", 1)
    elif "</application>" in text:
        updated = text.replace("</application>", tag + "\n</application>", 1)
    else:
        raise RuntimeError("</application> anchor not found in AndroidManifest.xml")

    manifest.write_text(updated, encoding="utf-8")
    if verbose:
        print("    [OK] Registered NotificationsActivity in AndroidManifest.xml")
    return True


def _patch_setting_activity(root: Path, verbose: bool = False) -> bool:
    setting_act = _find_smali(root, "com/transsion/usercenter/setting/SettingActivity.smali")
    if setting_act is None:
        return False

    text = setting_act.read_text(encoding="utf-8", errors="ignore")
    if "Lapp/patches/ui/SettingsLayoutHelper;->reorganize(" in text:
        return False

    updated = text

    # 1. Add notificationsItem & Support card fields
    if ".field private notificationsItem:Lvw/b;" not in updated:
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor
            + "\n\n.field private notificationsItem:Lvw/b;"
            + "\n\n.field private reportIssueItem:Lvw/b;"
            + "\n\n.field private communityItem:Lvw/b;"
            + "\n\n.field private supportGroupItem:Lvw/b;",
            1,
        )

    # 2. Call SettingsLayoutHelper.reorganize(this) at the end of initData()
    init_re = re.compile(
        r"(\.method private final initData\(\)V[\s\S]*?)(    return-void\r?\n\.end method)"
    )
    m_init = init_re.search(updated)
    if not m_init:
        raise RuntimeError("initData() not found in SettingActivity.smali")
    updated = (
        updated[: m_init.start()]
        + m_init.group(1)
        + "    invoke-static/range {p0 .. p0}, Lapp/patches/ui/SettingsLayoutHelper;->reorganize(Landroid/app/Activity;)V\n\n"
        + m_init.group(2)
        + updated[m_init.end() :]
    )

    # 3. Handle notificationsItem & Support card clicks in g1()
    click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
    if click_anchor not in updated:
        raise RuntimeError("Click anchor not found in SettingActivity.g1")
    notif_click = (
        "    :cond_0\n"
        "    check-cast p1, Lvw/b;\n\n"
        "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->notificationsItem:Lvw/b;\n\n"
        "    if-ne p1, v0, :cond_miku_notif_act_skip\n\n"
        "    invoke-static {p0}, Lapp/patches/ui/SettingsLayoutHelper;->openNotificationsActivity(Landroid/content/Context;)V\n\n"
        "    return-void\n\n"
        "    :cond_miku_notif_act_skip\n"
        "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->reportIssueItem:Lvw/b;\n\n"
        "    if-ne p1, v0, :cond_miku_rep_skip\n\n"
        "    invoke-static {p0}, Lapp/patches/ui/SettingsLayoutHelper;->openReportIssue(Landroid/content/Context;)V\n\n"
        "    return-void\n\n"
        "    :cond_miku_rep_skip\n"
        "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->communityItem:Lvw/b;\n\n"
        "    if-ne p1, v0, :cond_miku_com_skip\n\n"
        '    const-string v0, "https://t.me/mikupatches"\n\n'
        "    invoke-static {p0, v0}, Lapp/patches/ui/SettingsLayoutHelper;->openTelegramUrl(Landroid/content/Context;Ljava/lang/String;)V\n\n"
        "    return-void\n\n"
        "    :cond_miku_com_skip\n"
        "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->supportGroupItem:Lvw/b;\n\n"
        "    if-ne p1, v0, :cond_miku_sup_skip\n\n"
        '    const-string v0, "https://t.me/mikupublic"\n\n'
        "    invoke-static {p0, v0}, Lapp/patches/ui/SettingsLayoutHelper;->openTelegramUrl(Landroid/content/Context;Ljava/lang/String;)V\n\n"
        "    return-void\n\n"
        "    :cond_miku_sup_skip"
    )
    updated = updated.replace(click_anchor, notif_click, 1)

    # 4. In onResume(), ensure syncOnSettingResume invalidates cache BEFORE reorganize()
    old_resume_sync = (
        "    invoke-virtual {p0}, Lcom/transsion/usercenter/setting/SettingActivity;->onMikuUpdateStateChanged()V\n\n"
        "    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->syncOnSettingResume(Landroid/app/Activity;)V"
    )
    new_resume_sync = (
        "    invoke-static {p0}, Lapp/patches/ui/MikuUpdateHelper;->syncOnSettingResume(Landroid/app/Activity;)V\n\n"
        "    invoke-static {p0}, Lapp/patches/ui/SettingsLayoutHelper;->reorganize(Landroid/app/Activity;)V"
    )
    if old_resume_sync in updated:
        updated = updated.replace(old_resume_sync, new_resume_sync, 1)

    # 5. Simplify onMikuUpdateStateChanged() to delegate directly to SettingsLayoutHelper.reorganize(this)
    cb_re = re.compile(
        r"\.method public final onMikuUpdateStateChanged\(\)V[\s\S]*?\.end method"
    )
    new_cb = (
        ".method public final onMikuUpdateStateChanged()V\n"
        "    .locals 0\n\n"
        "    invoke-static {p0}, Lapp/patches/ui/SettingsLayoutHelper;->reorganize(Landroid/app/Activity;)V\n\n"
        "    return-void\n"
        ".end method"
    )
    updated, n = cb_re.subn(new_cb, updated, count=1)
    if n == 0:
        updated = updated.rstrip() + "\n\n" + new_cb + "\n"

    setting_act.write_text(updated, encoding="utf-8")
    if verbose:
        print("    [OK] SettingActivity grouped into 6 cards + Notifications row")
    return True


def apply_hook(decompiled_dir, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    changed = False
    changed |= _patch_manifest(root, verbose=verbose)
    changed |= _patch_setting_activity(root, verbose=verbose)
    return changed
