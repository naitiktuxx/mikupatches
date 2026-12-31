"""Native Phone-matched glass UI patch for Truecaller v26.31.5.

Applies runtime UI redesign via com.miku.tc.ModernUiHelper (no_res safe) plus
surgical Smali tweaks verified against Truecaller v26.31.5:
1. TruecallerInit.smali — installs ModernUiHelper, keeps floatingToolbarGroup
   hidden, forces transparent status bar, no-ops legacy FAB layout K0(), keeps
   AppBarLayout$ScrollingViewBehavior null across tab switches.
2. cg1/c.smali — injects "Favorites" and "Profile" into the 3-dots overflow menu.
3. gy0/h0.smali — sets Calls LazyColumn top/bottom contentPadding for the native
   collapsing header & floating dock.
4. bar.smali — no-ops legacy FAB positioning runnable (:pswitch_14).
5. qt0/baz.smali — switches Compose custom Poppins font family (regular & semibold)
   to FontFamily.Default (system font) everywhere, including "Important" & "Recents".
6. g80/l.smali — swaps dark-theme letter avatar backgrounds to the bright native
   OnePlus palette with pure white letters (Calls & Messages).
7. u51/d.smali — sizes Compose Medium avatars to 40dp (~101px on 909px ref).
8. xe0/u0.smali — forces AvatarType.DEFAULT to remove the "t" badge from call rows.
9. xf0/f.smali — suppresses the "true" name badge tag on call rows.
10. wz2/i.smali — suppresses availability time pills (10m/1h/36m) on call rows.
11. yr/baz.smali — swaps the call icon on call rows to native (i) info icon (0x7f080a58).
12. by0/baz.smali — swaps call row tap -> CALL, (i) icon tap -> OPEN DETAILS.
13. f41/a.smali — bright native OnePlus colors + pure white letters for Contacts/XML avatars.
14. f41/c.smali — strips "t" badge from native AvatarXView / OptimizedAvatarXView (showBadge=false).
15. tf1/t.smali — strips "true" tag (G(Z)) and tags real call status icon color (markCallIconColor).
16. tf1/f.smali — uses native outlined (i) info icon (0x7f080a58) for Action.PROFILE on call rows.
17. tf1/i.smali — forces TapOnCallHistoryToCall (row tap=CALL, (i) tap=DETAILS) & binds native Call Card overlay.
18. AvailabilityXView.smali — permanently hides availability pills (1d/2d/3h/50m/phone badge) everywhere.
19. OptimizedAvatarXView.smali — clears blue dot paint behind suppressed "t" badge.
20. AvatarXView.smali — clears blue dot paint behind suppressed "t" badge.
21. q/y1.smali — replaces every AppCompat PopupMenu dropdown across the app with the frosted glass menu.
"""

import os
import re
import sys

HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
if HOOK_DIR not in sys.path:
    sys.path.insert(0, HOOK_DIR)

from _smali_utils import patch_file


