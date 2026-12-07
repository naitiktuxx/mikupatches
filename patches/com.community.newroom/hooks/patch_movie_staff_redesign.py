#!/usr/bin/env python3
"""
Independent hook: modern_movie_staff_redesign

Redesigns the Actors / Staff detail screen (MovieStaffActivity) to match the
app's minimal OLED UI and Homepage progressive header blur:
  - Extracts Toolbar above AppBarLayout over a ProgressiveBlurHeaderView scrim
    that fades in smoothly as the hero header collapses
  - Rounds the collapsed Toolbar actor portrait into a clean circular avatar
  - Replaces blocky grey Filmography bars and rectangular "Show More" slabs
    with 12dp rounded OLED cards, subtle 0.75dp hairlines, and a sleek pill CTA
  - Attaches tactile spring press-bounce to Filmography, Show More, Related
    Celebrities cards, Back button, and Wallpaper Save icon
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


def _transform_staff_activity(text: str) -> Optional[str]:
    updated = text

    # 1. Wire setupStaffHeader() in onCreate right before C0()
    setup_marker = "Lapp/patches/ui/RankingBlurHelper;->setupStaffHeader("
    if setup_marker not in updated:
        on_create_re = re.compile(
            r"(\.method protected onCreate\(Landroid/os/Bundle;\)V\r?\n    \.locals )\d+"
            r"([\s\S]*?)(    invoke-direct \{p0\}, Lcom/transsion/moviedetail/staff/MovieStaffActivity;->C0\(\)V)"
        )
        match = on_create_re.search(updated)
        if not match:
            raise RuntimeError("Could not locate C0() call in MovieStaffActivity.onCreate()")
        inject = (
            "    invoke-virtual {p0}, Lcom/transsion/baseui/activity/BaseCommonActivity;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lcn/c;\n\n"
            "    invoke-virtual {v0}, Lcn/c;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    move-result-object v1\n\n"
            "    iget-object v2, v0, Lcn/c;->m:Landroidx/appcompat/widget/Toolbar;\n\n"
            "    iget-object v3, v0, Lcn/c;->e:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    iget-object v4, v0, Lcn/c;->g:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    iget-object v5, v0, Lcn/c;->f:Lcom/google/android/material/imageview/ShapeableImageView;\n\n"
            "    invoke-static {v1, v2, v3, v4, v5}, Lapp/patches/ui/RankingBlurHelper;->setupStaffHeader("
            "Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V\n\n"
        )
        updated = (
            updated[: match.start()]
            + match.group(1)
            + "6"
            + match.group(2)
            + inject
            + match.group(3)
            + updated[match.end() :]
        )

    # 2. Keep Toolbar pinned cleanly at fixed statusBar+48dp height without jumping in Y0(Z)
    y0_re = re.compile(
        r"\.method private final Y0\(Z\)V[\s\S]*?\.end method"
    )
    if "RankingBlurHelper" in updated and y0_re.search(updated):
        m_y0 = y0_re.search(updated)
        if m_y0 and "CollapsingToolbarLayout" in m_y0.group(0):
            updated = y0_re.sub(
                ".method private final Y0(Z)V\n    .locals 0\n\n    return-void\n.end method",
                updated,
                count=1,
            )

    # 3. Drive ProgressiveBlurHeaderView alpha from AppBarLayout offset in D0(...)
    #    starting early enough that "Info" is blurred before reaching the top bar.
    blur_marker = "Lapp/patches/ui/RankingBlurHelper;->updateStaffScrollBlurAlpha("
    if blur_marker not in updated:
        d0_re = re.compile(
            r"(\.method private static final D0\(Lcom/transsion/moviedetail/staff/MovieStaffActivity;Lcom/google/android/material/appbar/AppBarLayout;I\)V[\s\S]*?"
            r"invoke-virtual \{v0, p1, p2\}, Lcom/transsion/moviedetail/staff/v;->d\(Lcom/google/android/material/appbar/AppBarLayout;I\)V\r?\n\r?\n    :cond_0\r?\n)"
            r"(    invoke-static \{p2\}, Ljava/lang/Math;->abs\(I\)I)"
        )
        inject_d0 = (
            "    invoke-virtual {p0}, Lcom/transsion/baseui/activity/BaseCommonActivity;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lcn/c;\n\n"
            "    invoke-virtual {v0}, Lcn/c;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v0, p2}, Lapp/patches/ui/RankingBlurHelper;->updateStaffScrollBlurAlpha(Landroid/view/View;I)V\n\n"
        )
        updated, n = d0_re.subn(r"\g<1>" + inject_d0 + r"\g<2>", updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate D0 AppBarLayout offset hook in MovieStaffActivity.smali")

    solid_toolbar_re = re.compile(
        r"(    iget-object p2, p1, Lcn/c;->m:Landroidx/appcompat/widget/Toolbar;\r?\n\r?\n)"
        r"    sget v0, Lcom/tn/lib/widget/R\$color;->(?:gray_0|white):I\r?\n\r?\n"
        r"    invoke-virtual \{p2, v0\}, Landroid/view/View;->setBackgroundResource\(I\)V"
    )
    updated = solid_toolbar_re.sub(
        r"\g<1>    const/4 v0, 0x0\n\n    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V",
        updated,
    )

    return updated if updated != text else None


def _attach_item_bounce(text: str, method_sig: str) -> Optional[str]:
    marker = "Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce("
    if marker in text:
        return None
    anchor_re = re.compile(
        r"(\.method (?:public|protected) " + re.escape(method_sig) + r"[\s\S]*?"
        r"invoke-static \{p2, v0\}, Lkotlin/jvm/internal/Intrinsics;->h\(Ljava/lang/Object;Ljava/lang/String;\)V)"
    )
    updated, n = anchor_re.subn(
        r"\g<1>\n\n"
        r"    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        r"    invoke-static {v0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V",
        text,
        count=1,
    )
    if n == 0:
        raise RuntimeError(f"Could not locate {method_sig} anchor for attachPressBounce")
    return updated


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    targets = [
        ("com/transsion/moviedetail/staff/MovieStaffActivity.smali", _transform_staff_activity, "Wire Actors progressive blur header & circular avatar"),
        ("com/transsion/moviedetail/staff/s$b.smali", lambda t: _attach_item_bounce(t, "b(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V"), "Attach press bounce to Show More pill"),
        ("com/transsion/moviedetail/adapter/b.smali", lambda t: _attach_item_bounce(t, "B1(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/moviedetailapi/bean/Staff;)V"), "Attach press bounce to Related Celebrities cards"),
    ]

    for rel_path, fn, tag in targets:
        target = _find_smali(root, rel_path)
        if target is not None and _patch_file(target, fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(f"  -> Modern Actors / Staff Page Redesign applied ({patched} files updated)")
    return patched > 0
