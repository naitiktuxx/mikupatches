#!/usr/bin/env python3
"""
Independent hook: modern_mylist_history_redesign

Redesigns the Watchlist (formerly My List: ProfileSeeActivity / ProfileSeeListFragment)
and Watch History (AllHistoricalPlayRecordActivity / AllHistoricalPlayRecordFragment)
screens to match Miku's modern OLED + frosted blur UI (Settings & Home):
  - Edge-to-edge ImmersionBar (r0() -> false) so ProgressiveBlurHeaderView blurs
    seamlessly inside the status/notification panel behind the aligned header
  - Full-bleed ProgressiveBlurHeaderView behind a transparent floating header with
    crisp back chevron, bold 19sp title, and single Miku crimson Clear pill
  - 14dp rounded dark media cards (#16161D + subtle hairline border) with larger
    rounded thumbnails, Miku crimson play & progress accents, and spring press-bounce
    exclusively on Clear, Cross, and Play action buttons (not the cards)
  - Renames "My List" -> "Watchlist" across screen titles, Me menu, and strings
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


def _transform_profile_see_activity(text: str) -> Optional[str]:
    updated = text

    if ".method public r0()Z" not in updated:
        r0_method = (
            "\n\n.method public r0()Z\n"
            "    .locals 1\n\n"
            "    const/4 v0, 0x0\n\n"
            "    return v0\n"
            ".end method"
        )
        updated = updated.rstrip() + r0_method + "\n"

    status_bar_old = (
        ".method public isChangeStatusBar()Z\n"
        "    .locals 1\n\n"
        "    const/4 v0, 0x1\n\n"
        "    return v0\n"
        ".end method"
    )
    status_bar_new = (
        ".method public isChangeStatusBar()Z\n"
        "    .locals 1\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n"
        ".end method"
    )
    if status_bar_old in updated:
        updated = updated.replace(status_bar_old, status_bar_new, 1)

    if "MyListHistoryUiHelper;->getWatchlistTitle()" not in updated:
        h0_anchor = (
            "    :goto_2\n"
            "    return-object v0\n"
            ".end method"
        )
        h0_repl = (
            "    :goto_2\n"
            "    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->getWatchlistTitle()Ljava/lang/String;\n\n"
            "    move-result-object v0\n\n"
            "    return-object v0\n"
            ".end method"
        )
        if h0_anchor in updated:
            updated = updated.replace(h0_anchor, h0_repl, 1)

    return updated if updated != text else None


def _transform_history_activity(text: str) -> Optional[str]:
    if ".method public r0()Z" in text:
        return None
    r0_method = (
        "\n\n.method public r0()Z\n"
        "    .locals 1\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n"
        ".end method"
    )
    return text.rstrip() + r0_method + "\n"


def _transform_me_viewmodel(text: str) -> Optional[str]:
    marker = "MyListHistoryUiHelper;->getWatchlistTitle()"
    if marker in text:
        return None
    anchor = (
        "    sget v7, Lcom/transsion/usercenter/R$string;->profile_your_list:I\n\n"
        "    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;\n\n"
        "    move-result-object v21"
    )
    if anchor not in text:
        return None
    replacement = (
        "    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->getWatchlistTitle()Ljava/lang/String;\n\n"
        "    move-result-object v21"
    )
    return text.replace(anchor, replacement, 1)


def _patch_watchlist_strings(root: Path, verbose: bool = False) -> int:
    res_dir = root / "res"
    if not res_dir.is_dir():
        return 0
    en_map = {
        "profile_your_list": "Watchlist",
        "profile_list": "Watchlist",
        "favorite_my_list": "Watchlist",
        "short_tv_my_list": "Watchlist",
    }
    hi_map = {
        "profile_your_list": "वॉचलिस्ट",
        "profile_list": "वॉचलिस्ट",
        "favorite_my_list": "वॉचलिस्ट",
        "short_tv_my_list": "वॉचलिस्ट",
    }
    changed = 0
    for spath in sorted(res_dir.rglob("strings.xml")):
        if "values" not in spath.parent.name:
            continue
        orig = spath.read_text(encoding="utf-8", errors="ignore")
        txt = orig
        is_hi = spath.parent.name == "values-hi"
        rep_map = hi_map if is_hi else en_map
        for key, new_val in rep_map.items():
            txt = re.sub(
                rf'(<string\s+name="{re.escape(key)}"[^>]*>)(.*?)(</string>)',
                lambda m, v=new_val: f"{m.group(1)}{v}{m.group(3)}",
                txt,
            )
        if is_hi:
            txt = txt.replace("मेरी सूची", "वॉचलिस्ट")
        else:
            txt = txt.replace('"My List"', '"Watchlist"')
            txt = txt.replace(">My List<", ">Watchlist<")
        if txt != orig:
            spath.write_text(txt, encoding="utf-8")
            changed += 1
            if verbose:
                print(f"    [OK] Watchlist string rename ({spath.parent.name}/strings.xml)")
    return changed


def _transform_profile_see_fragment(text: str) -> Optional[str]:
    updated = text

    if "MyListHistoryUiHelper;->setupMyListFragment(" not in updated:
        init_re = re.compile(
            r"(\.method public initViewData\(\)V\r?\n    \.locals )\d+"
            r"([\s\S]*?invoke-super \{p0\}, Lcom/transsion/baseui/fragment/BaseListFragment;->initViewData\(\)V)"
        )
        match = init_re.search(updated)
        if not match:
            raise RuntimeError("Could not locate initViewData() in ProfileSeeListFragment.smali")
        inject = (
            "\n\n    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lbk/b;\n\n"
            "    if-eqz v0, :cond_miku_mylist_skip\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;\n\n"
            "    move-result-object v1\n\n"
            "    iget-object v2, v0, Lbk/b;->b:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    iget-object v3, v0, Lbk/b;->e:Lcom/tn/lib/view/TitleLayout;\n\n"
            "    iget-object v4, v0, Lbk/b;->c:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;\n\n"
            "    iget-object v5, v0, Lbk/b;->d:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/usercenter/profile/see/ProfileSeeListFragment;->s0()Ljava/lang/String;\n\n"
            "    move-result-object v6\n\n"
            "    invoke-static/range {v1 .. v6}, Lapp/patches/ui/MyListHistoryUiHelper;->setupMyListFragment("
            "Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/CharSequence;)V\n\n"
            "    :cond_miku_mylist_skip"
        )
        updated = (
            updated[: match.start()]
            + match.group(1)
            + "7"
            + match.group(2)
            + inject
            + updated[match.end() :]
        )

    if "MyListHistoryUiHelper;->createMyListEmptyView(" not in updated:
        empty_method = (
            "\n\n.method public q0()Landroid/view/View;\n"
            "    .locals 1\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MyListHistoryUiHelper;->createMyListEmptyView(Landroid/content/Context;)Landroid/view/View;\n\n"
            "    move-result-object v0\n\n"
            "    return-object v0\n"
            ".end method"
        )
        updated = updated.rstrip() + empty_method + "\n"

    if "MyListHistoryUiHelper;->createMyListLoadingView(" not in updated:
        loading_method = (
            "\n\n.method public r0()Landroid/view/View;\n"
            "    .locals 1\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/MyListHistoryUiHelper;->createMyListLoadingView(Landroid/content/Context;)Landroid/view/View;\n\n"
            "    move-result-object v0\n\n"
            "    return-object v0\n"
            ".end method"
        )
        updated = updated.rstrip() + loading_method + "\n"

    if "MyListHistoryUiHelper;->syncOledState(" not in updated and ".method public onResume()V" not in updated:
        resume_method = (
            "\n\n.method public onResume()V\n"
            "    .locals 3\n\n"
            "    invoke-super {p0}, Lcom/transsion/baseui/fragment/BaseListFragment;->onResume()V\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lbk/b;\n\n"
            "    if-eqz v0, :cond_miku_mylist_resume_skip\n\n"
            "    iget-object v1, v0, Lbk/b;->b:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    iget-object v2, v0, Lbk/b;->c:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;\n\n"
            "    invoke-static {p0, v1, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->syncOledState(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V\n\n"
            "    :cond_miku_mylist_resume_skip\n"
            "    return-void\n"
            ".end method"
        )
        updated = updated.rstrip() + resume_method + "\n"

    return updated if updated != text else None


def _transform_see_card_provider(text: str, helper_method: str) -> Optional[str]:
    marker = f"Lapp/patches/ui/MyListHistoryUiHelper;->{helper_method}("
    if marker in text:
        return None
    method_re = re.compile(
        r"(\.method public z\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ln6/a;\)V\r?\n    \.locals )\d+"
        r"([\s\S]*?)(    return-void\r?\n\.end method)"
    )
    match = method_re.search(text)
    if not match:
        raise RuntimeError(f"Could not locate z(BaseViewHolder, Ln6/a) for {helper_method}")
    inject = (
        "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    sget v1, Lcom/transsion/usercenter/R$id;->jumpTv:I\n\n"
        "    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;\n\n"
        "    move-result-object v1\n\n"
        f"    invoke-static {{v0, v1}}, Lapp/patches/ui/MyListHistoryUiHelper;->{helper_method}(Landroid/view/View;Landroid/view/View;)V\n\n"
    )
    return (
        text[: match.start()]
        + match.group(1)
        + "2"
        + match.group(2)
        + inject
        + match.group(3)
        + text[match.end() :]
    )


def _transform_history_fragment(text: str) -> Optional[str]:
    updated = text

    if "MyListHistoryUiHelper;->setupWatchHistoryFragment(" not in updated:
        init_re = re.compile(
            r"(\.method public initListener\(\)V\r?\n    \.locals )\d+"
            r"([\s\S]*?invoke-virtual \{v0, v1\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V)"
        )
        match = init_re.search(updated)
        if not match:
            raise RuntimeError("Could not locate initListener() in AllHistoricalPlayRecordFragment.smali")
        inject = (
            "\n\n    move-object v6, v1\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lpy/s;\n\n"
            "    if-eqz v0, :cond_0\n\n"
            "    move-object v1, p0\n\n"
            "    invoke-virtual {v0}, Lpy/s;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    move-result-object v2\n\n"
            "    iget-object v3, v0, Lpy/s;->d:Lcom/tn/lib/view/TitleLayout;\n\n"
            "    iget-object v4, v0, Lpy/s;->c:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;\n\n"
            "    iget-object v5, v0, Lpy/s;->b:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            "    invoke-static/range {v1 .. v6}, Lapp/patches/ui/MyListHistoryUiHelper;->setupWatchHistoryFragment("
            "Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View$OnClickListener;)V"
        )
        updated = (
            updated[: match.start()]
            + match.group(1)
            + "7"
            + match.group(2)
            + inject
            + updated[match.end() :]
        )

    if "MyListHistoryUiHelper;->setClearButtonVisible(" not in updated:
        e1_anchor = (
            "    iget-object v0, v0, Lpy/s;->d:Lcom/tn/lib/view/TitleLayout;\n\n"
            "    if-eqz v0, :cond_1\n\n"
            "    invoke-virtual {v0}, Lcom/tn/lib/view/TitleLayout;->getRightImageView()Landroid/widget/ImageView;"
        )
        if e1_anchor not in updated:
            raise RuntimeError("Could not locate e1(Z) clear button visibility anchor in AllHistoricalPlayRecordFragment.smali")
        e1_repl = (
            "    iget-object v0, v0, Lpy/s;->d:Lcom/tn/lib/view/TitleLayout;\n\n"
            "    if-eqz v0, :cond_1\n\n"
            "    invoke-static {v0, p1}, Lapp/patches/ui/MyListHistoryUiHelper;->setClearButtonVisible(Landroid/view/View;Z)V\n\n"
            "    invoke-virtual {v0}, Lcom/tn/lib/view/TitleLayout;->goneRightViewLayout()V\n\n"
            "    return-void\n\n"
            "    invoke-virtual {v0}, Lcom/tn/lib/view/TitleLayout;->getRightImageView()Landroid/widget/ImageView;"
        )
        updated = updated.replace(e1_anchor, e1_repl, 1)

    if "MyListHistoryUiHelper;->createWatchHistoryEmptyView(" not in updated:
        empty_method = (
            "\n\n.method public getEmptyView(Z)Landroid/view/View;\n"
            "    .locals 1\n\n"
            "    instance-of v0, p0, Lcom/transsnet/downloader/fragment/LocalFileBaseFragment;\n\n"
            "    if-eqz v0, :cond_miku_history_empty\n\n"
            "    invoke-super {p0, p1}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getEmptyView(Z)Landroid/view/View;\n\n"
            "    move-result-object p1\n\n"
            "    return-object p1\n\n"
            "    :cond_miku_history_empty\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;\n\n"
            "    move-result-object p1\n\n"
            "    invoke-static {p1}, Lapp/patches/ui/MyListHistoryUiHelper;->createWatchHistoryEmptyView(Landroid/content/Context;)Landroid/view/View;\n\n"
            "    move-result-object p1\n\n"
            "    return-object p1\n"
            ".end method"
        )
        updated = updated.rstrip() + empty_method + "\n"

    if "MyListHistoryUiHelper;->syncOledState(" not in updated and ".method public onResume()V" not in updated:
        resume_method = (
            "\n\n.method public onResume()V\n"
            "    .locals 3\n\n"
            "    invoke-super {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->onResume()V\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lpy/s;\n\n"
            "    if-eqz v0, :cond_miku_hist_resume_skip\n\n"
            "    invoke-virtual {v0}, Lpy/s;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    move-result-object v1\n\n"
            "    iget-object v2, v0, Lpy/s;->c:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;\n\n"
            "    invoke-static {p0, v1, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->syncOledState(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V\n\n"
            "    :cond_miku_hist_resume_skip\n"
            "    return-void\n"
            ".end method"
        )
        updated = updated.rstrip() + resume_method + "\n"

    return updated if updated != text else None


def _transform_history_adapter(text: str) -> Optional[str]:
    marker = "MyListHistoryUiHelper;->styleWatchHistoryItem("
    if marker in text:
        return None
    anchor = (
        "    :cond_2\n"
        "    invoke-direct {p0, p1, p2}, Lcom/transsnet/downloader/adapter/a;->G1("
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsnet/downloader/bean/HistoricalPlayRecordMultipleEntity;)V"
    )
    if anchor not in text:
        raise RuntimeError("Could not locate :cond_2 G1 call in downloader/adapter/a.smali")
    replacement = (
        anchor
        + "\n\n    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$b0;->getPosition()I\n\n"
        "    move-result v1\n\n"
        "    invoke-virtual {p0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I\n\n"
        "    move-result v2\n\n"
        "    invoke-static {v0, v1, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->styleWatchHistoryItem(Landroid/view/View;II)V"
    )
    return text.replace(anchor, replacement, 1)


def _transform_history_date_formatter(text: str) -> Optional[str]:
    m = re.search(
        r"(\.method public final z\(J\)Ljava/lang/String;[\s\S]*?\.end method)",
        text,
    )
    if not m:
        return None
    body = m.group(1)
    updated_body, n = re.subn(
        r'(const-string ([vp]\d+), )"\."',
        r'\1" "',
        body,
        count=1,
    )
    if n == 0:
        return None
    return text[: m.start()] + updated_body + text[m.end() :]


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    targets = [
        ("com/transsion/usercenter/profile/see/ProfileSeeActivity.smali", _transform_profile_see_activity, "Watchlist edge-to-edge ImmersionBar & screen title"),
        ("com/transsion/usercenter/profile/see/ProfileSeeListFragment.smali", _transform_profile_see_fragment, "Watchlist progressive blur header & empty/loading states"),
        ("com/transsion/usercenter/profile/see/adapter/a$b.smali", lambda t: _transform_see_card_provider(t, "styleMyListSubjectCard"), "Watchlist subject card play circle & button-only bounce"),
        ("com/transsion/usercenter/profile/see/adapter/a$c.smali", lambda t: _transform_see_card_provider(t, "styleMyListStaffCard"), "Watchlist staff card chevron pill & button-only bounce"),
        ("com/transsion/usercenter/me/MeViewmodel.smali", _transform_me_viewmodel, "Me tab My List -> Watchlist rename"),
        ("com/transsnet/downloader/activity/AllHistoricalPlayRecordActivity.smali", _transform_history_activity, "Watch History edge-to-edge ImmersionBar for notification blur"),
        ("com/transsnet/downloader/fragment/AllHistoricalPlayRecordFragment.smali", _transform_history_fragment, "Watch History progressive blur header, single Clear pill & empty state"),
        ("com/transsnet/downloader/adapter/a.smali", _transform_history_adapter, "Watch History Cross/Play button bounce, time pill & recycled margin guard"),
        ("com/transsnet/downloader/viewmodel/a0.smali", _transform_history_date_formatter, "Watch History date header separator dot -> space"),
    ]

    for rel_path, fn, tag in targets:
        target = _find_smali(root, rel_path)
        if _patch_file(target, fn, verbose=verbose, tag=tag):
            patched += 1

    patched += _patch_watchlist_strings(root, verbose=verbose)

    if verbose or patched:
        print(f"  -> Modern OLED Watchlist & Watch History Redesign applied ({patched} files updated)")
    return patched > 0