def _patch_truecaller_init(content: str):
    marker = "Lcom/miku/tc/ModernUiHelper;->setup("
    if marker in content:
        return None

    updated, n_setup = re.subn(
        r"(invoke-virtual \{v0, v13\}, Landroidx/appcompat/app/AppCompatActivity;->setContentView\(Landroid/view/View;\)V)",
        r"\1\n\n    invoke-static {v0}, Lcom/miku/tc/ModernUiHelper;->setup(Landroid/app/Activity;)V",
        content,
        count=1,
    )
    if not n_setup:
        return None

    updated, n_hide = re.subn(
        r"(const-string v2, \"floatingToolbarGroup\"\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*invoke-static \{v0, v2\}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue\(Ljava/lang/Object;Ljava/lang/String;\)V\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*const/4 v2, 0x0\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*if-eqz p1, :cond_1\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*)move v3, v2",
        r"\1const/16 v3, 0x8",
        updated,
        count=1,
    )
    if not n_hide:
        return None

    updated, n_sb = re.subn(
        r"(invoke-virtual \{v1, v2\}, Landroid/view/Window;->setStatusBarColor\(I\)V)",
        r"const/4 v2, 0x0\n\n    \1",
        updated,
        count=1,
    )
    if not n_sb:
        return None

    updated, n_k0 = re.subn(
        r"(\.method public final K0\(\)V\s*\n\s*\.locals \d+\s*\n)",
        r"\1\n    return-void\n",
        updated,
        count=1,
    )
    if not n_k0:
        return None

    updated, n_beh = re.subn(
        r"(iget-object v3, v0, Lf6/b;->a:Lf6/baz;\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*if-nez v3, :cond_2\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*)new-instance v3, Lcom/google/android/material/appbar/AppBarLayout\$ScrollingViewBehavior;\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*invoke-direct \{v3\}, Lcom/google/android/material/appbar/AppBarLayout\$ScrollingViewBehavior;-><init>\(\)V\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*invoke-virtual \{v0, v3\}, Lf6/b;->b\(Lf6/baz;\)V",
        r"\1invoke-virtual {v0, v2}, Lf6/b;->b(Lf6/baz;)V",
        updated,
        count=1,
    )
    if not n_beh:
        return None

    return updated


def _patch_overflow_menu(content: str):
    marker = "Lcom/miku/tc/ModernUiHelper;->addFavoritesMenuItem("
    if marker in content:
        return None

    pattern = re.compile(
        r"(\s*iget-object v1, v10, Lq/y1;->d:Lp/p;\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*const/4 v13, 0x1\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*iput-boolean v13, v1, Lp/p;->h:Z)"
    )
    injection = (
        "\n    iget-object v4, v10, Lq/y1;->a:Landroid/content/Context;\n\n"
        "    invoke-static {v4, v2}, Lcom/miku/tc/ModernUiHelper;->addFavoritesMenuItem(Landroid/content/Context;Landroid/view/Menu;)V\n"
    )
    updated, n = pattern.subn(injection + r"\1", content, count=1)
    return updated if n else None


def _patch_calls_lazy_column_padding(content: str):
    marker = "Lcom/miku/tc/ModernUiHelper;->getCallsTopPaddingDp()"
    if marker in content:
        return None

    pattern = re.compile(
        r"(const/16 v12, )0x1ec(\s*\n\s*\n\s*const/4 v2, 0x0\s*\n\s*\n\s*const/4 v3, 0x0\s*\n\s*\n\s*const/4 v5, 0x0\s*\n\s*\n\s*const/4 v6, 0x0\s*\n\s*\n\s*const/4 v7, 0x0\s*\n\s*\n\s*const/4 v8, 0x0\s*\n\s*\n)"
        r"([\s\S]{0,240}?invoke-static/range \{v0 \.\. v12\}, Lcom/moloco/sdk/internal/publisher/c0;->d\()"
    )
    replacement = (
        r"\g<1>0x1e8"
        "\n\n    const/4 v3, 0x0\n\n"
        "    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getCallsTopPaddingDp()F\n\n"
        "    move-result v5\n\n"
        "    const/4 v6, 0x0\n\n"
        "    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getCallsBottomPaddingDp()F\n\n"
        "    move-result v7\n\n"
        "    new-instance v2, Ln1/v1;\n\n"
        "    invoke-direct {v2, v3, v5, v6, v7}, Ln1/v1;-><init>(FFFF)V\n\n"
        "    const/4 v3, 0x0\n\n"
        "    const/4 v5, 0x0\n\n"
        "    const/4 v6, 0x0\n\n"
        "    const/4 v7, 0x0\n\n"
        "    const/4 v8, 0x0\n\n"
        r"\g<3>"
    )
    updated, n = pattern.subn(replacement, content, count=1)
    if not n:
        return None

    # Also track LazyListState (v1 = Lp1/r;) so Calls header collapses smoothly on scroll.
    updated, n_track = re.subn(
        r"(invoke-static/range \{v0 \.\. v12\}, Lcom/moloco/sdk/internal/publisher/c0;->d\()",
        r"invoke-static {v1}, Lcom/miku/tc/ModernUiHelper;->trackCallsListState(Ljava/lang/Object;)V\n\n    \1",
        updated,
        count=1,
    )
    return updated if n_track else None


