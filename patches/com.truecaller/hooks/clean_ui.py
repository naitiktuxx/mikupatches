"""Clean UI patch for Truecaller v26.31.5.

Removes upsell cards, locked promo rows, and unnecessary tabs/buttons WITHOUT
spoofing Premium/Gold subscription state:
- Home: hides top-right Family Protect icon AND forces SearchBarView end margin
  back to 16dp (no empty gap), removes "Explore Truecaller Premium" row, hides
  Scams & Premium bottom navigation tabs, and replaces Voicemail with native Contacts.
- Profile (UsersHome): hides "Get verified" button, "Upgrade to Premium" card,
  server-gated Premium menu rows (Who viewed/searched, Contact requests,
  Fraud insurance), and bloat rows (Android watch, Invite friends, Connect with us).
- Settings: hides Premium, Assistant, and Truecaller for Wear OS rows (+ dividers).
- Contact Details: hides inline Contact Request upgrade paywall cards (ra2/d).
- Promos & Interstitials: disables full-screen Premium offer/promo interstitials
  (including "50% OFF Premium Family", monthly & onboarding popups), Home tab
  Premium promo banner, post-block promos, and Call Assistant interstitials.
- Fresh-install Tutorial: skips TRUECALLER_ONBOARDING (demo call tutorial &
  community tips), SANDPAPER, and promotional startup dialogs so the app opens
  directly without walkthroughs.
"""

import os
import re
import sys

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import patch_file, replace_method


def _hide_family_protect_home_icon(content: str):
    sig = (
        "t(ZLk3/q;Lr3/n;Ljava/lang/String;Lc1/y1;Lc1/d0;"
        "Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;"
        "Lkotlin/jvm/functions/Function0;Lw2/n;II)V"
    )
    return replace_method(content, sig, ["    .locals 0", "", "    return-void"])


def _hide_explore_premium_call_log_card(content: str):
    return replace_method(
        content,
        "a()Ljava/util/List;",
        [
            "    .locals 1",
            "",
            "    sget-object v0, Lkotlin/collections/i0;->a:Lkotlin/collections/i0;",
            "",
            "    return-object v0",
        ],
    )


def _fix_search_bar_end_margin(content: str):
    # TruecallerInit.o1(I) sets SearchBarView end margin in dp to make room for
    # the Family Protect icon. Always clamp it to 16dp (0x10), matching start margin.
    pattern = re.compile(
        r"(\.method public final o1\(I\)V\s*\n\s*\.locals \d+\s*\n)",
    )
    updated, n = pattern.subn(r"\1\n    const/16 p1, 0x10\n", content, count=1)
    return updated if n else None


def _route_voicemail_tab_to_contacts(content: str):
    # Replace the Voicemail fragment (Ll63/z;) in TruecallerInit.Y0 (:pswitch_7)
    # with the native Contacts fragment (Lk81/f0;) using the exact args mi3/baz uses.
    pattern = re.compile(
        r"(iget-object v0, v1, Lcom/truecaller/ui/TruecallerInit;->I0:Lrd3/bar;.*?new-instance v0, Ll63/z;.*?invoke-direct \{v0\}, Ll63/z;-><init>\(\)V)",
        re.DOTALL,
    )
    replacement = """new-instance v0, Lk81/f0;

    invoke-direct {v0}, Lk81/f0;-><init>()V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v6, "ARG_IS_DEEP_LINK"

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v6, "ARG_ANALYTICS_CONTEXT"

    const-string v7, "bottomBar"

    invoke-virtual {v2, v6, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V"""
    updated, n = pattern.subn(replacement, content, count=1)
    if not n:
        return None
    # Jump straight to :goto_b (skip the voicemailNavigator null-check throw branch).
    updated = re.sub(
        r"(invoke-virtual \{v0, v2\}, Landroidx/fragment/app/Fragment;->setArguments\(Landroid/os/Bundle;\)V\s*\n\s*goto :goto_b)",
        r"\1",
        updated,
        count=1,
    )
    return updated


def _patch_truecaller_init(content: str):
    updated = _fix_search_bar_end_margin(content)
    if updated is None:
        return None
    updated2 = _route_voicemail_tab_to_contacts(updated)
    return updated2 if updated2 is not None else updated


