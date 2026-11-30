"""Block forced updates, Google Play in-app update prompts, and strip dead ad SDK asset bundles."""

import os
import shutil
import sys

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import (
    patch_activity_auto_finish,
    read_text,
    replace_method,
    write_text,
)


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """Blocks forced/in-app update prompts and removes dead Audience Network / iAds assets."""
    patched = 0

    # 1. Neutralize ForcedUpdateManager (mq1/bar.smali)
    forced_rel = os.path.join("smali_classes6", "mq1", "bar.smali")
    forced_path = os.path.join(decompiled_dir, forced_rel)
    if os.path.exists(forced_path):
        content = read_text(forced_path)
        none_body = [
            "    .locals 1",
            "",
            "    sget-object v0, Lcom/truecaller/forcedupdate/UpdateType;->NONE:Lcom/truecaller/forcedupdate/UpdateType;",
            "",
            "    return-object v0",
        ]
        for sig in ("a()Lcom/truecaller/forcedupdate/UpdateType;", "b(Z)Lcom/truecaller/forcedupdate/UpdateType;"):
            updated = replace_method(content, sig, none_body)
            if updated is not None:
                content = updated
                patched += 1
        write_text(forced_path, content)

    # 2. Neutralize ForcedUpdateActivity & SimpleForceUpdateActivity
    forced_act_rel = os.path.join("smali_classes6", "com", "truecaller", "forcedupdate", "ui", "ForcedUpdateActivity.smali")
    forced_act_path = os.path.join(decompiled_dir, forced_act_rel)
    if os.path.exists(forced_act_path):
        content = read_text(forced_act_path)
        updated = replace_method(content, "A0(Landroid/content/Context;)Z", ["    .locals 1", "", "    const/4 v0, 0x0", "", "    return v0"])
        if updated is not None:
            write_text(forced_act_path, updated)
            patched += 1
        if patch_activity_auto_finish(forced_act_path, verbose=verbose):
            patched += 1

    simple_act_rel = os.path.join("smali_classes6", "com", "truecaller", "forcedupdate", "ui", "SimpleForceUpdateActivity.smali")
    if patch_activity_auto_finish(os.path.join(decompiled_dir, simple_act_rel), verbose=verbose):
        patched += 1

    # 3. Neutralize Play In-App Update manager (hs1/g.smali)
    iau_rel = os.path.join("smali_classes6", "hs1", "g.smali")
    iau_path = os.path.join(decompiled_dir, iau_rel)
    if os.path.exists(iau_path):
        content = read_text(iau_path)
        iau_methods = [
            ("b(Lcom/truecaller/inappupdate/UpdateTrigger;Lgg3/qux;)Ljava/lang/Object;", ["    .locals 1", "", "    const/4 v0, 0x0", "", "    return-object v0"]),
            ("i(Landroidx/fragment/app/FragmentActivity;Lcom/truecaller/inappupdate/UpdateTrigger;Lgg3/qux;)Ljava/lang/Object;", ["    .locals 1", "", "    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;", "", "    return-object v0"]),
            ("f()V", ["    .locals 0", "", "    return-void"]),
        ]
        for sig, body in iau_methods:
            updated = replace_method(content, sig, body)
            if updated is not None:
                content = updated
                patched += 1
        write_text(iau_path, content)

    # 4. Strip dead ad SDK asset bundles (~6.5 MB saved)
    stripped = 0
    for rel_asset in (
        os.path.join("assets", "audience_network"),
        os.path.join("assets", "iads"),
        os.path.join("assets", "ad-viewer"),
        os.path.join("assets", "ads"),
    ):
        abs_asset = os.path.join(decompiled_dir, rel_asset)
        if os.path.exists(abs_asset):
            if os.path.isdir(abs_asset):
                shutil.rmtree(abs_asset)
            else:
                os.remove(abs_asset)
            stripped += 1

    print(f"  -> Blocked updates ({patched} update checks neutralized) & stripped {stripped} dead ad asset bundles")
