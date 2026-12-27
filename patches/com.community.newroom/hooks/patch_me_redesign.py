#!/usr/bin/env python3
"""
Independent hook: modern_me_redesign

Wires Miku's Me tab redesign into:
  1. MeFragment (U0, onResume, onHiddenChanged) -> ProgressiveBlurHeaderView,
     edge-to-edge layout, OLED surface syncing, localized "Me" header.
  2. HistoryMineItemProvider (B) -> "Continue Watching" section header,
     "All >" pill, empty-state card, and large horizontal carousel setup.
  3. Continue Watching item adapter p (F) -> Half-screen tall hero card
     inspired by reference "For You" card (high-res poster, episode/type &
     remaining time badges, crimson ProgressBar, Continue & Watch History CTAs).
  4. Me icon menu provider k (E) -> Settings-matched grouped CardSegmentDrawable
     rows with icon squircles, subtitles, Watchlist pill count, chevron & bounce.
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


def _transform_me_fragment(text: str) -> Optional[str]:
    updated = text

    # 1. U0(): setup ProgressiveBlurHeaderView + edge-to-edge + OLED surface
    if "Lapp/patches/ui/MeUiHelper;->setupMeFragment" not in updated:
        anchor_u0 = (
            "    iget-object v1, v0, Lfw/k0;->b:Landroidx/recyclerview/widget/RecyclerView;\n"
            "\n"
            "    iget-object v2, p0, Lcom/transsion/usercenter/me/MeFragment;->n:Lcom/transsion/usercenter/me/MeFragment$b;\n"
            "\n"
            "    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V"
        )
        if anchor_u0 not in updated:
            return None
        inject_u0 = (
            anchor_u0
            + "\n\n"
            + "    invoke-virtual {v0}, Lfw/k0;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            + "    move-result-object v1\n\n"
            + "    iget-object v2, v0, Lfw/k0;->b:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            + "    invoke-static {p0, v1, v2}, Lapp/patches/ui/MeUiHelper;->setupMeFragment(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V"
        )
        updated = updated.replace(anchor_u0, inject_u0, 1)

    # 2. onResume(): sync OLED surface & locale header when returning from Settings
    anchor_resume = (
        ".method public onResume()V\n"
        "    .locals 3\n"
        "\n"
        "    invoke-super {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->onResume()V"
    )
    if anchor_resume in updated:
        block_start = updated.find(anchor_resume)
        block_end = updated.find(".end method", block_start)
        if block_end != -1 and "MeUiHelper;->syncOledState" not in updated[block_start:block_end]:
            inject_resume = (
                anchor_resume
                + "\n\n"
                + "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
                + "    move-result-object v0\n\n"
                + "    check-cast v0, Lfw/k0;\n\n"
                + "    if-eqz v0, :cond_miku_resume\n\n"
                + "    invoke-virtual {v0}, Lfw/k0;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
                + "    move-result-object v0\n\n"
                + "    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->syncOledState(Ljava/lang/Object;Landroid/view/View;)V\n\n"
                + "    :cond_miku_resume"
            )
            updated = updated[:block_start] + inject_resume + updated[block_start + len(anchor_resume):]

    # 3. onHiddenChanged(Z): sync OLED surface when switching tabs
    anchor_hidden = (
        ".method public onHiddenChanged(Z)V\n"
        "    .locals 7\n"
        "\n"
        "    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V"
    )
    if anchor_hidden in updated:
        block_start = updated.find(anchor_hidden)
        block_end = updated.find(".end method", block_start)
        if block_end != -1 and "MeUiHelper;->syncOledState" not in updated[block_start:block_end]:
            inject_hidden = (
                anchor_hidden
                + "\n\n"
                + "    if-nez p1, :cond_miku_hidden\n\n"
                + "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
                + "    move-result-object v0\n\n"
                + "    check-cast v0, Lfw/k0;\n\n"
                + "    if-eqz v0, :cond_miku_hidden\n\n"
                + "    invoke-virtual {v0}, Lfw/k0;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
                + "    move-result-object v0\n\n"
                + "    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->syncOledState(Ljava/lang/Object;Landroid/view/View;)V\n\n"
                + "    :cond_miku_hidden"
            )
            updated = updated[:block_start] + inject_hidden + updated[block_start + len(anchor_hidden):]

    return updated if updated != text else None


def _transform_history_provider(text: str) -> Optional[str]:
    if "Lapp/patches/ui/MeUiHelper;->styleHistorySection" in text:
        return None

    m = re.search(
        r"(\.method public B\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/usercenter/profile/bean/MeItemInfo;\)V\n"
        r"    \.locals )(\d+)(.*?^\.end method)",
        text,
        re.DOTALL | re.MULTILINE,
    )
    if not m:
        return None

    locals_count = int(m.group(2))
    body = m.group(3)

    save_holder_anchor = "    :cond_1\n    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;"
    setup_rv_anchor = (
        "    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;\n\n"
        "    invoke-virtual {p0}, Lcom/chad/library/adapter/base/provider/BaseItemProvider;->k()Landroid/content/Context;\n\n"
        "    move-result-object v3\n\n"
        "    const/4 v4, 0x0\n\n"
        "    invoke-direct {v1, v3, v4, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V\n\n"
        "    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V\n\n"
        "    invoke-direct {p0}, Lcom/transsion/usercenter/me/adapter/HistoryMineItemProvider;->E()Lcom/transsion/usercenter/me/adapter/p;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V"
    )
    save_list_anchor_full = (
        "    check-cast v3, Ljava/util/Collection;\n\n"
        "    invoke-virtual {v1, v3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1(Ljava/util/Collection;)V"
    )
    save_list_anchor = "    invoke-virtual {v1, v3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1(Ljava/util/Collection;)V"
    end_anchor = "    :cond_6\n    return-void"

    if save_holder_anchor not in body or save_list_anchor not in body or end_anchor not in body:
        return None

    new_locals = str(max(locals_count, 11))
    patched_body = body.replace(
        save_holder_anchor,
        "    :cond_1\n    move-object v10, p1\n\n    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;",
        1,
    )
    if setup_rv_anchor in patched_body:
        patched_body = patched_body.replace(
            setup_rv_anchor,
            "    const/4 v4, 0x0\n\n"
            "    invoke-virtual {p0}, Lcom/chad/library/adapter/base/provider/BaseItemProvider;->k()Landroid/content/Context;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-direct {p0}, Lcom/transsion/usercenter/me/adapter/HistoryMineItemProvider;->E()Lcom/transsion/usercenter/me/adapter/p;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-static {p2, v3, v1}, Lapp/patches/ui/MeUiHelper;->ensureHistoryRecyclerSetup(Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
            1,
        )
    dedupe_replace = (
        "    check-cast v3, Ljava/util/List;\n\n"
        "    invoke-static {v3}, Lapp/patches/ui/MeUiHelper;->dedupeContinueWatchingList(Ljava/util/List;)Ljava/util/List;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-static {v1, v3}, Lapp/patches/ui/MeUiHelper;->submitHistoryAdapterIfChanged(Lcom/chad/library/adapter/base/BaseQuickAdapter;Ljava/util/List;)V\n\n"
        "    move-object v9, v3"
    )
    if save_list_anchor_full in patched_body:
        patched_body = patched_body.replace(save_list_anchor_full, dedupe_replace, 1)
    else:
        patched_body = patched_body.replace(save_list_anchor, dedupe_replace, 1)
    inject_end = (
        "    :cond_6\n"
        "    iget-object v0, v10, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    sget v1, Lcom/transsion/usercenter/R$id;->historyRv:I\n\n"
        "    invoke-virtual {v10, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v1\n\n"
        "    sget v2, Lcom/transsion/usercenter/R$id;->divider:I\n\n"
        "    invoke-virtual {v10, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v2\n\n"
        "    sget v3, Lcom/transsion/usercenter/R$id;->bgView:I\n\n"
        "    invoke-virtual {v10, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v3\n\n"
        "    check-cast v9, Ljava/util/List;\n\n"
        "    invoke-static {v0, v1, v2, v3, v9}, Lapp/patches/ui/MeUiHelper;->styleHistorySection(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/util/List;)V\n\n"
        "    return-void"
    )
    patched_body = patched_body.replace(end_anchor, inject_end, 1)

    new_method = m.group(1) + new_locals + patched_body
    updated = text[: m.start()] + new_method + text[m.end() :]
    updated = re.sub(
        r"    invoke-static \{v0, v[12], v[12], v3\}, Lcom/transsnet/downloader/adapter/DownloadedHolderKt;->a\(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;\)V\n+",
        "",
        updated,
    )
    return updated


def _transform_history_card_adapter(text: str) -> Optional[str]:
    if "Lapp/patches/ui/MeUiHelper;->bindContinueWatchingCard" in text:
        return None

    m = re.search(
        r"(\.method protected F\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;\)V\n"
        r"    \.locals )(\d+)(.*?^\.end method)",
        text,
        re.DOTALL | re.MULTILINE,
    )
    if not m:
        return None

    locals_count = int(m.group(2))
    body = m.group(3)
    end_anchor = "    :cond_1\n    :goto_0\n    return-void"
    if end_anchor not in body:
        return None

    new_locals = str(max(locals_count, 4))
    inject_end = (
        "    :cond_1\n"
        "    :goto_0\n"
        "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$b0;->getBindingAdapterPosition()I\n\n"
        "    move-result v2\n\n"
        "    invoke-virtual {p0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I\n\n"
        "    move-result v3\n\n"
        "    invoke-static {v0, p2, v2, v3}, Lapp/patches/ui/MeUiHelper;->bindContinueWatchingCard(Landroid/view/View;Ljava/lang/Object;II)V\n\n"
        "    return-void"
    )
    patched_body = body.replace(end_anchor, inject_end, 1)
    new_method = m.group(1) + new_locals + patched_body
    updated = text[: m.start()] + new_method + text[m.end() :]
    updated = re.sub(
        r"    invoke-static \{v0, v[12], v[12], v3\}, Lcom/transsnet/downloader/adapter/DownloadedHolderKt;->a\(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;\)V\n+",
        "",
        updated,
    )
    return updated


def _transform_icon_item_provider(text: str) -> Optional[str]:
    if "Lapp/patches/ui/MeUiHelper;->styleMeIconItem" in text:
        return None

    m = re.search(
        r"(\.method public E\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/usercenter/profile/bean/MeItemInfo;\)V\n"
        r"    \.locals )(\d+)(.*?^\.end method)",
        text,
        re.DOTALL | re.MULTILINE,
    )
    if not m:
        return None

    locals_count = int(m.group(2))
    body = m.group(3)
    save_anchor = "    :cond_1\n    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;"
    end_anchor = "    :goto_6\n    return-void"
    if save_anchor not in body or end_anchor not in body:
        return None

    new_locals = str(max(locals_count, 11))
    patched_body = body.replace(
        save_anchor,
        "    :cond_1\n    move-object v9, v0\n\n    move-object v10, p1\n\n    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;",
        1,
    )
    inject_end = (
        "    :goto_6\n"
        "    iget-object v0, v10, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    invoke-virtual {v10}, Landroidx/recyclerview/widget/RecyclerView$b0;->getBindingAdapterPosition()I\n\n"
        "    move-result v1\n\n"
        "    invoke-static {p0, v0, v9, v1}, Lapp/patches/ui/MeUiHelper;->styleMeIconItem(Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;I)V\n\n"
        "    return-void"
    )
    patched_body = patched_body.replace(end_anchor, inject_end, 1)

    new_method = m.group(1) + new_locals + patched_body
    updated = text[: m.start()] + new_method + text[m.end() :]
    updated = re.sub(
        r"    invoke-static \{v0, v[12], v[12], v3\}, Lcom/transsnet/downloader/adapter/DownloadedHolderKt;->a\(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;\)V\n+",
        "",
        updated,
    )
    return updated


def _transform_me_viewmodel(text: str) -> Optional[str]:
    marker = "# Bottom Setting item moved to top-right Me header by modern_me_redesign"
    if marker in text:
        return None
    pattern = re.compile(
        r'(const-string v\d+, "setting".*?)(invoke-interface \{v\d+, v\d+\}, Ljava/util/List;->add\(Ljava/lang/Object;\)Z)',
        re.DOTALL,
    )
    m = pattern.search(text)
    if not m:
        return None
    return text[: m.start(2)] + marker + text[m.end(2) :]


def _transform_main_activity(text: str) -> Optional[str]:
    updated = text

    # 1. N1(): tag BottomTabType.ME dock view & sync denied-permission red dot
    if "Lapp/patches/ui/MeUiHelper;->tagAndSyncMeDockTab" not in updated:
        anchor_n1 = "    :cond_1\n    sget v0, Lcom/transsion/home/R$id;->tv_tab:I"
        if anchor_n1 in updated:
            inject_n1 = (
                "    :cond_1\n"
                "    if-eqz p1, :cond_miku_tab_dot\n\n"
                "    invoke-virtual {p1}, Lcom/transsion/home/bean/BottomTabItem;->getBtTabCode()Ljava/lang/String;\n\n"
                "    move-result-object v0\n\n"
                "    sget-object v1, Lcom/transsion/home/enum/BottomTabType;->ME:Lcom/transsion/home/enum/BottomTabType;\n\n"
                "    invoke-virtual {v1}, Lcom/transsion/home/enum/BottomTabType;->getValue()Ljava/lang/String;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->c(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_miku_tab_dot\n\n"
                "    invoke-static {p0, p2}, Lapp/patches/ui/MeUiHelper;->tagAndSyncMeDockTab(Landroid/content/Context;Landroid/view/View;)V\n\n"
                "    :cond_miku_tab_dot\n"
                "    sget v0, Lcom/transsion/home/R$id;->tv_tab:I"
            )
            updated = updated.replace(anchor_n1, inject_n1, 1)

    # 2. onResume(): refresh dock permission dot live after returning from settings/permissions
    anchor_resume = (
        ".method public onResume()V\n"
        "    .locals 1\n"
        "\n"
        "    invoke-super {p0}, Lcom/transsion/baseui/activity/BaseActivity;->onResume()V"
    )
    if anchor_resume in updated and "MeUiHelper;->syncMainActivityDockDot" not in updated:
        inject_resume = (
            anchor_resume
            + "\n\n"
            + "    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->syncMainActivityDockDot(Landroid/app/Activity;)V"
        )
        updated = updated.replace(anchor_resume, inject_resume, 1)

    # 3. z1(): check GitHub release updates cleanly whenever the user clicks/selects the Me tab
    anchor_tab = "    invoke-direct {p0, p1, v4}, Lcom/transsion/subroom/activity/MainActivity;->P1(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V"
    if anchor_tab in updated and "MeUiHelper;->onMeTabSelected" not in updated:
        inject_tab = (
            anchor_tab
            + "\n\n"
            + "    sget-object v5, Lcom/transsion/home/enum/BottomTabType;->ME:Lcom/transsion/home/enum/BottomTabType;\n\n"
            + "    invoke-virtual {v5}, Lcom/transsion/home/enum/BottomTabType;->getValue()Ljava/lang/String;\n\n"
            + "    move-result-object v5\n\n"
            + "    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->c(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
            + "    move-result v5\n\n"
            + "    if-eqz v5, :cond_miku_tab_me_skip\n\n"
            + "    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->onMeTabSelected(Landroid/app/Activity;)V\n\n"
            + "    :cond_miku_tab_me_skip"
        )
        updated = updated.replace(anchor_tab, inject_tab, 1)

    return updated if updated != text else None


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    targets = [
        (
            "com/transsion/subroom/activity/MainActivity.smali",
            _transform_main_activity,
            "MainActivity dock Me permission red-dot sync",
        ),
        (
            "com/transsion/usercenter/me/MeViewmodel.smali",
            _transform_me_viewmodel,
            "MeViewmodel move Settings to top-right header",
        ),
        (
            "com/transsion/usercenter/me/MeFragment.smali",
            _transform_me_fragment,
            "MeFragment ProgressiveBlurHeaderView + OLED sync",
        ),
        (
            "com/transsion/usercenter/me/adapter/HistoryMineItemProvider.smali",
            _transform_history_provider,
            "Continue Watching section header & carousel",
        ),
        (
            "com/transsion/usercenter/me/adapter/p.smali",
            _transform_history_card_adapter,
            "Continue Watching half-screen hero cards",
        ),
        (
            "com/transsion/usercenter/me/adapter/k.smali",
            _transform_icon_item_provider,
            "Me menu grouped CardSegmentDrawable rows",
        ),
    ]

    for rel_path, fn, tag in targets:
        target = _find_smali(root, rel_path)
        if _patch_file(target, fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(f"  -> Me Section & Continue Watching Redesign applied ({patched} files updated)")
    return patched > 0
