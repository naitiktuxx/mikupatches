#!/usr/bin/env python3
"""
Hook: filter_home_and_filter_content

Wires HomeAndFilterGuard into:
- FilterFragment & MovieFragment (sanitizes FilterItems to hide Nigeria / South Africa chips,
  filters MovieBean items against regional Nigeria / South Africa content, NSFW/erotic content,
  and unrated India Drama softcore content, with capped auto-load-more when a page is emptied)
- UGCFilterFragment (sanitizes UGCFilterResponse chips and filters UGCContentList items)
- RankAllFragment & RankListFragment (filters RankAllData subjects lists)
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


GUARD_CLASS = "Lcom/miku/filter/HomeAndFilterGuard;"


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


def _transform_filter_or_movie_fragment(
    text: str,
    *,
    class_desc: str,
    list_method_name: str,
    empty_method_name: str,
    adapter_field: str,
    filter_field: str,
    page_req_method: str,
    page_field: str,
) -> str:
    updated = text

    # 1. Sanitize FilterItems before storing and building filter chip rows
    sanitize_marker = f"{GUARD_CLASS}->sanitizeFilterItems(Ljava/lang/Object;)V"
    if sanitize_marker not in updated:
        filter_assign_re = re.compile(
            rf"(check-cast p1, Lcom/transsion/home/bean/FilterItems;\r?\n\s*)"
            rf"(iput-object p1, p0, {re.escape(class_desc)}->{re.escape(filter_field)}:Lcom/transsion/home/bean/FilterItems;)"
        )
        updated, n = filter_assign_re.subn(
            rf"\g<1>invoke-static {{p1}}, {GUARD_CLASS}->sanitizeFilterItems(Ljava/lang/Object;)V\n\n    \g<2>",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError(f"Could not locate FilterItems assignment in {class_desc}")

    # 2. Reset auto-load streak when starting a fresh page-0 filter query
    streak_marker = f"{GUARD_CLASS}->resetAutoLoadStreak(Ljava/lang/Object;)V"
    if streak_marker not in updated:
        req_re = re.compile(
            rf"(\.method private final {re.escape(page_req_method)}\([^\)]*\)V\r?\n"
            rf"    \.locals \d+[\s\S]*?"
            rf"iget v1, p0, {re.escape(class_desc)}->{re.escape(page_field)}:I\r?\n)"
        )
        updated, n = req_re.subn(
            rf"\g<1>\n"
            f"    if-nez v1, :cond_miku_keep_streak\n\n"
            f"    invoke-static {{p0}}, {GUARD_CLASS}->resetAutoLoadStreak(Ljava/lang/Object;)V\n\n"
            f"    :cond_miku_keep_streak\n",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError(f"Could not locate {page_req_method} page-reset anchor in {class_desc}")

    # 3. Filter MovieBean + bounded auto-load-more when filtered page becomes empty
    method_re = re.compile(
        rf"(\.method private final {re.escape(list_method_name)}\(Lcom/transsion/home/bean/MovieBean;Z\)V\r?\n)"
        rf"([\s\S]*?)(\r?\n\.end method)"
    )
    method_match = method_re.search(updated)
    if not method_match:
        raise RuntimeError(f"Could not locate {list_method_name}(MovieBean, Z)V in {class_desc}")

    body = method_match.group(2)

    filter_marker = f"{GUARD_CLASS}->filterMovieBean(Ljava/lang/Object;)V"
    if filter_marker not in body:
        entry_re = re.compile(
            r"(    if-eqz p1, :cond_f\r?\n\s*)"
            r"(invoke-virtual \{p1\}, Lcom/transsion/home/bean/MovieBean;->getPager\(\)Lcom/transsion/moviedetailapi/bean/Pager;)"
        )
        body, n = entry_re.subn(
            rf"\g<1>invoke-static {{p1}}, {GUARD_CLASS}->filterMovieBean(Ljava/lang/Object;)V\n\n    \g<2>",
            body,
            count=1,
        )
        if n == 0:
            raise RuntimeError(f"Could not locate MovieBean entry in {class_desc}->{list_method_name}")

    autoload_marker = f"{GUARD_CLASS}->shouldAutoLoadMoreOnEmpty(Ljava/lang/Object;Ljava/lang/Object;)Z"
    if autoload_marker not in body:
        refresh_empty_re = re.compile(
            rf"(    if-ne p2, v2, :cond_3\r?\n\s*)"
            rf"(sget p2, Lcom/transsion/home/R\$string;->no_filter_result:I)"
        )
        body, n = refresh_empty_re.subn(
            rf"\g<1>"
            f"invoke-static {{p0, p1}}, {GUARD_CLASS}->shouldAutoLoadMoreOnEmpty(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
            f"    move-result v3\n\n"
            f"    if-eqz v3, :cond_miku_show_empty\n\n"
            f"    invoke-direct {{p0}}, {class_desc}->loadMore()V\n\n"
            f"    goto/16 :goto_3\n\n"
            f"    :cond_miku_show_empty\n"
            rf"    \g<2>",
            body,
            count=1,
        )
        if n == 0:
            raise RuntimeError(f"Could not locate refresh empty branch in {class_desc}->{list_method_name}")

        loadmore_empty_re = re.compile(
            rf"(    if-eqz p2, :cond_b\r?\n\s*)"
            rf"(iget-object p1, p0, {re.escape(class_desc)}->{re.escape(adapter_field)}:Lcom/transsion/home/adapter/a;[\s\S]*?"
            rf":cond_a\r?\n\s*)(return-void)"
        )
        body, n = loadmore_empty_re.subn(
            rf"\g<1>"
            f"invoke-static {{p0, p1}}, {GUARD_CLASS}->shouldAutoLoadMoreOnEmpty(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
            f"    move-result v6\n\n"
            rf"    \g<2>"
            f"if-eqz v6, :cond_miku_skip_autoload\n\n"
            f"    invoke-direct {{p0}}, {class_desc}->loadMore()V\n\n"
            f"    :cond_miku_skip_autoload\n"
            rf"    \g<3>",
            body,
            count=1,
        )
        if n == 0:
            raise RuntimeError(f"Could not locate load-more empty branch in {class_desc}->{list_method_name}")

    return updated[: method_match.start(2)] + body + updated[method_match.end(2) :]


def _transform_filter_fragment(text: str) -> str:
    return _transform_filter_or_movie_fragment(
        text,
        class_desc="Lcom/transsion/home/fragment/filter/FilterFragment;",
        list_method_name="F1",
        empty_method_name="C1",
        adapter_field="g",
        filter_field="o",
        page_req_method="R0",
        page_field="m",
    )


def _transform_movie_fragment(text: str) -> str:
    return _transform_filter_or_movie_fragment(
        text,
        class_desc="Lcom/transsion/home/fragment/tab/MovieFragment;",
        list_method_name="H1",
        empty_method_name="F1",
        adapter_field="h",
        filter_field="l",
        page_req_method="X0",
        page_field="k",
    )


def _transform_ugc_filter_fragment(text: str) -> str:
    updated = text

    sanitize_marker = f"{GUARD_CLASS}->sanitizeFilterItems(Ljava/lang/Object;)V"
    if sanitize_marker not in updated:
        assign_re = re.compile(
            r"(check-cast p1, Lcom/transsion/home/bean/ugc/UGCFilterResponse;\r?\n\s*"
            r"if-eqz p1, :cond_2[\s\S]*?invoke-virtual \{p0\}, Lcom/transsion/home/fragment/filter/UGCFilterFragment;->hideLoading\(\)V\r?\n\s*)"
            r"(iput-object p1, p0, Lcom/transsion/home/fragment/filter/UGCFilterFragment;->q:Lcom/transsion/home/bean/ugc/UGCFilterResponse;)"
        )
        updated, n = assign_re.subn(
            rf"\g<1>invoke-static {{p1}}, {GUARD_CLASS}->sanitizeFilterItems(Ljava/lang/Object;)V\n\n    \g<2>",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate UGCFilterResponse assignment in UGCFilterFragment")

    filter_marker = f"{GUARD_CLASS}->filterUGCContentList(Ljava/lang/Object;)V"
    if filter_marker not in updated:
        k1_re = re.compile(
            r"(\.method private final K1\(Lcom/transsion/ugcvideodetail/api/bean/UGCContentList;Z\)V\r?\n    \.locals \d+\r?\n)"
        )
        updated, n = k1_re.subn(
            rf"\g<1>\n    invoke-static {{p1}}, {GUARD_CLASS}->filterUGCContentList(Ljava/lang/Object;)V\n",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate K1(UGCContentList, Z)V in UGCFilterFragment")

    return updated


def _transform_rank_all_fragment(text: str) -> str:
    marker = f"{GUARD_CLASS}->filterRankAllData(Ljava/lang/Object;)V"
    if marker in text:
        return text
    b0_re = re.compile(
        r"(\.method private static final B0\(Lcom/transsion/home/fragment/rank/RankAllFragment;Lcom/transsion/home/bean/RankAllData;\)Lkotlin/Unit;\r?\n    \.locals \d+\r?\n)"
    )
    updated, n = b0_re.subn(
        rf"\g<1>\n    invoke-static {{p1}}, {GUARD_CLASS}->filterRankAllData(Ljava/lang/Object;)V\n",
        text,
        count=1,
    )
    if n == 0:
        raise RuntimeError("Could not locate B0(RankAllFragment, RankAllData) in RankAllFragment")
    return updated


def _transform_rank_list_fragment(text: str) -> str:
    marker = f"{GUARD_CLASS}->filterRankAllData(Ljava/lang/Object;)V"
    updated = text
    for sig_re, name in [
        (
            r"(\.method private static final h0\(Lcom/transsion/home/fragment/rank/RankListFragment;Lcom/transsion/home/bean/RankAllData;\)Lkotlin/Unit;\r?\n    \.locals \d+\r?\n)",
            "h0",
        ),
        (
            r"(\.method private static final i0\(Lcom/transsion/home/fragment/rank/RankListFragment;Lcom/transsion/home/bean/RankAllData;\)V\r?\n    \.locals \d+\r?\n)",
            "i0",
        ),
        (
            r"(\.method public final k0\(Lcom/transsion/home/bean/RankAllData;\)V\r?\n    \.locals \d+\r?\n)",
            "k0",
        ),
    ]:
        pattern = re.compile(sig_re)
        match = pattern.search(updated)
        if not match:
            raise RuntimeError(f"Could not locate {name}(RankAllData) in RankListFragment")
        tail = updated[match.end() : match.end() + 160]
        if marker not in tail:
            updated = (
                updated[: match.end()]
                + f"\n    invoke-static {{p1}}, {GUARD_CLASS}->filterRankAllData(Ljava/lang/Object;)V\n"
                + updated[match.end() :]
            )
    return updated


def apply_hook(decompiled_dir: str | Path, app_profile, verbose: bool = False) -> bool:
    """Apply Home & Filter content filtering and Nigeria/South Africa guard."""
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying filter_home_and_filter_content hook...")

    targets = [
        (
            "com/transsion/home/fragment/filter/FilterFragment.smali",
            _transform_filter_fragment,
            "FilterFragment regional + content filter",
        ),
        (
            "com/transsion/home/fragment/tab/MovieFragment.smali",
            _transform_movie_fragment,
            "MovieFragment regional + content filter",
        ),
        (
            "com/transsion/home/fragment/filter/UGCFilterFragment.smali",
            _transform_ugc_filter_fragment,
            "UGCFilterFragment regional + content filter",
        ),
        (
            "com/transsion/home/fragment/rank/RankAllFragment.smali",
            _transform_rank_all_fragment,
            "RankAllFragment regional + content filter",
        ),
        (
            "com/transsion/home/fragment/rank/RankListFragment.smali",
            _transform_rank_list_fragment,
            "RankListFragment regional + content filter",
        ),
    ]

    any_changed = False
    for rel_path, fn, tag in targets:
        smali_path = _find_smali(root, rel_path)
        if smali_path is None:
            if verbose:
                print(f"  [WARN] {rel_path} not found, skipping")
            continue
        if _patch_file(smali_path, fn, verbose=verbose, tag=tag):
            any_changed = True
    return any_changed