def _relabel_voicemail_tab_to_contacts(content: str):
    # sz2/bar.smali :pswitch_0 configures BottomBarButtonType.VOICEMAIL:
    # c = label (tab_contacts = "Contacts"), d = outline icon, e = filled icon.
    pattern = re.compile(
        r"(sget-object p1, Lcom/truecaller/bottombar/BottomBarButtonType;->VOICEMAIL:Lcom/truecaller/bottombar/BottomBarButtonType;.*?"
        r"const p1, )0x7f1418a9(.*?"
        r"iput p1, p0, Lsz2/bar;->c:I.*?"
        r"const p1, )0x7f080baf(.*?"
        r"iput p1, p0, Lsz2/bar;->d:I\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*)"
        r"iput p1, p0, Lsz2/bar;->e:I",
        re.DOTALL,
    )
    replacement = (
        r"\g<1>0x7f1418aa\g<2>0x7f080aa1\g<3>"
        "const p1, 0x7f080aa0\n\n    iput p1, p0, Lsz2/bar;->e:I"
    )
    updated, n = pattern.subn(replacement, content, count=1)
    return updated if n else None


def _hide_bottom_bar_scams_and_premium_tabs(content: str):
    # Null out SCAM_FEED (n) and PREMIUM (d) tabs, handling .line directives between
    # instructions. ah/f.smali passes the array to filterNotNull(). Also always keep
    # the VOICEMAIL slot (f), which is repurposed as the native Contacts tab.
    updated, n_scam = re.subn(
        r"iget-object v2, v0, Lsz2/baz;->n:Lsz2/b;\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*iput p1, v2, Lsz2/b;->g:I",
        "move-object v2, v9",
        content,
        count=1,
    )
    updated, n_prem = re.subn(
        r"iget-object v4, v0, Lsz2/baz;->d:Lsz2/c;",
        "move-object v4, v9",
        updated,
        count=1,
    )
    updated, n_vm = re.subn(
        r"if-eqz v5, :cond_b\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*(iget-object v5, v0, Lsz2/baz;->f:Lsz2/bar;)",
        r"\1",
        updated,
        count=1,
    )
    if n_scam == 0 or n_prem == 0 or n_vm == 0:
        return None
    return updated


def _hide_profile_get_verified_button(content: str):
    pattern = re.compile(
        r"(iget-boolean v4, v1, Lc03/f;->h:Z\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*\s*)if-eqz v4, (:cond_\w+)",
    )
    updated, n = pattern.subn(r"\1goto \2", content, count=1)
    return updated if n else None


def _hide_profile_upgrade_premium_card(content: str):
    # Must emit Lr03/qux;->a (Hidden state), NOT null — f13/bar.b throws
    # NoWhenBranchMatchedException on null.
    pattern = re.compile(
        r"(iget-object v2, v10, Lo03/e1;->E:Ljh3/b2;\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*invoke-virtual \{v2\}, Ljava/lang/Object;->getClass\(\)Ljava/lang/Class;\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*)"
        r"(\s*invoke-virtual \{v2, v7, v15\}, Ljh3/b2;->p\(Ljava/lang/Object;Ljava/lang/Object;\)Z)",
    )
    updated, n = pattern.subn(
        r"\1    sget-object v15, Lr03/qux;->a:Lr03/qux;\n\n\2",
        content,
        count=1,
    )
    return updated if n else None


def _clean_profile_menu_items(content: str):
    # Replace premiumItems with empty list and keep only useful otherItems:
    # Group 1: SETTINGS (v5), BACKUP (v7), CHANGE_APP_THEME (v9), GOVERNMENT_SERVICES (v6)
    # Group 2: HELP (v11)
    # IMPORTANT: anchor strictly after Companion sput-object so earlier enum init
    # (which also contains `const/4 v12, 0x4`) is never touched.
    pattern = re.compile(
        r"(sput-object v12, Lcom/truecaller/usershome/presentaion/ui/components/menuitems/MenuItem;->Companion:Lx03/e;\s*\n)"
        r".*?"
        r"sput-object v0, Lcom/truecaller/usershome/presentaion/ui/components/menuitems/MenuItem;->otherItems:Ljava/util/List;",
        re.DOTALL,
    )
    replacement = r"""\1
    sget-object v0, Lkotlin/collections/i0;->a:Lkotlin/collections/i0;

    sput-object v0, Lcom/truecaller/usershome/presentaion/ui/components/menuitems/MenuItem;->premiumItems:Ljava/util/List;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/truecaller/usershome/presentaion/ui/components/menuitems/MenuItem;

    const/4 v12, 0x0

    aput-object v5, v0, v12

    const/4 v12, 0x1

    aput-object v7, v0, v12

    const/4 v12, 0x2

    aput-object v9, v0, v12

    const/4 v12, 0x3

    aput-object v6, v0, v12

    invoke-static {v0}, Lkotlin/collections/z;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/truecaller/usershome/presentaion/ui/components/menuitems/MenuItem;

    const/4 v12, 0x0

    aput-object v11, v1, v12

    invoke-static {v1}, Lkotlin/collections/z;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/util/List;

    const/4 v12, 0x0

    aput-object v0, v2, v12

    const/4 v12, 0x1

    aput-object v1, v2, v12

    invoke-static {v2}, Lkotlin/collections/z;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/truecaller/usershome/presentaion/ui/components/menuitems/MenuItem;->otherItems:Ljava/util/List;"""
    updated, n = pattern.subn(replacement, content, count=1)
    return updated if n else None


