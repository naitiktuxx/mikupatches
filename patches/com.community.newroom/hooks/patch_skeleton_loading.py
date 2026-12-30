#!/usr/bin/env python3
"""
Independent hook: modern_skeleton_loading

Upgrades skeleton loading, image placeholders, decode fade-ins, cached-first
instant display, incremental Home updates, single-tint theme colors, slide-fade
transitions, and OLED theme sync on Home (Movie, Anime, TV, Kids tabs) and the
video detail page.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


def _read(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="ignore")


def _write(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")


def _patch_file(
    root: Path,
    rel_path: str,
    transform: Callable[[str], Optional[str]],
    *,
    verbose: bool = False,
    tag: str = "",
) -> bool:
    path = root / rel_path
    if not path.is_file():
        return False
    original = _read(path)
    updated = transform(original)
    if updated is None or updated == original:
        return False
    _write(path, updated)
    if verbose and tag:
        print(f"    [OK] {tag} ({rel_path})")
    return True


def _find_smali_rel(root: Path, class_rel: str) -> Optional[str]:
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            candidate = entry / class_rel
            if candidate.is_file():
                return f"{entry.name}/{class_rel}"
    return None


def _sub_regex(text: str, pattern: str, repl: str, *, label: str) -> str:
    updated, n = re.subn(pattern, repl, text, count=1)
    if n == 0:
        raise RuntimeError(f"Pattern not matched: {label}")
    return updated


def _patch_sub_tab_fragment(root: Path, verbose: bool) -> int:
    rel = _find_smali_rel(root, "com/transsion/home/fragment/tab/SubTabFragment.smali")
    if not rel:
        return 0

    def transform(s: str) -> Optional[str]:
        if "HomeSkeletonHelper;->onSubTabViewCreated(" in s:
            return None

        # 1. initView: build real-UI skeleton immediately on view creation (no blank gap)
        s = _sub_regex(
            s,
            r"(\.method public initView\(Landroid/view/View;Landroid/os/Bundle;\)V\s+\.locals )1(\s+[\s\S]*?)(return-void)",
            r"\g<1>3\g<2>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            r"    move-result-object v0\n\n"
            r"    check-cast v0, Lgl/y;\n\n"
            r"    if-eqz v0, :cond_miku_init_skel_end\n\n"
            r"    iget-object v0, v0, Lgl/y;->c:Lgl/m0;\n\n"
            r"    if-eqz v0, :cond_miku_init_skel_end\n\n"
            r"    iget-object v0, v0, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            r"    invoke-virtual {p0}, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;->e0()I\n\n"
            r"    move-result v1\n\n"
            r"    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->onSubTabViewCreated(Landroidx/fragment/app/Fragment;Landroid/view/View;I)V\n\n"
            r"    :cond_miku_init_skel_end\n    \g<3>",
            label="SubTabFragment initView skeleton setup",
        )

        # 2. initData: hydrate MMKV cache immediately if present (zero skeleton flash)
        s = _sub_regex(
            s,
            r"(\.method public initData\(Landroid/view/View;Landroid/os/Bundle;\)V\s+\.locals )2(\s+const-string p2, \"view\"\s+invoke-static \{p1, p2\}, Lkotlin/jvm/internal/Intrinsics;->h\(Ljava/lang/Object;Ljava/lang/String;\)V\s+)",
            r"\g<1>4\g<2>iget-object p1, p0, Lcom/transsion/home/fragment/tab/SubTabFragment;->h:Lcom/transsion/home/adapter/suboperate/SubTabAdapter;\n\n"
            r"    if-nez p1, :cond_miku_cache_done\n\n"
            r"    invoke-virtual {p0}, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;->e0()I\n\n"
            r"    move-result p1\n\n"
            r"    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->loadCachedSubTabData(I)Lcom/transsion/home/bean/SubOperateData;\n\n"
            r"    move-result-object p2\n\n"
            r"    if-eqz p2, :cond_miku_cache_done\n\n"
            r"    iget-boolean v0, p0, Lcom/transsion/home/fragment/tab/SubTabFragment;->r:Z\n\n"
            r"    if-nez v0, :cond_miku_cache_inited\n\n"
            r"    const/4 v0, 0x1\n\n"
            r"    iput-boolean v0, p0, Lcom/transsion/home/fragment/tab/SubTabFragment;->r:Z\n\n"
            r"    invoke-direct {p0}, Lcom/transsion/home/fragment/tab/SubTabFragment;->j1()V\n\n"
            r"    invoke-direct {p0}, Lcom/transsion/home/fragment/tab/SubTabFragment;->v1()V\n\n"
            r"    :cond_miku_cache_inited\n    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->markSubTabRevealed(I)V\n\n"
            r"    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->markNeedsBgRefresh(I)V\n\n"
            r"    invoke-static {p0, p2}, Lcom/transsion/home/fragment/tab/SubTabFragment;->e1(Lcom/transsion/home/fragment/tab/SubTabFragment;Lcom/transsion/home/bean/SubOperateData;)Lkotlin/Unit;\n\n"
            r"    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            r"    move-result-object p1\n\n"
            r"    check-cast p1, Lgl/y;\n\n"
            r"    if-eqz p1, :cond_miku_cache_done\n\n"
            r"    iget-object p2, p1, Lgl/y;->c:Lgl/m0;\n\n"
            r"    if-eqz p2, :cond_miku_cache_hide_rv\n\n"
            r"    iget-object p2, p2, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            r"    goto :goto_miku_cache_hide\n\n"
            r"    :cond_miku_cache_hide_rv\n    const/4 p2, 0x0\n\n"
            r"    :goto_miku_cache_hide\n    iget-object p1, p1, Lgl/y;->e:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            r"    invoke-static {p2, p1}, Lapp/patches/ui/HomeSkeletonHelper;->hideSubTabSkeletonImmediate(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)V\n\n"
            r"    :cond_miku_cache_done\n    ",
            label="SubTabFragment initData cached hydration",
        )

        # 3. lazyLoadData: if cached items already shown, silently refresh in background once
        s = _sub_regex(
            s,
            r"(invoke-virtual \{v1, v0\}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager\(Landroidx/recyclerview/widget/RecyclerView\$m;\)V\s+const/4 v2, 0x6\s+invoke-virtual \{v0, v2\}, Landroidx/recyclerview/widget/LinearLayoutManager;->setInitialPrefetchItemCount\(I\)V)",
            r"invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V\n\n    const/4 v2, 0x1\n\n    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V\n\n    const/4 v2, 0x6\n\n    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V\n\n    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->setInitialPrefetchItemCount(I)V",
            label="SubTabFragment RecyclerView fixed size + cache size",
        )

        s = _sub_regex(
            s,
            r"(if-gtz v0, :cond_2\s+invoke-direct \{p0\}, Lcom/transsion/home/fragment/tab/SubTabFragment;->t1\(\)V\s+:cond_2\s+)(return-void)",
            r"if-gtz v0, :cond_miku_check_bg\n\n"
            r"    invoke-direct {p0}, Lcom/transsion/home/fragment/tab/SubTabFragment;->t1()V\n\n"
            r"    goto :cond_2\n\n"
            r"    :cond_miku_check_bg\n"
            r"    invoke-virtual {p0}, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;->e0()I\n\n"
            r"    move-result v0\n\n"
            r"    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->consumeBgRefresh(I)Z\n\n"
            r"    move-result v1\n\n"
            r"    if-eqz v1, :cond_2\n\n"
            r"    sget-object v1, Lak/o;->a:Lak/o;\n\n"
            r"    invoke-virtual {v1}, Lak/o;->e()Ljava/lang/String;\n\n"
            r"    move-result-object v1\n\n"
            r"    iget-object v2, p0, Lcom/transsion/home/fragment/tab/SubTabFragment;->g:Lcom/transsion/home/viewmodel/SubTabViewModel;\n\n"
            r"    if-eqz v2, :cond_2\n\n"
            r"    const/4 v3, 0x0\n\n"
            r"    invoke-virtual {v2, v0, v3, v1}, Lcom/transsion/home/viewmodel/SubTabViewModel;->n(IZLjava/lang/String;)V\n\n"
            r"    :cond_2\n    \g<2>",
            label="SubTabFragment lazyLoadData silent refresh",
        )

        # 4. f1: bind data FIRST, then reveal with 220ms slide-fade; keep cached data on failure
        s = _sub_regex(
            s,
            r"(\.method private static final f1\(Lcom/transsion/home/fragment/tab/SubTabFragment;Lkotlin/jvm/functions/Function1;Lcom/transsion/home/bean/SubOperateData;\)Lkotlin/Unit;\s+\.locals )5(\s+)invoke-virtual \{p0\}, Lcom/transsion/home/fragment/tab/SubTabFragment;->hideLoading\(\)V\s+([\s\S]*?)if-gtz v1, :cond_1\s+invoke-direct \{p0\}, Lcom/transsion/home/fragment/tab/SubTabFragment;->B1\(\)V\s+sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\s+return-object p0\s+:cond_1([\s\S]*?)invoke-interface \{p1, p2\}, Lkotlin/jvm/functions/Function1;->invoke\(Ljava/lang/Object;\)Ljava/lang/Object;\s+sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\s+return-object p0",
            r"\g<1>6\g<2>move-object v5, p0\n\n    \g<3>"
            r"if-gtz v1, :cond_1\n\n"
            r"    invoke-virtual {v5}, Lcom/transsion/home/fragment/tab/SubTabFragment;->hideLoading()V\n\n"
            r"    iget-object p0, v5, Lcom/transsion/home/fragment/tab/SubTabFragment;->h:Lcom/transsion/home/adapter/suboperate/SubTabAdapter;\n\n"
            r"    if-eqz p0, :cond_miku_show_retry\n\n"
            r"    invoke-virtual {p0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;\n\n"
            r"    move-result-object p0\n\n"
            r"    if-eqz p0, :cond_miku_show_retry\n\n"
            r"    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z\n\n"
            r"    move-result p0\n\n"
            r"    if-nez p0, :cond_miku_show_retry\n\n"
            r"    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
            r"    return-object p0\n\n"
            r"    :cond_miku_show_retry\n"
            r"    invoke-direct {v5}, Lcom/transsion/home/fragment/tab/SubTabFragment;->B1()V\n\n"
            r"    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
            r"    return-object p0\n\n"
            r"    :cond_1\g<4>"
            r"invoke-interface {p1, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;\n\n"
            r"    invoke-virtual {v5}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            r"    move-result-object p0\n\n"
            r"    check-cast p0, Lgl/y;\n\n"
            r"    if-eqz p0, :cond_miku_f1_done\n\n"
            r"    iget-object p1, p0, Lgl/y;->f:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;\n\n"
            r"    const/4 p2, 0x0\n\n"
            r"    if-eqz p1, :cond_miku_f1_no_ref\n\n"
            r"    invoke-virtual {p1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->isRefreshing()Z\n\n"
            r"    move-result v0\n\n"
            r"    if-eqz v0, :cond_miku_f1_no_ref\n\n"
            r"    invoke-virtual {p1, p2}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V\n\n"
            r"    :cond_miku_f1_no_ref\n"
            r"    iget-object p1, p0, Lgl/y;->c:Lgl/m0;\n\n"
            r"    if-eqz p1, :cond_miku_f1_nil_load\n\n"
            r"    iget-object p1, p1, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            r"    goto :goto_miku_f1_rev\n\n"
            r"    :cond_miku_f1_nil_load\n    const/4 p1, 0x0\n\n"
            r"    :goto_miku_f1_rev\n"
            r"    iget-object p0, p0, Lgl/y;->e:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            r"    invoke-virtual {v5}, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;->e0()I\n\n"
            r"    move-result v0\n\n"
            r"    invoke-static {p1, p0, v0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->revealSubTabContent(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)V\n\n"
            r"    :cond_miku_f1_done\n"
            r"    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
            r"    return-object p0",
            label="SubTabFragment f1 slide-fade reveal",
        )

        # 5. startLoading: delegate to HomeSkeletonHelper.startSubTabLoading
        s = _sub_regex(
            s,
            r"\.method public startLoading\(\)V[\s\S]*?\.end method",
            ".method public startLoading()V\n"
            "    .locals 3\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lgl/y;\n\n"
            "    if-eqz v0, :cond_end_start\n\n"
            "    iget-object v1, v0, Lgl/y;->c:Lgl/m0;\n\n"
            "    if-eqz v1, :cond_end_start\n\n"
            "    iget-object v1, v1, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    iget-object v0, v0, Lgl/y;->e:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;->e0()I\n\n"
            "    move-result v2\n\n"
            "    invoke-static {p0, v1, v0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->startSubTabLoading(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;I)V\n\n"
            "    :cond_end_start\n"
            "    return-void\n"
            ".end method",
            label="SubTabFragment startLoading",
        )

        # 6. hideLoading: stop refresh indicator or stop shimmer & hide skeleton cleanly
        s = _sub_regex(
            s,
            r"\.method public hideLoading\(\)V[\s\S]*?\.end method",
            ".method public hideLoading()V\n"
            "    .locals 3\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lgl/y;\n\n"
            "    if-eqz v0, :cond_end_hide\n\n"
            "    iget-object v1, v0, Lgl/y;->f:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;\n\n"
            "    if-eqz v1, :cond_hide_skel\n\n"
            "    invoke-virtual {v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->isRefreshing()Z\n\n"
            "    move-result v2\n\n"
            "    if-eqz v2, :cond_hide_skel\n\n"
            "    const/4 v2, 0x0\n\n"
            "    invoke-virtual {v1, v2}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V\n\n"
            "    :cond_hide_skel\n"
            "    iget-object v1, v0, Lgl/y;->c:Lgl/m0;\n\n"
            "    if-eqz v1, :cond_hide_nil\n\n"
            "    iget-object v1, v1, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    goto :goto_hide_now\n\n"
            "    :cond_hide_nil\n"
            "    const/4 v1, 0x0\n\n"
            "    :goto_hide_now\n"
            "    iget-object v0, v0, Lgl/y;->e:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            "    invoke-static {v1, v0}, Lapp/patches/ui/HomeSkeletonHelper;->hideSubTabSkeletonImmediate(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)V\n\n"
            "    :cond_end_hide\n"
            "    return-void\n"
            ".end method",
            label="SubTabFragment hideLoading",
        )

        # 7. onResume / onPause / onDestroyView shimmer & OLED lifecycle sync
        s = _sub_regex(
            s,
            r"(\.method public onResume\(\)V\s+\.locals \d+\s+invoke-super \{p0\}, Lcom/transsion/baseui/fragment/BaseFragment;->onResume\(\)V\s+)",
            r"\g<1>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            r"    move-result-object v0\n\n"
            r"    check-cast v0, Lgl/y;\n\n"
            r"    if-eqz v0, :cond_miku_res_done\n\n"
            r"    iget-object v0, v0, Lgl/y;->c:Lgl/m0;\n\n"
            r"    if-eqz v0, :cond_miku_res_done\n\n"
            r"    iget-object v0, v0, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            r"    invoke-virtual {p0}, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;->e0()I\n\n"
            r"    move-result v1\n\n"
            r"    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->onSubTabResume(Landroidx/fragment/app/Fragment;Landroid/view/View;I)V\n\n"
            r"    :cond_miku_res_done\n    ",
            label="SubTabFragment onResume shimmer/OLED sync",
        )

        s = _sub_regex(
            s,
            r"(\.method public onDestroyView\(\)V[\s\S]*?)(invoke-super \{p0\}, Lcom/transsion/baseui/fragment/BaseFragment;->onDestroyView\(\)V)",
            r"\g<1>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            r"    move-result-object v0\n\n"
            r"    check-cast v0, Lgl/y;\n\n"
            r"    if-eqz v0, :cond_miku_dv_done\n\n"
            r"    iget-object v0, v0, Lgl/y;->c:Lgl/m0;\n\n"
            r"    if-eqz v0, :cond_miku_dv_done\n\n"
            r"    iget-object v0, v0, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            r"    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->onSubTabPause(Landroid/view/View;)V\n\n"
            r"    :cond_miku_dv_done\n    \g<2>",
            label="SubTabFragment onDestroyView stop shimmer",
        )

        if ".method public onPause()V" not in s:
            s += (
                "\n.method public onPause()V\n"
                "    .locals 2\n\n"
                "    invoke-super {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->onPause()V\n\n"
                "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
                "    move-result-object v0\n\n"
                "    check-cast v0, Lgl/y;\n\n"
                "    if-eqz v0, :cond_miku_pause_done\n\n"
                "    iget-object v0, v0, Lgl/y;->c:Lgl/m0;\n\n"
                "    if-eqz v0, :cond_miku_pause_done\n\n"
                "    iget-object v0, v0, Lgl/m0;->h:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->onSubTabPause(Landroid/view/View;)V\n\n"
                "    :cond_miku_pause_done\n"
                "    return-void\n"
                ".end method\n"
            )

        return s

    return 1 if _patch_file(root, rel, transform, verbose=verbose, tag="SubTabFragment skeleton + cache + slide-fade") else 0


def _patch_sub_tab_adapter_and_banner(root: Path, verbose: bool) -> int:
    changed = 0

    # Incremental diffing in SubTabAdapter.n1 so background refreshes/identical cache never flash Home
    adapter_rel = _find_smali_rel(root, "com/transsion/home/adapter/suboperate/SubTabAdapter.smali")
    if adapter_rel:
        def tf_adapter(s: str) -> Optional[str]:
            if "applyIncrementalSubTabUpdate" in s:
                return None
            return _sub_regex(
                s,
                r"(:cond_b\s+)(invoke-direct/range \{p0 \.\. p0\}, Lcom/transsion/home/adapter/suboperate/SubTabAdapter;->U1\(\)V\s+invoke-super \{v1, v2\}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1\(Ljava/util/Collection;\)V\s+return-void)",
                r"\g<1>invoke-static {v1, v2}, Lapp/patches/ui/HomeSkeletonHelper;->applyIncrementalSubTabUpdate(Lcom/transsion/home/adapter/suboperate/SubTabAdapter;Ljava/util/List;)Z\n\n"
                r"    move-result v0\n\n"
                r"    if-eqz v0, :cond_miku_full_n1\n\n"
                r"    return-void\n\n"
                r"    :cond_miku_full_n1\n    \g<2>",
                label="SubTabAdapter n1 incremental update",
            )
        if _patch_file(root, adapter_rel, tf_adapter, verbose=verbose, tag="SubTabAdapter incremental diff update"):
            changed += 1

    # Prevent SubBannerProvider.O from resetting ViewPager2 adapters when already attached
    banner_rel = _find_smali_rel(root, "com/transsion/home/adapter/suboperate/provider/i.smali")
    if banner_rel:
        def tf_banner(s: str) -> Optional[str]:
            if ":cond_miku_vp_keep" in s:
                return None
            return _sub_regex(
                s,
                r"(iget-object v4, p0, Lcom/transsion/home/adapter/suboperate/provider/i;->o:Lcom/transsion/home/adapter/suboperate/adapter/u;\s+)invoke-virtual \{v0, v4\}, Landroidx/viewpager2/widget/ViewPager2;->setAdapter\(Landroidx/recyclerview/widget/RecyclerView\$Adapter;\)V\s+invoke-direct \{p0, p1, p2\}, Lcom/transsion/home/adapter/suboperate/provider/i;->S\(Ljava/util/List;Lcom/transsion/home/bean/OperateItem;\)V",
                r"\g<1>invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;\n\n"
                r"    move-result-object v5\n\n"
                r"    if-eq v5, v4, :cond_miku_vp_keep\n\n"
                r"    invoke-virtual {v0, v4}, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V\n\n"
                r"    invoke-direct {p0, p1, p2}, Lcom/transsion/home/adapter/suboperate/provider/i;->S(Ljava/util/List;Lcom/transsion/home/bean/OperateItem;)V\n\n"
                r"    goto :goto_miku_vp_done\n\n"
                r"    :cond_miku_vp_keep\n"
                r"    if-eqz v4, :cond_miku_vp_child\n\n"
                r"    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V\n\n"
                r"    :cond_miku_vp_child\n"
                r"    iget-object v5, p0, Lcom/transsion/home/adapter/suboperate/provider/i;->p:Lcom/transsion/home/adapter/suboperate/adapter/SubBannerChildPagerAdapter;\n\n"
                r"    if-eqz v5, :goto_miku_vp_done\n\n"
                r"    invoke-virtual {v5, p1}, Lcom/transsion/home/adapter/suboperate/adapter/SubBannerChildPagerAdapter;->h(Ljava/util/List;)V\n\n"
                r"    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V\n\n"
                r"    :goto_miku_vp_done\n\n    ",
                label="SubBannerProvider O preserve ViewPager2 adapter",
            )
        if _patch_file(root, banner_rel, tf_banner, verbose=verbose, tag="SubBannerProvider preserve ViewPager2 adapter"):
            changed += 1

    return changed


def _patch_image_helper(root: Path, verbose: bool) -> int:
    changed = 0
    f_rel = _find_smali_rel(root, "ej/f.smali")
    if f_rel:
        def tf_f(s: str) -> Optional[str]:
            if "HomeSkeletonHelper;->getImageTransition(" in s:
                return None
            return _sub_regex(
                s,
                r"(\.method public static final synthetic d\(\)Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;\s+\.locals 1\s+)sget-object v0, Lej/f;->f:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;\s+return-object v0",
                r"\g<1>invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                r"    move-result-object v0\n\n"
                r"    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->getImageTransition(Landroid/content/Context;)Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;\n\n"
                r"    move-result-object v0\n\n"
                r"    return-object v0",
                label="ej/f.d themed image transition",
            )
        if _patch_file(root, f_rel, tf_f, verbose=verbose, tag="ImageHelper transition fade"):
            changed += 1

    fa_rel = _find_smali_rel(root, "ej/f$a.smali")
    if fa_rel:
        def tf_fa(s: str) -> Optional[str]:
            updated = s
            if "HomeSkeletonHelper;->applyThemedImageOptions(" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(\.method private final k\(IIIILcom/bumptech/glide/Priority;\)Lcom/bumptech/glide/request/RequestOptions;\s+\.locals )3(\s+[\s\S]*?invoke-static \{p5, v0\}, Lkotlin/jvm/internal/Intrinsics;->g\(Ljava/lang/Object;Ljava/lang/String;\)V\s+check-cast p5, Lcom/bumptech/glide/request/RequestOptions;\s+)([\s\S]*?:cond_4\s+)(return-object p5)",
                    r"\g<1>5\g<2>move v3, p1\n\n    move v4, p2\n\n    \g<3>invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
                    r"    move-result-object v0\n\n"
                    r"    const/4 v1, 0x0\n\n"
                    r"    move-object/from16 p1, p5\n\n"
                    r"    move-object/from16 p2, v0\n\n"
                    r"    move-object/from16 p3, v1\n\n"
                    r"    move/from16 p4, v3\n\n"
                    r"    move/from16 p5, v4\n\n"
                    r"    invoke-static/range {p1 .. p5}, Lapp/patches/ui/HomeSkeletonHelper;->applyThemedImageOptions(Lcom/bumptech/glide/request/RequestOptions;Landroid/content/Context;Landroid/widget/ImageView;II)Lcom/bumptech/glide/request/RequestOptions;\n\n"
                    r"    move-result-object p5\n\n"
                    r"    \g<4>",
                    label="ej/f$a.k themed image placeholder",
                )
            # Route BlurHash and low-res thumbnail paths directly to single placeholder + single smooth fade
            if "goto :cond_6\n\n    if-nez v5, :cond_9" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(const/4 v14, -0x1\s+)(if-nez v5, :cond_9)",
                    r"\g<1>goto :cond_6\n\n    \g<2>",
                    label="ej/f$a.f skip BlurHash & thumbnail intermediate blur",
                )
            return None if updated == s else updated
        if _patch_file(root, fa_rel, tf_fa, verbose=verbose, tag="ImageHelper single placeholder + fade"):
            changed += 1

    return changed


def _patch_detail_skeleton(root: Path, verbose: bool) -> int:
    changed = 0

    for class_rel in (
        "com/transsion/videodetail/StreamDetailFragment.smali",
        "com/transsion/moviedetail/fragment/MovieDetailFragment.smali",
    ):
        rel = _find_smali_rel(root, class_rel)
        if not rel:
            continue

        def tf_det(s: str) -> Optional[str]:
            updated = s
            if "HomeSkeletonHelper;->prepareDetailSkeleton(" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(\.method public getLoadingView\(\)Landroid/view/View;[\s\S]*?)(return-object v0\s+\.end method)",
                    r"\g<1>invoke-static {p0, v0}, Lapp/patches/ui/HomeSkeletonHelper;->prepareDetailSkeleton(Landroidx/fragment/app/Fragment;Landroid/view/View;)V\n\n    \g<2>",
                    label=f"{class_rel} getLoadingView prepareDetailSkeleton",
                )
            if "HomeSkeletonHelper;->onDetailFragmentDestroy(" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(\.method public onDestroy\(\)V\s+\.locals \d+\s+invoke-super \{p0\}, Lcom/transsion/baseui/fragment/PageStatusFragment;->onDestroy\(\)V\s+)",
                    r"\g<1>invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->onDetailFragmentDestroy(Landroidx/fragment/app/Fragment;)V\n\n    ",
                    label=f"{class_rel} onDestroy stop shimmer",
                )
            return None if updated == s else updated

        if _patch_file(root, rel, tf_det, verbose=verbose, tag=f"Detail skeleton ({class_rel.split('/')[-1]})"):
            changed += 1

    page_status_rel = _find_smali_rel(root, "com/transsion/baseui/fragment/PageStatusFragment.smali")
    if page_status_rel:
        def tf_ps(s: str) -> Optional[str]:
            updated = s
            if "HomeSkeletonHelper;->revealDetailContent(" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(\.method public final showContentView\(\)V\s+\.locals 2\s+iget-object v0, p0, Lcom/transsion/baseui/fragment/PageStatusFragment;->flStateView:Landroid/widget/FrameLayout;\s+if-eqz v0, :cond_0\s+)const/16 v1, 0x8\s+invoke-virtual \{v0, v1\}, Landroid/view/View;->setVisibility\(I\)V",
                    r"\g<1>invoke-static {p0, v0}, Lapp/patches/ui/HomeSkeletonHelper;->revealDetailContent(Landroidx/fragment/app/Fragment;Landroid/widget/FrameLayout;)V",
                    label="PageStatusFragment showContentView slide-fade reveal",
                )
            if "HomeSkeletonHelper;->preparePageStatusLoadingView(" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(\.method public final showLoadingView\(\)V[\s\S]*?invoke-virtual \{v0, v1\}, Landroid/view/ViewGroup;->addView\(Landroid/view/View;\)V\s+)",
                    r"\g<1>invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->preparePageStatusLoadingView(Landroid/view/View;)V\n\n    ",
                    label="PageStatusFragment showLoadingView dark canvas sync",
                )
            return None if updated == s else updated
        if _patch_file(root, page_status_rel, tf_ps, verbose=verbose, tag="PageStatusFragment loading + smooth reveal"):
            changed += 1

    return changed


def _patch_filter_and_loading_layouts(root: Path, verbose: bool) -> int:
    changed = 0

    filter_rel = _find_smali_rel(root, "com/transsion/home/fragment/filter/FilterFragment.smali")
    if filter_rel:
        def tf_filter(s: str) -> Optional[str]:
            updated = s
            if "HomeSkeletonHelper;->hideFilterLoadingView(" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(\.method private final b1\(\)V\s+\.locals 1\s+iget-object v0, p0, Lcom/transsion/home/fragment/filter/FilterFragment;->x:Landroid/view/View;\s+if-eqz v0, :cond_0\s+)invoke-static \{v0\}, Ljg/c;->g\(Landroid/view/View;\)V",
                    r"\g<1>invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->hideFilterLoadingView(Landroid/view/View;)V",
                    label="FilterFragment b1 smooth loading hide",
                )
            if "HomeSkeletonHelper;->prepareFilterLoadingView(" not in updated:
                updated = _sub_regex(
                    updated,
                    r"(\.method private final showLoadingView\(\)V[\s\S]*?invoke-static \{v0\}, Ljg/c;->k\(Landroid/view/View;\)V\s+)",
                    r"\g<1>invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->prepareFilterLoadingView(Landroid/view/View;)V\n\n    ",
                    label="FilterFragment showLoadingView theme prep",
                )
            return None if updated == s else updated
        if _patch_file(root, filter_rel, tf_filter, verbose=verbose, tag="FilterFragment smooth loading transition"):
            changed += 1

    def tf_f7_drawable(s: str) -> Optional[str]:
        if "@color/cl37" not in s:
            return None
        return s.replace("@color/cl37", "@color/skeleton")

    if _patch_file(root, "res/drawable/bg_radius_4_color_f7f7f7.xml", tf_f7_drawable, verbose=verbose, tag="Fix bg_radius_4_color_f7f7f7 white color"):
        changed += 1

    def tf_vid_load(s: str) -> Optional[str]:
        updated = s.replace('@color/cl38"', '@color/bg_01"').replace('@color/cl37"', '@color/module_04"')
        return None if updated == s else updated

    if _patch_file(root, "res/layout/layout_video_detail_loading.xml", tf_vid_load, verbose=verbose, tag="Fix layout_video_detail_loading white colors"):
        changed += 1

    filter_loading_xml = (
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<com.transsion.baseui.widget.shimmer.ShimmerFrameLayout android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content" '
        'app:shimmer_auto_start="true" app:shimmer_base_alpha="1.0" app:shimmer_duration="950" app:shimmer_highlight_alpha="0.52" app:shimmer_highlight_color="@color/bg_01" app:shimmer_repeat_count="-1" app:shimmer_repeat_delay="220" app:shimmer_width_ratio="0.38"\n'
        '  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">\n'
        '    <androidx.appcompat.widget.LinearLayoutCompat android:orientation="vertical" android:layout_width="match_parent" android:layout_height="match_parent">\n'
        '        <include layout="@layout/home_empty_view_loading_item" />\n'
        '        <include layout="@layout/home_empty_view_loading_item" />\n'
        '        <include layout="@layout/home_empty_view_loading_item" />\n'
        '        <include layout="@layout/home_empty_view_loading_item" />\n'
        '    </androidx.appcompat.widget.LinearLayoutCompat>\n'
        '</com.transsion.baseui.widget.shimmer.ShimmerFrameLayout>\n'
    )
    if _patch_file(root, "res/layout/home_empty_view_loading.xml", lambda s: None if "ShimmerFrameLayout" in s else filter_loading_xml, verbose=verbose, tag="Filter loading themed shimmer"):
        changed += 1

    return changed


def _patch_oled_sync(root: Path, verbose: bool) -> int:
    rel = _find_smali_rel(root, "app/patches/ui/OledModeHelper.smali")
    if not rel:
        return 0

    def tf_oled(s: str) -> Optional[str]:
        if "HomeSkeletonHelper;->syncSkeletonThemeColors(" in s and "isSkeletonTreeRoot" in s:
            return None
        return _sub_regex(
            s,
            r"(\.method private static applyToViewTree\(Landroid/view/View;Z\)V\s+\.registers 5\s+[\s\S]*?:cond_3\s+)(invoke-static \{p0, p1\}, Lapp/patches/ui/OledModeHelper;->applyToViewBackground\(Landroid/view/View;Z\)V)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->isSkeletonTreeRoot(Landroid/view/View;)Z\n\n"
            r"    move-result v0\n\n"
            r"    if-eqz v0, :cond_miku_not_home_skel\n\n"
            r"    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V\n\n"
            r"    return-void\n\n"
            r"    :cond_miku_not_home_skel\n    \g<2>",
            label="OledModeHelper sync HomeSkeletonHelper on live toggle",
        )

    return 1 if _patch_file(root, rel, tf_oled, verbose=verbose, tag="OledModeHelper live skeleton sync") else 0


def _patch_home_fragment(root: Path, verbose: bool) -> int:
    rel = _find_smali_rel(root, "com/transsion/home/fragment/home/HomeFragment.smali")
    if not rel:
        return 0

    def tf_home(s: str) -> Optional[str]:
        updated = s
        if "HomeSkeletonHelper;->syncMagicIndicator(" not in updated:
            updated = _sub_regex(
                updated,
                r"(\.method private final B0\(\)V[\s\S]*?iget-object v0, v0, Lgl/r;->k:Lnet/lucode/hackware/magicindicator/MagicIndicator;\s+if-eqz v0, :cond_10\s+)(new-instance v1, Lcom/transsion/home/fragment/home/c;)",
                r"\g<1>iget v1, p0, Lcom/transsion/home/fragment/home/HomeFragment;->b:I\n\n    invoke-static {v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->syncMagicIndicator(Lnet/lucode/hackware/magicindicator/MagicIndicator;I)V\n\n    \g<2>",
                label="HomeFragment.B0 immediate MagicIndicator sync",
            )
            updated = _sub_regex(
                updated,
                r"(\.method private static final C0\(Lcom/transsion/home/fragment/home/HomeFragment;\)V[\s\S]*?iget v1, p0, Lcom/transsion/home/fragment/home/HomeFragment;->b:I\s+)invoke-virtual \{v0, v1\}, Lnet/lucode/hackware/magicindicator/MagicIndicator;->onPageSelected\(I\)V",
                r"\g<1>invoke-static {v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->syncMagicIndicator(Lnet/lucode/hackware/magicindicator/MagicIndicator;I)V",
                label="HomeFragment.C0 MagicIndicator sync",
            )
        if "HomeSkeletonHelper;->areHomeTabsEquivalent(" not in updated:
            updated = _sub_regex(
                updated,
                r"(\.method private final z1\(Lcom/transsion/home/bean/AppTab;\)V[\s\S]*?:cond_6\s+)(iput-object p1, p0, Lcom/transsion/home/fragment/home/HomeFragment;->a:Lcom/transsion/home/bean/AppTab;)",
                r"\g<1>iget-object v0, p0, Lcom/transsion/home/fragment/home/HomeFragment;->a:Lcom/transsion/home/bean/AppTab;\n\n"
                r"    invoke-static {v0, p1}, Lapp/patches/ui/HomeSkeletonHelper;->areHomeTabsEquivalent(Lcom/transsion/home/bean/AppTab;Lcom/transsion/home/bean/AppTab;)Z\n\n"
                r"    move-result v0\n\n"
                r"    if-eqz v0, :cond_miku_tabs_changed\n\n"
                r"    iput-object p1, p0, Lcom/transsion/home/fragment/home/HomeFragment;->a:Lcom/transsion/home/bean/AppTab;\n\n"
                r"    return-void\n\n"
                r"    :cond_miku_tabs_changed\n"
                r"    \g<2>",
                label="HomeFragment.z1 avoid ViewPager2 teardown when homeTabs unchanged",
            )
        return None if updated == s else updated

    return 1 if _patch_file(root, rel, tf_home, verbose=verbose, tag="HomeFragment cold-start blink & tab sync") else 0


def apply_hook(decompiled_dir: str, config: dict | None = None, verbose: bool = True) -> None:
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying modern_skeleton_loading hook...")
    total = 0
    total += _patch_home_fragment(root, verbose)
    total += _patch_sub_tab_fragment(root, verbose)
    total += _patch_sub_tab_adapter_and_banner(root, verbose)
    total += _patch_image_helper(root, verbose)
    total += _patch_detail_skeleton(root, verbose)
    total += _patch_filter_and_loading_layouts(root, verbose)
    total += _patch_oled_sync(root, verbose)
    if verbose:
        print(f"  -> Modern skeleton loading applied ({total} files updated)")