def _noop_fab_positioning_runnable(content: str):
    marker = ":pswitch_14\n    return-void"
    if marker in content:
        return None
    pattern = re.compile(
        r"(:pswitch_14\s*\n\s*)(iget-object v0, p0, Lcom/moloco/sdk/internal/unity_bridge/internal/bar;->b:Ljava/lang/Object;)"
    )
    updated, n = pattern.subn(r"\1return-void\n\n    \2", content, count=1)
    return updated if n else None


def _use_system_font_compose(content: str):
    # qt0/baz.smali :pswitch_16 (0x7f090001 poppins_regular) and :pswitch_17
    # (0x7f090002 poppins_semibold) are both cast to Lz4/f; (verified in vf0/g.smali).
    # Returning Lz4/f;->a (FontFamily.Default) switches ALL Compose text (including
    # Messages "Important" & "Recents" headings) to the system font.
    if "sget-object v1, Lz4/f;->a:Lz4/c;" in content:
        return None
    updated, n16 = re.subn(
        r"(:pswitch_16\s*\n\s*)const v1, 0x7f090001",
        r"\1sget-object v1, Lz4/f;->a:Lz4/c;\n\n    return-object v1\n\n    const v1, 0x7f090001",
        content,
        count=1,
    )
    updated, n17 = re.subn(
        r"(:pswitch_17\s*\n\s*)const v1, 0x7f090002",
        r"\1sget-object v1, Lz4/f;->a:Lz4/c;\n\n    return-object v1\n\n    const v1, 0x7f090002",
        updated,
        count=1,
    )
    if not n16 or not n17:
        return None
    return updated


def _apply_bright_native_avatar_palette(content: str):
    # Dark theme avatar letter color (Lh51/d;) -> pure white across all 8 slots.
    # Dark theme avatar circle bg (Lh51/c;) -> bright native OnePlus colors.
    if "0xff03a9f4L" in content:
        return None

    old_fill_colors = [
        "0xffa1c5fbL",
        "0xffa3d1b8L",
        "0xfffdaca5L",
        "0xffa8b2f0L",
        "0xffc6b3ebL",
        "0xffffe89bL",
        "0xff9ed7deL",
        "0xff8bdaccL",
    ]
    updated = content
    replaced_fill = 0
    for c in old_fill_colors:
        updated, n = re.subn(re.escape(c), "0xffffffffL", updated, count=1)
        replaced_fill += n

    bg_map = [
        ("0xff072756L", "0xff03a9f4L"),  # Sky Blue
        ("0xff08311bL", "0xff00bcd4L"),  # Cyan / Teal
        ("0xff58110bL", "0xffe07a5fL"),  # Terracotta / Coral
        ("0xff19274cL", "0xff9c6adeL"),  # Lavender / Purple
        ("0xff271748L", "0xff5c8df6L"),  # Indigo Blue
        ("0xff593602L", "0xff66bb6aL"),  # Soft Green
        ("0xff05363cL", "0xffff9800L"),  # Bright Amber
        ("0xff163732L", "0xff7986cbL"),  # Periwinkle
    ]
    replaced_bg = 0
    for old, new in bg_map:
        updated, n = re.subn(re.escape(old), new, updated, count=1)
        replaced_bg += n

    if replaced_fill != 8 or replaced_bg != 8:
        return None
    return updated


def _resize_compose_avatar_to_101px(content: str):
    # u51/d.smali: Medium avatar size 60dp (0x3c) -> 40dp (0x28, ~101px on 909px ref).
    updated, n = re.subn(
        r"(new-instance v0, Lu51/d;\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*const/16 v1, )0x3c",
        r"\g<1>0x28",
        content,
        count=1,
    )
    return updated if n else None


