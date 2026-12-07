#!/usr/bin/env python3
"""
Independent hook: modern_ranking_blur_header

Adds Home-screen-style ProgressiveBlurHeaderView across the Ranking screen
(RankAllFragment + RankListFragment), extending seamlessly under the status/
notification bar behind the transparent TitleLayout without covering "Ranking",
adds full-bleed scroll clearances to both the Compose category sidebar and the
Ranking RecyclerView, and attaches press-hold bounce to the back button.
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
    path: Path,
    transform: Callable[[str], Optional[str]],
    *,
    verbose: bool = False,
    tag: str = "",
) -> bool:
    if not path.is_file():
        return False
    original = path.read_text(encoding="utf-8", errors="ignore")
    updated = transform(original)
    if updated is None or updated == original:
        return False
    path.write_text(updated, encoding="utf-8")
    if verbose and tag:
        print(f"    [OK] {tag} ({path.name})")
    return True


def _transform_progressive_blur_view(text: str) -> Optional[str]:
    if '"miku_blur_target"' in text:
        return None
    method_re = re.compile(
        r"(\.method private findViewPager\(\)Landroid/view/View;\r?\n    \.locals )\d+"
        r"([\s\S]*?    :cond_2\r?\n)(    instance-of v4, v4, Landroidx/viewpager2/widget/ViewPager2;)"
    )
    match = method_re.search(text)
    if not match:
        raise RuntimeError("Could not locate findViewPager() :cond_2 anchor in ProgressiveBlurHeaderView.smali")
    tag_check = (
        '    const-string v5, "miku_blur_target"\n\n'
        "    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;\n\n"
        "    move-result-object v4\n\n"
        "    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v4\n\n"
        "    if-eqz v4, :cond_miku_not_tag\n\n"
        "    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;\n\n"
        "    move-result-object v0\n\n"
        "    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->cachedPager:Landroid/view/View;\n\n"
        "    return-object v0\n\n"
        "    :cond_miku_not_tag\n"
        "    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;\n\n"
        "    move-result-object v4\n\n"
    )
    return (
        text[: match.start()]
        + match.group(1)
        + "6"
        + match.group(2)
        + tag_check
        + match.group(3)
        + text[match.end() :]
    )


def _transform_rank_all_fragment(text: str) -> Optional[str]:
    updated = text

    # 1. Make RankAll TitleLayout transparent, hide bottom line, extend ProgressiveBlurHeaderView,
    #    keep "Ranking" title strictly above blur, and attach back button touch bounce.
    header_marker = "Lapp/patches/ui/RankingBlurHelper;->setupHeaderAndBounce("
    if header_marker not in updated:
        init_re = re.compile(
            r"(\.method public initView\(Landroid/view/View;Landroid/os/Bundle;\)V\r?\n    \.locals )\d+"
            r"([\s\S]*?invoke-static \{p1, p2\}, Lkotlin/jvm/internal/Intrinsics;->h\(Ljava/lang/Object;Ljava/lang/String;\)V)"
            r"([\s\S]*?invoke-virtual \{p1, v0, p2, v0, v0\}, Landroid/view/View;->setPadding\(IIII\)V)"
        )
        match = init_re.search(updated)
        if not match:
            raise RuntimeError("Could not locate initView TitleLayout setup in RankAllFragment.smali")
        updated = (
            updated[: match.start()]
            + match.group(1)
            + "4"
            + match.group(2)
            + "\n\n    move-object v2, p1"
            + match.group(3)
            + "\n\n    invoke-virtual {p1, v0}, Lcom/tn/lib/view/TitleLayout;->setTitleBackgroundColor(I)Lcom/tn/lib/view/TitleLayout;"
            + "\n\n    invoke-virtual {p1, v0}, Lcom/tn/lib/view/TitleLayout;->setViewLineVisible(Z)Lcom/tn/lib/view/TitleLayout;"
            + "\n\n    invoke-static {v2, p1, p2}, Lapp/patches/ui/RankingBlurHelper;->setupHeaderAndBounce(Landroid/view/View;Landroid/view/View;I)V"
            + updated[match.end() :]
        )

    # 2. Add top + bottom Compose LazyColumn contentPadding so left category items clear the
    #    "Ranking" header at rest and scroll smoothly underneath the blur header.
    pad_marker = "Lapp/patches/ui/RankingBlurHelper;->getSidebarTopPaddingDp("
    if pad_marker not in updated:
        compose_re = re.compile(
            r"    const/4 v4, 0x0\r?\n\r?\n"
            r"    const/16 v16, 0xfe[\s\S]*?"
            r"    invoke-static/range \{v5 \.\. v16\}, Landroidx/compose/foundation/lazy/LazyDslKt;->a\("
        )
        replacement = (
            "    move-object v5, v6\n\n"
            "    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;\n\n"
            "    move-result-object v7\n\n"
            "    invoke-static {v7}, Lapp/patches/ui/RankingBlurHelper;->getSidebarTopPaddingDp(Landroid/content/Context;)F\n\n"
            "    move-result v9\n\n"
            "    new-instance v7, Landroidx/compose/foundation/layout/u;\n\n"
            "    const/4 v8, 0x0\n\n"
            "    const/4 v10, 0x0\n\n"
            "    const/high16 v11, 0x41800000    # 16.0f\n\n"
            "    const/4 v12, 0x0\n\n"
            "    invoke-direct/range {v7 .. v12}, Landroidx/compose/foundation/layout/u;-><init>(FFFFLkotlin/jvm/internal/DefaultConstructorMarker;)V\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/16 v16, 0xfa\n\n"
            "    const/4 v6, 0x0\n\n"
            "    const/4 v8, 0x0\n\n"
            "    const/4 v9, 0x0\n\n"
            "    const/4 v10, 0x0\n\n"
            "    const/4 v11, 0x0\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v14, v15\n\n"
            "    move-object/from16 v17, v15\n\n"
            "    move v15, v4\n\n"
            "    invoke-static/range {v5 .. v16}, Landroidx/compose/foundation/lazy/LazyDslKt;->a("
        )
        updated, n = compose_re.subn(replacement, updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate LazyDslKt.a call in RankAllFragment.i0()")

    return updated if updated != text else None


def _transform_rank_list_fragment(text: str) -> Optional[str]:
    marker = "Lapp/patches/ui/RankingBlurHelper;->applyListTopPadding("
    if marker in text:
        return None
    anchor_re = re.compile(
        r"(invoke-virtual \{p1, p2\}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator\(Landroidx/recyclerview/widget/RecyclerView\$j;\)V)"
    )
    updated, n = anchor_re.subn(
        r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/RankingBlurHelper;->applyListTopPadding(Landroid/view/View;)V",
        text,
        count=1,
    )
    if n == 0:
        raise RuntimeError("Could not locate RecyclerView setup anchor in RankListFragment.initView()")
    return updated


def _transform_collapsing_blur_fragment(
    text: str,
    *,
    class_desc: str,
    vb_desc: str,
    offset_method: str,
    bg_color_res: str,
    vb_reg: str,
    back_reg: str,
    tmp1_reg: str,
    tmp2_reg: str,
) -> Optional[str]:
    updated = text

    setup_marker = "Lapp/patches/ui/RankingBlurHelper;->setupPlayListHeader("
    if setup_marker not in updated:
        init_re = re.compile(
            r"(\.method public initViewData\([^)]*\)V[\s\S]*?"
            rf"iget-object {re.escape(back_reg)}, {re.escape(vb_reg)}, {re.escape(vb_desc)}->c:Landroidx/appcompat/widget/AppCompatImageView;[\s\S]*?"
            rf"invoke-virtual \{{{re.escape(back_reg)}, {re.escape(tmp1_reg)}\}}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V)"
        )
        updated, n = init_re.subn(
            rf"\g<1>\n\n"
            rf"    invoke-virtual {{{vb_reg}}}, {vb_desc}->b()Landroidx/coordinatorlayout/widget/CoordinatorLayout;\n\n"
            rf"    move-result-object {tmp1_reg}\n\n"
            rf"    iget-object {tmp2_reg}, {vb_reg}, {vb_desc}->f:Landroidx/appcompat/widget/Toolbar;\n\n"
            rf"    invoke-static {{{tmp1_reg}, {tmp2_reg}, {back_reg}}}, Lapp/patches/ui/RankingBlurHelper;->setupPlayListHeader(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError(f"Could not locate {class_desc} initViewData Toolbar setup")

    blur_marker = "Lapp/patches/ui/RankingBlurHelper;->updateScrollBlurAlpha("
    if blur_marker not in updated:
        offset_re = re.compile(
            rf"(\.method private static final {re.escape(offset_method)}\({re.escape(class_desc)}{re.escape(vb_desc)}Lcom/google/android/material/appbar/AppBarLayout;I\)V[\s\S]*?"
            r"invoke-virtual \{p2\}, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange\(\)I\r?\n\r?\n    move-result p2\r?\n\r?\n)"
            r"(    const-string v0, \"tvTitleExpand\"\r?\n\r?\n    const-string v1, \"tvTitle\"\r?\n\r?\n)"
            r"    if-lt p3, p2, :cond_1\r?\n\r?\n"
            rf"    iget-object p2, p1, {re.escape(vb_desc)}->f:Landroidx/appcompat/widget/Toolbar;\r?\n\r?\n"
            r"    invoke-virtual \{p0\}, Landroidx/fragment/app/Fragment;->requireContext\(\)Landroid/content/Context;\r?\n\r?\n"
            r"    move-result-object p3\r?\n\r?\n"
            rf"    sget v2, {re.escape(bg_color_res)}\r?\n\r?\n"
            r"    invoke-static \{p3, v2\}, Landroidx/core/content/b;->getColor\(Landroid/content/Context;I\)I\r?\n\r?\n"
            r"    move-result p3\r?\n\r?\n"
            r"    invoke-virtual \{p2, p3\}, Landroid/view/View;->setBackgroundColor\(I\)V"
        )
        replacement = (
            r"\g<1>"
            rf"    invoke-virtual {{p1}}, {vb_desc}->b()Landroidx/coordinatorlayout/widget/CoordinatorLayout;\n\n"
            r"    move-result-object v0\n\n"
            r"    invoke-static {v0, p3, p2}, Lapp/patches/ui/RankingBlurHelper;->updateScrollBlurAlpha(Landroid/view/View;II)V\n\n"
            r"\g<2>"
            r"    mul-int/lit8 v2, p2, 0x3\n\n"
            r"    div-int/lit8 v2, v2, 0x4\n\n"
            r"    if-lt p3, v2, :cond_1\n\n"
            rf"    iget-object p2, p1, {vb_desc}->f:Landroidx/appcompat/widget/Toolbar;\n\n"
            r"    const/4 p3, 0x0\n\n"
            r"    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V"
        )
        updated, n = offset_re.subn(replacement, updated, count=1)
        if n == 0:
            raise RuntimeError(f"Could not locate {class_desc}.{offset_method} AppBar offset setup")

    return updated if updated != text else None


def _transform_operate_activity(text: str) -> Optional[str]:
    marker = "Lapp/patches/ui/RankingBlurHelper;->setupOperateHeader("
    if marker in text:
        return None
    g0_re = re.compile(
        r"(\.method private final g0\(\)V[\s\S]*?"
        r"invoke-virtual \{v0, v2\}, Lcom/tn/lib/view/TitleLayout;->setViewLineVisible\(Z\)Lcom/tn/lib/view/TitleLayout;)"
    )
    updated, n = g0_re.subn(
        r"\g<1>\n\n"
        r"    invoke-virtual {p0}, Lcom/transsion/baseui/activity/BaseCommonActivity;->getMViewBinding()Lg4/a;\n\n"
        r"    move-result-object v1\n\n"
        r"    check-cast v1, Lgl/d;\n\n"
        r"    invoke-virtual {v1}, Lgl/d;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
        r"    move-result-object v1\n\n"
        r"    invoke-static {v1, v0}, Lapp/patches/ui/RankingBlurHelper;->setupOperateHeader(Landroid/view/View;Landroid/view/View;)V",
        text,
        count=1,
    )
    if n == 0:
        raise RuntimeError("Could not locate OperateActivity.g0() header hook")
    return updated


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    targets = [
        ("app/patches/ui/ProgressiveBlurHeaderView.smali", _transform_progressive_blur_view, "Enable miku_blur_target capture"),
        ("com/transsion/home/fragment/rank/RankAllFragment.smali", _transform_rank_all_fragment, "Wire Ranking header blur, sidebar padding & back bounce"),
        ("com/transsion/home/fragment/rank/RankListFragment.smali", _transform_rank_list_fragment, "Apply clipToPadding=false top clearance on Ranking list"),
        (
            "com/transsion/home/category/fragment/PlayListFragment.smali",
            lambda t: _transform_collapsing_blur_fragment(
                t,
                class_desc="Lcom/transsion/home/category/fragment/PlayListFragment;",
                vb_desc="Lgl/t;",
                offset_method="S0",
                bg_color_res="Lcom/tn/lib/widget/R$color;->bg_01:I",
                vb_reg="v0",
                back_reg="v1",
                tmp1_reg="v2",
                tmp2_reg="v3",
            ),
            "Wire PlayList progressive blur header & back bounce",
        ),
        (
            "com/transsion/home/category/fragment/CategoryFragment.smali",
            lambda t: _transform_collapsing_blur_fragment(
                t,
                class_desc="Lcom/transsion/home/category/fragment/CategoryFragment;",
                vb_desc="Lgl/l;",
                offset_method="K0",
                bg_color_res="Lcom/tn/lib/widget/R$color;->bg_01:I",
                vb_reg="p2",
                back_reg="v0",
                tmp1_reg="v1",
                tmp2_reg="v2",
            ),
            "Wire Category progressive blur header & back bounce",
        ),
        (
            "com/transsion/shorttv/_channel/ShortTvCategoryFragment.smali",
            lambda t: _transform_collapsing_blur_fragment(
                t,
                class_desc="Lcom/transsion/shorttv/_channel/ShortTvCategoryFragment;",
                vb_desc="Lms/v;",
                offset_method="E0",
                bg_color_res="Lcom/transsion/shorttv/R$color;->short_tv_bg:I",
                vb_reg="p2",
                back_reg="v0",
                tmp1_reg="v1",
                tmp2_reg="v2",
            ),
            "Wire ShortTV Category progressive blur header & back bounce",
        ),
        (
            "com/transsion/shorttv/_channel/ui/fragment/ShortTvPlayListFragment.smali",
            lambda t: _transform_collapsing_blur_fragment(
                t,
                class_desc="Lcom/transsion/shorttv/_channel/ui/fragment/ShortTvPlayListFragment;",
                vb_desc="Lms/b0;",
                offset_method="O0",
                bg_color_res="Lcom/transsion/shorttv/R$color;->short_tv_bg:I",
                vb_reg="v0",
                back_reg="v1",
                tmp1_reg="v2",
                tmp2_reg="v3",
            ),
            "Wire ShortTV PlayList progressive blur header & back bounce",
        ),
        ("com/transsion/home/activity/OperateActivity.smali", _transform_operate_activity, "Wire Operate page progressive blur header"),
    ]

    for rel_path, fn, tag in targets:
        target = _find_smali(root, rel_path)
        if target is not None and _patch_file(target, fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(f"  -> Modern Ranking Blur Header & Back Bounce applied ({patched} files updated)")
    return patched > 0
