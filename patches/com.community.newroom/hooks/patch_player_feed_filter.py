#!/usr/bin/env python3
"""
Independent hook: filter_player_feed

Filters adult / 18+ / NSFW recommendations and excludes the currently playing
video (exact ID and normalized title/dub/language variants) as well as
intra-feed title duplicates in ForYouFragment (bottom player feed), while
continuing pagination cleanly if an entire server page is filtered out.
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


def _transform_for_you_fragment(text: str) -> str:
    updated = text

    # Scope M0 transformations strictly inside M0(List)V so labels like :cond_4 cannot match earlier methods
    m0_method_re = re.compile(
        r"(\.method private final M0\(Ljava/util/List;\)V\r?\n)([\s\S]*?)(\r?\n\.end method)"
    )
    m0_match = m0_method_re.search(updated)
    if not m0_match:
        raise RuntimeError("Could not locate M0(List)V in ForYouFragment.smali")

    m0_body = m0_match.group(2)

    # 1. Replace ID-only dedup loop in M0(List) with full NSFW + same-video + title dedup
    filter_marker = "Lapp/patches/ui/PlayerFeedFilterHelper;->filterFeedItems("
    if filter_marker not in m0_body:
        m0_loop_re = re.compile(
            r"(    :cond_4\r?\n    check-cast v0, Ljava/lang/Iterable;\r?\n)[\s\S]*?(    :cond_7\r?\n    iget-object p1, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->h:)"
        )
        m0_replacement = (
            "    :cond_4\n"
            "    iget-object v3, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->k:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
            "    iget-object v4, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->l:Ljava/lang/String;\n\n"
            "    move-object v5, v0\n\n"
            "    move-object v1, p1\n\n"
            "    move-object v0, p0\n\n"
            "    invoke-static {v0, v1, v3, v4, v5}, Lapp/patches/ui/PlayerFeedFilterHelper;->filterFeedItems(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;\n\n"
            "    move-result-object v1\n\n"
            "    move-object v8, p1\n\n"
            "    move-object v7, v1\n\n"
            r"\g<2>"
        )
        m0_body, n = m0_loop_re.subn(m0_replacement, m0_body, count=1)
        if n == 0:
            raise RuntimeError("Could not locate M0 dedup block inside M0(List)V")

    # 2. Auto-load next page (capped) instead of stopping pagination when an entire page is filtered out
    autoload_marker = "Lapp/patches/ui/PlayerFeedFilterHelper;->shouldAutoLoadMoreOnEmpty("
    if autoload_marker not in m0_body:
        goto3_re = re.compile(
            r"(    :cond_c\r?\n    :goto_3\r?\n)(\s*sget-object v3, Llg/a;->a:Llg/a\$a;)"
        )
        autoload_block = (
            r"\g<1>"
            "    iget v3, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->f:I\n\n"
            "    invoke-static {p0, v8, v7, p1, v3}, Lapp/patches/ui/PlayerFeedFilterHelper;->shouldAutoLoadMoreOnEmpty(Ljava/lang/Object;Ljava/util/List;Ljava/util/List;II)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_skip_autoload\n\n"
            "    invoke-direct {p0}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->I0()V\n\n"
            "    goto :goto_5\n\n"
            "    :cond_miku_skip_autoload\n"
            r"\g<2>"
        )
        m0_body, n = goto3_re.subn(autoload_block, m0_body, count=1)
        if n == 0:
            raise RuntimeError("Could not locate :cond_c/:goto_3 block inside M0(List)V")

    updated = (
        updated[: m0_match.start(2)] + m0_body + updated[m0_match.end(2) :]
    )

    # 3. Click guard in B0(Subject) so adult items can never be launched
    click_guard_marker = "Lapp/patches/ui/PlayerFeedFilterHelper;->isAdultSubject("
    if click_guard_marker not in updated:
        b0_re = re.compile(
            r"(\.method private final B0\(Lcom/transsion/moviedetailapi/bean/Subject;\)V\r?\n    \.locals \d+\r?\n\s*)"
            r"(invoke-virtual \{p1\}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectType\(\)Ljava/lang/Integer;)"
        )
        b0_replacement = (
            r"\g<1>"
            "invoke-static {p1}, Lapp/patches/ui/PlayerFeedFilterHelper;->isAdultSubject(Ljava/lang/Object;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_miku_safe_item\n\n"
            "    return-void\n\n"
            "    :cond_miku_safe_item\n"
            r"\g<2>"
        )
        updated, n = b0_re.subn(b0_replacement, updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate B0 click handler in ForYouFragment.smali")

    # 4. Cleanup auto-load-more streak state onDestroy()
    cleanup_marker = "Lapp/patches/ui/PlayerFeedFilterHelper;->resetAutoLoadMoreState("
    if cleanup_marker not in updated:
        destroy_re = re.compile(
            r"(\.method public onDestroy\(\)V\r?\n    \.locals \d+[\s\S]*?invoke-direct \{p0\}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->s0\(\)V\r?\n\s*)(return-void\r?\n\.end method)"
        )
        destroy_replacement = (
            r"\g<1>"
            "invoke-static {p0}, Lapp/patches/ui/PlayerFeedFilterHelper;->resetAutoLoadMoreState(Ljava/lang/Object;)V\n\n"
            r"    \g<2>"
        )
        updated, n = destroy_re.subn(destroy_replacement, updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate onDestroy cleanup anchor in ForYouFragment.smali")

    return updated


def apply_hook(decompiled_dir: str | Path, app_profile, verbose: bool = False) -> bool:
    """Apply standalone bottom player feed filtering to ForYouFragment."""
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying filter_player_feed hook...")

    for_you_smali = _find_smali(root, "com/transsion/moviedetail/fragment/ForYouFragment.smali")
    if for_you_smali is None:
        if verbose:
            print("  [WARN] ForYouFragment.smali not found, skipping filter_player_feed")
        return False

    changed = _patch_file(
        for_you_smali,
        _transform_for_you_fragment,
        verbose=verbose,
        tag="ForYouFragment adult + duplicate/self feed filter",
    )
    return changed or (
        "Lapp/patches/ui/PlayerFeedFilterHelper;->filterFeedItems("
        in for_you_smali.read_text(encoding="utf-8", errors="ignore")
    )