def _remove_call_log_t_badge(content: str):
    # xe0/u0.smali: always pass AvatarType.DEFAULT (strips the small "t" badge).
    marker = "if-eqz v4, :cond_e"
    if marker not in content:
        return None
    updated, n = re.subn(
        r"if-eqz v4, :cond_e(\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*sget-object v10, Lcom/truecaller/compose/ui/components/avatar/config/AvatarType;->DEFAULT:Lcom/truecaller/compose/ui/components/avatar/config/AvatarType;)",
        r"nop\1",
        content,
        count=1,
    )
    return updated if n else None


def _remove_call_log_true_tag(content: str):
    # xf0/f.smali: b(NameBadge;...) emits zero Compose nodes cleanly before c0().
    pattern = re.compile(
        r"(\.method public static final b\(Lcom/truecaller/calllog/presentation/ui/screen/model/CallLogHistoryItem\$HistoryEntry\$NameBadge;Lk3/q;Lw2/n;I\)V\s*\n\s*\.locals \d+\s*\n)"
    )
    updated, n = pattern.subn(r"\1\n    return-void\n", content, count=1)
    return updated if n else None


def _remove_call_log_availability_pill(content: str):
    # wz2/i.smali: a(ILjava/lang/String;...) emits zero Compose nodes cleanly before c0().
    pattern = re.compile(
        r"(\.method public static final a\(ILjava/lang/String;Lk3/q;Lkotlin/jvm/functions/Function1;Lw2/n;\)V\s*\n\s*\.locals \d+\s*\n)"
    )
    updated, n = pattern.subn(r"\1\n    return-void\n", content, count=1)
    return updated if n else None


def _replace_call_icon_with_info_icon(content: str):
    # yr/baz.smali d(Liy0/c;...): swap phone call icons (0x7f080a3c, 0x7f080a3b)
    # with native outlined (i) info icon (0x7f080a58 = ic_tcx_action_info_24dp).
    updated, n1 = re.subn(r"const v4, 0x7f080a3c", "const v4, 0x7f080a58", content, count=1)
    updated, n2 = re.subn(r"const v4, 0x7f080a3b", "const v4, 0x7f080a58", updated, count=1)
    if not n1 or not n2:
        return None
    return updated


def _swap_call_row_and_info_clicks(content: str):
    # In by0/baz.smali (:pswitch_0):
    # - Row tap currently creates Lby0/bar;(this.e, row, 1) [open details].
    #   Change it to Lby0/a;(this.b, row, 1) [CALL]!
    # - Right button tap currently creates Lby0/a;(this.b, row, 1) [CALL].
    #   Change it to Lby0/bar;(this.e, row, 1) [open details]!
    marker = "# miku_swapped_call_clicks"
    if marker in content:
        return None

    updated, n_row = re.subn(
        r"iget-object v11, v0, Lby0/baz;->e:Lkotlin/jvm/functions/Function1;(\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*invoke-virtual \{v5, v11\}, Lw2/n;->g\(Ljava/lang/Object;\)Z[\s\S]{0,900}?)"
        r"new-instance v9, Lby0/bar;(\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*const/4 v15, 0x1\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*)"
        r"invoke-direct \{v9, v11, v2, v15\}, Lby0/bar;-><init>\(Lkotlin/jvm/functions/Function1;Liy0/g;I\)V",
        r"iget-object v11, v0, Lby0/baz;->b:Lkotlin/jvm/functions/Function2;\1"
        r"new-instance v9, Lby0/a;\2"
        r"invoke-direct {v9, v11, v2, v15}, Lby0/a;-><init>(Lkotlin/jvm/functions/Function2;Liy0/g;I)V\n    " + marker,
        content,
        count=1,
    )
    updated, n_btn = re.subn(
        r"iget-object v2, v6, Lby0/baz;->b:Lkotlin/jvm/functions/Function2;(\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*invoke-virtual \{v7, v2\}, Lw2/n;->g\(Ljava/lang/Object;\)Z[\s\S]{0,900}?)"
        r"new-instance v5, Lby0/a;(\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*const/4 v4, 0x1\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*)"
        r"invoke-direct \{v5, v2, v3, v4\}, Lby0/a;-><init>\(Lkotlin/jvm/functions/Function2;Liy0/g;I\)V",
        r"iget-object v2, v6, Lby0/baz;->e:Lkotlin/jvm/functions/Function1;\1"
        r"new-instance v5, Lby0/bar;\2"
        r"invoke-direct {v5, v2, v3, v4}, Lby0/bar;-><init>(Lkotlin/jvm/functions/Function1;Liy0/g;I)V",
        updated,
        count=1,
    )
    if not n_row or not n_btn:
        return None
    return updated