def _hide_settings_rows(content: str):
    # Force itemPremium (v6), itemWatch / Wear OS (v7), and itemAssistant (v8)
    # visibility flags (and their matching dividers) to false in ct2/h.smali.
    pattern = re.compile(
        r"iget-boolean v6, p1, Lct2/x;->a:Z\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*iget-boolean v7, p1, Lct2/x;->b:Z\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*iget-boolean v8, p1, Lct2/x;->c:Z",
    )
    updated, n = pattern.subn(
        "const/4 v6, 0x0\n\n    const/4 v7, 0x0\n\n    const/4 v8, 0x0",
        content,
        count=1,
    )
    if not n:
        return None
    # Divider under itemPremium re-reads p1.a directly; force it off too.
    updated = re.sub(
        r"iget-boolean v10, p1, Lct2/x;->a:Z",
        "const/4 v10, 0x0",
        updated,
        count=1,
    )
    return updated


RETURN_VOID = ["    .locals 0", "", "    return-void"]
RETURN_NULL = ["    .locals 1", "", "    const/4 v0, 0x0", "", "    return-object v0"]
RETURN_FALSE_BOXED = [
    "    .locals 1",
    "",
    "    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;",
    "",
    "    return-object v0",
]


def _hide_contact_details_paywall_frame(content: str):
    # ra2/d.smali renders the inline "Upgrade to ask for contact details" frame
    # (Monthly/Yearly buttons, free trial note, Compare plans) on private profiles.
    sigs = [
        "a(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lw2/n;I)V",
        "b(Lra2/baz;Lk3/q;Lra2/g;Lw2/n;I)V",
        "c(Lk3/q;Lw2/n;I)V",
        "d(Lk3/q;Lra2/g;Lw2/n;I)V",
        "e(Lk3/q;Lra2/baz;Ljh3/z1;Ljh3/m1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lw2/n;I)V",
    ]
    updated = content
    matched = 0
    for sig in sigs:
        nxt = replace_method(updated, sig, RETURN_VOID)
        if nxt is not None:
            updated = nxt
            matched += 1
    return updated if matched else None


def _disable_premium_interstitial_controller(content: str):
    # sc2/u.smali gates all promotional full-screen Premium interstitials (monthly
    # offer popup, onboarding promo, contact request upsell, campaign deeplinks,
    # "50% OFF Premium Family", etc.). Returning Boolean.FALSE lets callers run
    # their conditionsNotMeetInvocation fallback cleanly without launching modals.
    sigs = [
        "i(Lh/baz;ZZZLjava/lang/String;Ljava/lang/Boolean;Lgg3/qux;)Ljava/lang/Object;",
        "k(Lgg3/qux;)Ljava/lang/Object;",
    ]
    updated = content
    matched = 0
    for sig in sigs:
        nxt = replace_method(updated, sig, RETURN_FALSE_BOXED)
        if nxt is not None:
            updated = nxt
            matched += 1
    return updated if matched else None


def _disable_premium_interstitial_launcher(content: str):
    return replace_method(
        content,
        "e(Landroid/content/Context;Lh/baz;Ll92/q;Ljava/lang/String;ZLcom/truecaller/premium/interstitial/InterstitialAnimation;)V",
        RETURN_VOID,
    )


def _hide_home_tab_premium_promo(content: str):
    # All callers of fi2/b;->c() check `if-nez` before displaying the banner.
    return replace_method(content, "c()Lm42/r;", RETURN_NULL)


