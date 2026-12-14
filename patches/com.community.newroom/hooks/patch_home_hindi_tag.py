#!/usr/bin/env python3
"""
Independent hook: modern_home_hindi_tag

Redesigns Home screen (and ShortTV) poster corner / Hindi tags (CornerTextView)
to match Watchlist's sleek frosted poster badge (`maskTv` + `bg_miku_poster_badge`):
  - 6dp rounded dark frosted pill (#B80B0B0F) with 0.5dp #28FFFFFF hairline border
  - 10sp crisp white bold text (mulish_bold / Typeface.DEFAULT_BOLD)
  - Centered inside an 18dp pill height with 6dp horizontal padding and includeFontPadding=false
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


def _build_corner_init_method(bg_drawable_ref: str, use_jg_bold: bool) -> str:
    typeface_block = (
        "    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
        "    move-result-object p1\n\n"
        '    const-string v0, "getContext(...)"\n\n'
        "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->g(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        "    invoke-static {p1}, Ljg/a;->a(Landroid/content/Context;)Landroid/graphics/Typeface;\n\n"
        "    move-result-object p1\n\n"
        "    if-eqz p1, :cond_miku_bold_fallback\n\n"
        "    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V\n\n"
        "    goto :cond_miku_bold_done\n\n"
        "    :cond_miku_bold_fallback\n"
        "    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;\n\n"
        "    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V\n\n"
        "    :cond_miku_bold_done\n\n"
        if use_jg_bold
        else
        "    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;\n\n"
        "    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V\n\n"
    )

    return (
        ".method private final b(Landroid/util/AttributeSet;)V\n"
        "    .locals 2\n\n"
        "    # Miku Watchlist-matched frosted poster badge (bg_miku_poster_badge style)\n"
        f"    sget v0, {bg_drawable_ref}\n\n"
        "    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setBackgroundResource(I)V\n\n"
        "    const/4 v0, -0x1\n\n"
        "    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V\n\n"
        "    const/4 p1, 0x2\n\n"
        "    const/high16 v0, 0x41200000    # 10.0f\n\n"
        "    invoke-virtual {p0, p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setTextSize(IF)V\n\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V\n\n"
        "    const/16 p1, 0x11\n\n"
        "    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V\n\n"
        "    const/high16 p1, 0x40c00000    # 6.0f\n\n"
        "    invoke-static {p1}, Lcom/blankj/utilcode/util/a0;->a(F)I\n\n"
        "    move-result p1\n\n"
        "    invoke-virtual {p0, p1, v0, p1, v0}, Landroid/view/View;->setPadding(IIII)V\n\n"
        "    const/high16 p1, 0x41900000    # 18.0f\n\n"
        "    invoke-static {p1}, Lcom/blankj/utilcode/util/a0;->a(F)I\n\n"
        "    move-result p1\n\n"
        "    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMinHeight(I)V\n\n"
        "    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V\n\n"
        + typeface_block
        + "    const/4 p1, 0x1\n\n"
        "    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxLines(I)V\n\n"
        "    return-void\n"
        ".end method"
    )


def _transform_corner_text_view(text: str, bg_drawable_ref: str, use_jg_bold: bool) -> Optional[str]:
    marker = "Miku Watchlist-matched frosted poster badge"
    if marker in text:
        return None
    method_re = re.compile(
        r"\.method private final b\(Landroid/util/AttributeSet;\)V[\s\S]*?\.end method"
    )
    if not method_re.search(text):
        raise RuntimeError(f"Could not locate CornerTextView.b(AttributeSet) for {bg_drawable_ref}")
    replacement = _build_corner_init_method(bg_drawable_ref, use_jg_bold)
    return method_re.sub(lambda _: replacement, text, count=1)


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    targets = [
        (
            "com/tn/lib/view/CornerTextView.smali",
            "Lcom/tn/lib/widget/R$drawable;->bg_corner_tips_rectangle_2:I",
            True,
            "Home CornerTextView Watchlist-matched badge",
        ),
        (
            "com/transsion/shorttv/base/widget/CornerTextView.smali",
            "Lcom/transsion/shorttv/R$drawable;->short_tv_bg_corner_tips_rectangle_2:I",
            False,
            "ShortTV CornerTextView Watchlist-matched badge",
        ),
        (
            "com/transsion/shorttv_pugc/base/widget/CornerTextView.smali",
            "Lcom/transsion/shorttv/R$drawable;->short_tv_bg_corner_tips_rectangle_2:I",
            False,
            "PUGC ShortTV CornerTextView Watchlist-matched badge",
        ),
    ]

    for rel_path, bg_ref, use_jg, tag in targets:
        target = _find_smali(root, rel_path)
        if _patch_file(
            target,
            lambda t, ref=bg_ref, jg=use_jg: _transform_corner_text_view(t, ref, jg),
            verbose=verbose,
            tag=tag,
        ):
            patched += 1

    if verbose or patched:
        print(f"  -> Home Hindi Tag Watchlist-style Redesign applied ({patched} files updated)")
    return patched > 0