def _apply_native_xml_avatar_palette(content: str):
    # f41/a.smali: Contacts & legacy XML AvatarXView color arrays:
    # - :pswitch_10 -> 7 letter text colors (pure white)
    # - :pswitch_14 -> 7 circle background colors (bright native OnePlus palette)
    marker = "Lcom/miku/tc/ModernUiHelper;->getNativeAvatarBgColors()"
    if marker in content:
        return None

    updated, n_txt = re.subn(
        r"(:pswitch_10\s*\n)",
        r"\1    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getNativeAvatarTextColors()[Ljava/lang/Integer;\n\n    move-result-object v1\n\n    return-object v1\n\n",
        content,
        count=1,
    )
    updated, n_bg = re.subn(
        r"(:pswitch_14\s*\n)",
        r"\1    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getNativeAvatarBgColors()[Ljava/lang/Integer;\n\n    move-result-object v1\n\n    return-object v1\n\n",
        updated,
        count=1,
    )
    # Also replace ic_tcx_badge_user_24dp (0x7f080a7e = blue "t" badge) with transparent drawable
    updated, n_t = re.subn(
        r"(:pswitch_1\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*iget-object v1, v15, Lf41/c;->b:Lx13/e0;\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*const v2, 0x7f080a7e)",
        r":pswitch_1\n    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getTransparentDrawable()Landroid/graphics/drawable/Drawable;\n\n    move-result-object v1\n\n    return-object v1\n\n    iget-object v1, v15, Lf41/c;->b:Lx13/e0;\n    const v2, 0x7f080a7e",
        updated,
        count=1,
    )
    if not n_txt or not n_bg or not n_t:
        return None
    return updated


def _remove_native_avatar_t_badge(content: str):
    # f41/c.smali:
    # - AvatarXConfig.s:Z is showBadge (verified badge overlay)
    # - AvatarXConfig.r:Z is the blue "t" Truecaller user badge (ic_tcx_badge_user_24dp)
    marker = "# miku_no_t_badge"
    if marker in content:
        return None
    updated, n1 = re.subn(
        r"iget-boolean v7, v1, Lcom/truecaller/common/ui/avatar/AvatarXConfig;->s:Z",
        r"const/4 v7, 0x0\n    " + marker,
        content,
        count=1,
    )
    updated, n2 = re.subn(
        r"iget-boolean v3, v1, Lcom/truecaller/common/ui/avatar/AvatarXConfig;->r:Z",
        r"const/4 v3, 0x0",
        updated,
        count=1,
    )
    updated, n3 = re.subn(
        r"iget-boolean v6, v2, Lcom/truecaller/common/ui/avatar/AvatarXConfig;->r:Z",
        r"const/4 v6, 0x0",
        updated,
        count=1,
    )
    if not n1 or not n2 or not n3:
        return None
    return updated