def _disable_startup_dialog(content: str):
    # Every Lsu2/qux; startup dialog checks b(Leg3/bar;) -> Boolean.
    return replace_method(content, "b(Leg3/bar;)Ljava/lang/Object;", RETURN_FALSE_BOXED)


def _finish_activity_after_super_oncreate(content: str):
    pattern = re.compile(
        r"(invoke-super \{p0, p1\}, L[^;]+;->onCreate\(Landroid/os/Bundle;\)V\s*\n)"
    )
    replacement = (
        r"\1\n"
        "    invoke-virtual {p0}, Landroid/app/Activity;->finish()V\n\n"
        "    return-void\n"
    )
    updated, n = pattern.subn(replacement, content, count=1)
    return updated if n else None


def _fix_empty_house_ad_crash(content: str):
    # _hide_explore_premium_call_log_card makes z90/i.a() return EmptyList.
    # On tab switch / attach, ad view y70/c -> y70/b.a() -> x70/a.v ->
    # x70/qux.invoke() calls CollectionsKt.first(z90/i.a()) and crashes with
    # NoSuchElementException: List is empty.
    if "# miku_no_house_ad_crash" in content:
        return None
    updated, n = re.subn(
        r"(iget-object v0, v0, Lx70/a;->v:Lkotlin/Lazy;)",
        r"return-void # miku_no_house_ad_crash\n\n    \1",
        content,
        count=1,
    )
    return updated if n else None


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """Applies clean UI removals across Calls Home, Profile, Settings, Details, Promos, and Onboarding."""
    targets = [
        (os.path.join("smali_classes6", "fo1", "x.smali"), _hide_family_protect_home_icon),
        (os.path.join("smali_classes7", "com", "truecaller", "ui", "TruecallerInit.smali"), _patch_truecaller_init),
        (os.path.join("smali_classes7", "sz2", "bar.smali"), _relabel_voicemail_tab_to_contacts),
        (os.path.join("smali_classes5", "z90", "i.smali"), _hide_explore_premium_call_log_card),
        (os.path.join("smali_classes2", "ah", "f.smali"), _hide_bottom_bar_scams_and_premium_tabs),
        (os.path.join("smali_classes7", "o03", "e1.smali"), _hide_profile_get_verified_button),
        (os.path.join("smali_classes7", "mr2", "o.smali"), _hide_profile_upgrade_premium_card),
        (
            os.path.join(
                "smali_classes7",
                "com",
                "truecaller",
                "usershome",
                "presentaion",
                "ui",
                "components",
                "menuitems",
                "MenuItem.smali",
            ),
            _clean_profile_menu_items,
        ),
        (os.path.join("smali_classes7", "ct2", "h.smali"), _hide_settings_rows),
        # Contact Details inline Contact Request upgrade paywall frame
        (os.path.join("smali_classes6", "ra2", "d.smali"), _hide_contact_details_paywall_frame),
        # Full-screen Premium offer / promo interstitials & Home tab promo banner
        (os.path.join("smali_classes6", "sc2", "u.smali"), _disable_premium_interstitial_controller),
        (os.path.join("smali_classes6", "l92", "t.smali"), _disable_premium_interstitial_launcher),
        (os.path.join("smali_classes7", "fi2", "b.smali"), _hide_home_tab_premium_promo),
        # Post-block promo & Call Assistant interstitial activities
        (
            os.path.join("smali_classes5", "com", "truecaller", "afterblockcallpromos", "AfterBlockCallPromoActivity.smali"),
            _finish_activity_after_super_oncreate,
        ),
        (
            os.path.join("smali_classes5", "com", "truecaller", "call_assistant", "campaigns", "ui", "CallAssistantInterstitialActivity.smali"),
            _finish_activity_after_super_oncreate,
        ),
        # Fresh-install tutorial (demo call + community tips), Sandpaper, & promo startup dialogs
        (os.path.join("smali_classes7", "xu2", "h.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "o.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "k.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "q.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "v.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "z.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "g.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "e0.smali"), _disable_startup_dialog),
        (os.path.join("smali_classes7", "xu2", "bar.smali"), _disable_startup_dialog),
        # Skip empty house-ad fallback in y70/b.a() (fixes NoSuchElementException on tab switch)
        (os.path.join("smali_classes5", "y70", "b.smali"), _fix_empty_house_ad_crash),
    ]
    patched = sum(1 for rel, fn in targets if patch_file(decompiled_dir, rel, fn, verbose=verbose))
    print(f"  -> Cleaned Truecaller UI ({patched}/{len(targets)} screens/components updated)")
