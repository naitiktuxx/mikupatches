"""Clean UI & Anti-Upsell: remove paywalls, promo banners, and after-call/block promos."""

import os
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
    """Auto-finishes paywall/promo activities and hides call-log, ACS, and banner upsells."""
    patched = 0

    # 1. Auto-finish Paywall & After-Block-Call Promo activities
    for rel in (
        os.path.join("smali_classes6", "com", "truecaller", "premium", "FullScreenPaywallActivity.smali"),
        os.path.join("smali_classes5", "com", "truecaller", "afterblockcallpromos", "AfterBlockCallPromoActivity.smali"),
    ):
        if patch_activity_auto_finish(os.path.join(decompiled_dir, rel), verbose=verbose):
            patched += 1

    # 2. Neutralize paywall launch methods in PremiumScreenNavigator (keep Premium tab & settings intact)
    nav_rel = os.path.join("smali_classes6", "l92", "t.smali")
    nav_path = os.path.join(decompiled_dir, nav_rel)
    if os.path.exists(nav_path):
        content = read_text(nav_path)
        void_ret = ["    .locals 0", "", "    return-void"]
        for sig in (
            "c(Landroid/content/Context;Ll92/q;)V",
            "e(Landroid/content/Context;Lh/baz;Ll92/q;Ljava/lang/String;ZLcom/truecaller/premium/interstitial/InterstitialAnimation;)V",
        ):
            updated = replace_method(content, sig, void_ret)
            if updated is not None:
                content = updated
                patched += 1
        write_text(nav_path, content)

    # 3. Disable After-Call-Screen promos (AcsPromoManager)
    acs_rel = os.path.join("smali_classes5", "m00", "c.smali")
    acs_path = os.path.join(decompiled_dir, acs_rel)
    if os.path.exists(acs_path):
        content = read_text(acs_path)
        updated = replace_method(
            content,
            "c(Lgg3/qux;)Ljava/lang/Object;",
            [
                "    .locals 1",
                "",
                "    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;",
                "",
                "    return-object v0",
            ],
        )
        if updated is not None:
            write_text(acs_path, updated)
            patched += 1

    # 4. Hide Call Log Header promo/ad visibility state
    hdr_rel = os.path.join("smali_classes5", "gy0", "v.smali")
    hdr_path = os.path.join(decompiled_dir, hdr_rel)
    if os.path.exists(hdr_path):
        content = read_text(hdr_path)
        updated = replace_method(
            content,
            "invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;",
            [
                "    .locals 1",
                "",
                "    sget-object p1, Lcom/truecaller/calllog/presentation/ui/screen/model/HeaderAdVisibilityState;->HIDDEN:Lcom/truecaller/calllog/presentation/ui/screen/model/HeaderAdVisibilityState;",
                "",
                "    return-object p1",
            ],
        )
        if updated is not None:
            write_text(hdr_path, updated)
            patched += 1

    # 5. Force PromoBannerState flow emitter to HIDDEN instead of VISIBLE
    banner_rel = os.path.join("smali_classes6", "u02", "i.smali")
    banner_path = os.path.join(decompiled_dir, banner_rel)
    if os.path.exists(banner_path):
        content = read_text(banner_path)
        old_ref = "Lcom/truecaller/promobanners/api/PromoBannerState;->VISIBLE:Lcom/truecaller/promobanners/api/PromoBannerState;"
        new_ref = "Lcom/truecaller/promobanners/api/PromoBannerState;->HIDDEN:Lcom/truecaller/promobanners/api/PromoBannerState;"
        if old_ref in content:
            write_text(banner_path, content.replace(old_ref, new_ref))
            patched += 1

    print(f"  -> Cleaned UI & Anti-Upsell ({patched} paywall/promo controllers neutralized)")
