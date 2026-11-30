"""Unlock Caller ID & Call Tools (Who Viewed Me, Incognito, Announce Calls, Ghost Call, Call Recording)."""

import os
import sys

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import (
    build_feature_gate_guard,
    inject_after_locals,
    read_text,
    replace_method,
    write_text,
)

CALLER_TOOL_FEATURES = [
    "WHO_VIEWED_ME",
    "WHO_SEARCHED_FOR_ME",
    "INCOGNITO_MODE",
    "ANNOUNCE_CALL",
    "GHOST_CALL",
    "CALL_RECORDING",
    "CLOUD_TELEPHONY_CALL_RECORDING",
    "WHATSAPP_CALLER_ID",
]

RETURN_TRUE_BODY = [
    "    .locals 1",
    "",
    "    const/4 v0, 0x1",
    "",
    "    return v0",
]


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """Enables client-side PremiumFeature gates and feature toggles for Caller ID & Call Tools."""
    patched = 0

    # 1. Unlock caller-tool PremiumFeature entries in ga2/j.smali
    ga2_path = os.path.join(decompiled_dir, "smali_classes6", "ga2", "j.smali")
    if os.path.exists(ga2_path):
        content = read_text(ga2_path)
        guard = build_feature_gate_guard(CALLER_TOOL_FEATURES, "miku_tools")
        for sig in (
            "c(Lcom/truecaller/premium/data/feature/PremiumFeature;Z)Z",
            "d(Lcom/truecaller/premium/data/feature/PremiumFeature;)Z",
        ):
            updated = inject_after_locals(content, sig, "# miku_tools", guard)
            if updated is not None:
                content = updated
                patched += 1
        write_text(ga2_path, content)

    # 2. Bypass feature toggle gates on individual tool managers
    toggle_targets = [
        (os.path.join("smali_classes7", "d83", "o0.smali"), ["f()Z", "g()Z", "i()Z"]),
        (os.path.join("smali_classes5", "oe0", "a.smali"), ["b()Z"]),
        (os.path.join("smali_classes6", "oq1", "e.smali"), ["b()Z"]),
        (os.path.join("smali_classes6", "qp1", "g.smali"), ["b()Z", "c()Z", "d()Z"]),
    ]

    for rel, methods in toggle_targets:
        abs_path = os.path.join(decompiled_dir, rel)
        if not os.path.exists(abs_path):
            if verbose:
                print(f"    [!] Target not found: {rel}")
            continue
        content = read_text(abs_path)
        for sig in methods:
            updated = replace_method(content, sig, RETURN_TRUE_BODY)
            if updated is not None:
                content = updated
                patched += 1
            elif verbose:
                print(f"    [!] Method not matched in {rel}: {sig}")
        write_text(abs_path, content)

    print(f"  -> Unlocked Caller ID & Call Tools ({patched} feature gates & toggles enabled)")
