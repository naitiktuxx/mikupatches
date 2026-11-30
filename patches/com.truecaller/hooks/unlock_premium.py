"""Unlock Truecaller Gold & Premium client-side entitlements and badges."""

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

GOLD_PREMIUM_FEATURES = [
    "CALLER_ID",
    "SPAM_BLOCKING",
    "EXTENDED_SPAM_BLOCKING",
    "GOLD_CALLER_ID",
    "PREMIUM_BADGE",
    "PREMIUM_SUPPORT",
    "CONTACT_REQUEST",
    "FAMILY_SHARING",
    "VERIFIED_BADGE",
    "IDENTIFY_AI",
]


def _patch_premium_state_settings(decompiled_dir: str, verbose: bool = False) -> int:
    rel = os.path.join("smali_classes6", "y92", "s1.smali")
    path = os.path.join(decompiled_dir, rel)
    if not os.path.exists(path):
        print(f"  [!] Target not found: {rel}")
        return 0

    content = read_text(path)
    count = 0

    replacements = [
        (
            "G()Z",
            [
                "    .locals 1",
                "",
                "    const/4 v0, 0x1",
                "",
                "    return v0",
            ],
        ),
        (
            "v()Z",
            [
                "    .locals 1",
                "",
                "    const/4 v0, 0x1",
                "",
                "    return v0",
            ],
        ),
        (
            "x()J",
            [
                "    .locals 2",
                "",
                "    const-wide v0, 0x3bb2b546c00L",
                "",
                "    return-wide v0",
            ],
        ),
        (
            "B()Lcom/truecaller/premium/data/tier/PremiumTierType;",
            [
                "    .locals 1",
                "",
                "    sget-object v0, Lcom/truecaller/premium/data/tier/PremiumTierType;->GOLD:Lcom/truecaller/premium/data/tier/PremiumTierType;",
                "",
                "    return-object v0",
            ],
        ),
        (
            "z()Lcom/truecaller/premium/data/ProductKind;",
            [
                "    .locals 1",
                "",
                "    sget-object v0, Lcom/truecaller/premium/data/ProductKind;->SUBSCRIPTION_GOLD:Lcom/truecaller/premium/data/ProductKind;",
                "",
                "    return-object v0",
            ],
        ),
        (
            "A()Lcom/truecaller/premium/data/PremiumScope;",
            [
                "    .locals 1",
                "",
                "    sget-object v0, Lcom/truecaller/premium/data/PremiumScope;->PAID_PREMIUM:Lcom/truecaller/premium/data/PremiumScope;",
                "",
                "    return-object v0",
            ],
        ),
    ]

    for sig, body in replacements:
        updated = replace_method(content, sig, body)
        if updated is not None:
            content = updated
            count += 1
        elif verbose:
            print(f"    [!] Method not matched in {rel}: {sig}")

    write_text(path, content)
    return count


def _patch_premium_feature_manager(decompiled_dir: str, verbose: bool = False) -> int:
    rel = os.path.join("smali_classes6", "ga2", "j.smali")
    path = os.path.join(decompiled_dir, rel)
    if not os.path.exists(path):
        print(f"  [!] Target not found: {rel}")
        return 0

    content = read_text(path)
    count = 0

    for sig in ("f()Z", "h()Z", "e(Lcom/truecaller/premium/data/feature/PremiumFeature;)Z"):
        updated = replace_method(
            content,
            sig,
            [
                "    .locals 1",
                "",
                "    const/4 v0, 0x1",
                "",
                "    return v0",
            ],
        )
        if updated is not None:
            content = updated
            count += 1
        elif verbose:
            print(f"    [!] Method not matched in {rel}: {sig}")

    guard = build_feature_gate_guard(GOLD_PREMIUM_FEATURES, "miku_prem")
    for sig in (
        "c(Lcom/truecaller/premium/data/feature/PremiumFeature;Z)Z",
        "d(Lcom/truecaller/premium/data/feature/PremiumFeature;)Z",
    ):
        updated = inject_after_locals(content, sig, "# miku_prem", guard)
        if updated is not None:
            content = updated
            count += 1
        elif verbose:
            print(f"    [!] Guard not injected in {rel}: {sig}")

    write_text(path, content)
    return count


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """Unlocks Truecaller Gold tier, Premium badge/support, and core Premium entitlements."""
    patched_state = _patch_premium_state_settings(decompiled_dir, verbose=verbose)
    patched_features = _patch_premium_feature_manager(decompiled_dir, verbose=verbose)
    print(f"  -> Unlocked Truecaller Gold & Premium entitlements ({patched_state} state getters, {patched_features} feature gates)")