def _hook_global_glass_popup_menu(content: str):
    # smali/q/y1.smali (AppCompat PopupMenu): intercept b()V (show()) so every 3-dots
    # menu across Calls, Contacts, Messages, etc. uses the frosted glass dropdown menu.
    marker = "Lcom/miku/tc/ModernUiHelper;->tryShowGlassPopupMenu("
    if marker in content:
        return None
    updated, n = re.subn(
        r"(\.method public final b\(\)V\s*\n\s*\.locals \d+\s*\n)",
        r"\1\n    invoke-static {p0}, Lcom/miku/tc/ModernUiHelper;->tryShowGlassPopupMenu(Ljava/lang/Object;)Z\n\n    move-result v0\n\n    if-eqz v0, :miku_fallback_popup\n\n    return-void\n\n    :miku_fallback_popup\n",
        content,
        count=1,
    )
    return updated if n else None


def _clear_avatar_badge_dot_paint(content: str):
    # OptimizedAvatarXView.smali & AvatarXView.smali: getBadgeBackgroundPaint() draws the blue
    # circle behind the "t" badge, and getBadgeRingPaint() draws the cutout ring around it.
    # Clear both so avatars stay clean, uninterrupted circles.
    marker = "Lcom/miku/tc/ModernUiHelper;->clearBadgePaint("
    if marker in content:
        return None
    updated, n1 = re.subn(
        r"(\.method private final getBadgeBackgroundPaint\(\)Landroid/graphics/Paint;[\s\S]{0,400}?check-cast v0, Landroid/graphics/Paint;\s*\n)",
        r"\1\n    invoke-static {v0}, Lcom/miku/tc/ModernUiHelper;->clearBadgePaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;\n",
        content,
        count=1,
    )
    updated, n2 = re.subn(
        r"(\.method private final getBadgeRingPaint\(\)Landroid/graphics/Paint;[\s\S]{0,400}?check-cast v0, Landroid/graphics/Paint;\s*\n)",
        r"\1\n    invoke-static {v0}, Lcom/miku/tc/ModernUiHelper;->clearBadgePaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;\n",
        updated,
        count=1,
    )
    if not n1 or not n2:
        return None
    return updated


def _hide_availability_x_view(content: str):
    # AvailabilityXView.smali: permanently hide all availability pills (1d/2d/3h/50m/call badge)
    # across Calls, Favorites, and Contacts — even when bound asynchronously.
    marker = "# miku_hide_avail"
    if marker in content:
        return None
    updated, n = re.subn(
        r"(\.method public final setPresenter\(Ljh2/qux;\)V\s*\n\s*\.locals \d+\s*\n)",
        r"\1\n    const/16 p1, 0x8\n\n    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V\n\n    return-void\n    " + marker + "\n",
        content,
        count=1,
    )
    return updated if n else None


def _patch_native_call_row_view(content: str):
    # tf1/t.smali:
    # 1. G(Z) draws the "true" tag next to the contact name -> force false.
    # 2. F(ImageView, r41/baz) tints call_status_icon -> record color for missed-call detection.
    marker = "# miku_native_call_view"
    if marker in content:
        return None
    updated, n_g = re.subn(
        r"(\.method public final G\(Z\)V\s*\n\s*\.locals \d+\s*\n)",
        r"\1\n    const/4 p1, 0x0\n    " + marker + "\n",
        content,
        count=1,
    )
    updated, n_c = re.subn(
        r"(invoke-virtual \{p0, p1\}, Landroid/widget/ImageView;->setColorFilter\(I\)V)",
        r"\1\n\n    invoke-static {p0, p1}, Lcom/miku/tc/ModernUiHelper;->markCallIconColor(Landroid/widget/ImageView;I)V",
        updated,
        count=1,
    )
    if not n_g or not n_c:
        return None
    return updated


def _patch_native_call_action_info_icon(content: str):
    # tf1/f.smali: when ActionType.PROFILE is rendered on a call row, swap chevron
    # drawable (0x7f08054d) to hairline InfoCircleDrawable (skipping setImageResource + d0.F tint).
    marker = "Lcom/miku/tc/ModernUiHelper;->styleCallInfoIcon("
    if marker in content:
        return None
    updated, n_swap = re.subn(
        r"(invoke-virtual \{v1\}, Lcom/truecaller/common/ui/listitem/BaseListItem\$Action;->getDrawableResId\(\)I\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*move-result v0)",
        r"\1\n\n    const v1, 0x7f08054d\n    if-ne v0, v1, :miku_not_profile\n    const v0, 0x7f080a58\n    :miku_not_profile",
        content,
        count=1,
    )
    updated, n_draw = re.subn(
        r"(invoke-virtual \{p1, v0\}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource\(I\)V)",
        r"const v1, 0x7f080a58\n    if-ne v0, v1, :miku_normal_action\n    invoke-static {p1}, Lcom/miku/tc/ModernUiHelper;->styleCallInfoIcon(Landroid/widget/ImageView;)V\n    goto :miku_after_tint\n    :miku_normal_action\n    \1",
        updated,
        count=1,
    )
    updated, n_lbl = re.subn(
        r"(invoke-static \{p1, p2\}, Lm40/d0;->F\(Landroid/widget/ImageView;I\)V\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*:[a-zA-Z0-9_]+)",
        r"\1\n    :miku_after_tint",
        updated,
        count=1,
    )
    if not n_swap or not n_draw or not n_lbl:
        return None
    return updated


def _patch_native_call_row_binder(content: str):
    # tf1/i.smali:
    # 1. Right after title/subtitle/icons/badges are bound (:goto_4), call ModernUiHelper.bindNativeCallRow(v11, v7).
    # 2. Force CallHistoryTapPreference.TapOnCallHistoryToCall at both bind & click so:
    #    - tapping the row CALLS
    #    - tapping the right (i) button opens DETAILS (ActionType.PROFILE)
    marker = "Lcom/miku/tc/ModernUiHelper;->bindNativeCallRow("
    if marker in content:
        return None
    updated, n_bind = re.subn(
        r"(:goto_4\s*\n(?:\s*\.line \d+\s*\n|\s*\n)*\s*iget-boolean v3, v0, Lt00/qux;->a:Z)",
        r":goto_4\n    invoke-static {v11, v7}, Lcom/miku/tc/ModernUiHelper;->bindNativeCallRow(Landroid/view/View;Ljava/lang/Object;)V\n\n    iget-boolean v3, v0, Lt00/qux;->a:Z",
        content,
        count=1,
    )
    updated, n_pref1 = re.subn(
        r"(invoke-interface/range \{v19 \.\. v19\}, Lkf1/k0;->t1\(\)Lcom/truecaller/calling_common/settings/CallingSettings\$CallHistoryTapPreference;\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*)move-result-object v6(\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*sget-object v7, Lcom/truecaller/calling_common/settings/CallingSettings\$CallHistoryTapPreference;->TapOnCallHistoryToCall:)",
        r"\1sget-object v6, Lcom/truecaller/calling_common/settings/CallingSettings$CallHistoryTapPreference;->TapOnCallHistoryToCall:Lcom/truecaller/calling_common/settings/CallingSettings$CallHistoryTapPreference;\2",
        updated,
        count=1,
    )
    updated, n_pref2 = re.subn(
        r"(invoke-interface \{v5\}, Lkf1/k0;->t1\(\)Lcom/truecaller/calling_common/settings/CallingSettings\$CallHistoryTapPreference;\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*)move-result-object p1(\s*\n"
        r"(?:\s*\.line \d+\s*\n|\s*\n)*"
        r"\s*sget-object v2, Lcom/truecaller/calling_common/settings/CallingSettings\$CallHistoryTapPreference;->TapOnCallHistoryToCall:)",
        r"\1sget-object p1, Lcom/truecaller/calling_common/settings/CallingSettings$CallHistoryTapPreference;->TapOnCallHistoryToCall:Lcom/truecaller/calling_common/settings/CallingSettings$CallHistoryTapPreference;\2",
        updated,
        count=1,
    )
    if not n_bind or not n_pref1 or not n_pref2:
        return None
    return updated


def _hook_calls_list_model(content: str):
    # kf1/b0.smali M0(List): store full list & pre-build missed list so All/Missed
    # filters the adapter's REAL backing list instead of hiding rows with height=0/GONE.
    marker = "Lcom/miku/tc/ModernUiHelper;->onCallsListUpdated("
    if marker in content:
        return None
    updated, n = re.subn(
        r"(\.method public final M0\(Ljava/util/List;\)V[\s\S]*?)(iput-object p1, p0, Lkf1/b0;->c:Ljava/util/List;)",
        r"\1invoke-static {p0, p1}, Lcom/miku/tc/ModernUiHelper;->onCallsListUpdated(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;\n\n    move-result-object p1\n\n    \2",
        content,
        count=1,
    )
    return updated if n else None


def apply_hook(decompiled_dir, app_profile, verbose=False):
    """Applies complete Native Phone-matched glass UI across Calls, Contacts & Messages."""
    targets = [
        (os.path.join("smali_classes7", "com", "truecaller", "ui", "TruecallerInit.smali"), _patch_truecaller_init),
        (os.path.join("smali_classes6", "cg1", "c.smali"), _patch_overflow_menu),
        (os.path.join("smali_classes5", "gy0", "h0.smali"), _patch_calls_lazy_column_padding),
        (
            os.path.join("smali_classes4", "com", "moloco", "sdk", "internal", "unity_bridge", "internal", "bar.smali"),
            _noop_fab_positioning_runnable,
        ),
        (os.path.join("smali_classes5", "qt0", "baz.smali"), _use_system_font_compose),
        (os.path.join("smali_classes5", "g80", "l.smali"), _apply_bright_native_avatar_palette),
        (os.path.join("smali_classes5", "u51", "d.smali"), _resize_compose_avatar_to_101px),
        (os.path.join("smali_classes5", "xe0", "u0.smali"), _remove_call_log_t_badge),
        (os.path.join("smali_classes5", "xf0", "f.smali"), _remove_call_log_true_tag),
        (os.path.join("smali_classes7", "wz2", "i.smali"), _remove_call_log_availability_pill),
        (os.path.join("smali_classes3", "yr", "baz.smali"), _replace_call_icon_with_info_icon),
        (os.path.join("smali_classes5", "by0", "baz.smali"), _swap_call_row_and_info_clicks),
        (os.path.join("smali_classes5", "f41", "a.smali"), _apply_native_xml_avatar_palette),
        (os.path.join("smali_classes5", "f41", "c.smali"), _remove_native_avatar_t_badge),
        (os.path.join("smali_classes6", "tf1", "t.smali"), _patch_native_call_row_view),
        (os.path.join("smali_classes6", "tf1", "f.smali"), _patch_native_call_action_info_icon),
        (os.path.join("smali_classes6", "tf1", "i.smali"), _patch_native_call_row_binder),
        (os.path.join("smali_classes6", "kf1", "b0.smali"), _hook_calls_list_model),
        (os.path.join("smali_classes7", "com", "truecaller", "presence", "ui", "AvailabilityXView.smali"), _hide_availability_x_view),
        (os.path.join("smali_classes5", "com", "truecaller", "common", "ui", "avatar", "OptimizedAvatarXView.smali"), _clear_avatar_badge_dot_paint),
        (os.path.join("smali_classes5", "com", "truecaller", "common", "ui", "avatar", "AvatarXView.smali"), _clear_avatar_badge_dot_paint),
        (os.path.join("smali", "q", "y1.smali"), _hook_global_glass_popup_menu),
    ]
    applied = 0
    for rel_path, fn in targets:
        if patch_file(decompiled_dir, rel_path, fn, verbose=verbose):
            applied += 1
            if verbose:
                print(f"    [modern_ui] Patched {rel_path}")
        elif verbose:
            print(f"    [modern_ui] FAILED/unchanged {rel_path}")
    print(f"  -> Applied Native Phone UI restyle ({applied}/{len(targets)} targets updated)")
    return applied == len(targets)
