#!/usr/bin/env python3
"""
Independent hook: modern_dialogs_redesign

Redesigns the Settings App Language bottom sheet, Watch History / Clear Cache /
Delete confirmation dialogs, Download More action sheet, and Clear History sheet
to match Miku's dark glass + Miku crimson pill UI with crisp borders, active
selection checkmarks, action icons, and tactile press-bounce physics.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


MODERN_DOWNLOAD_MORE_LAYOUT = """<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    android:background="@drawable/bg_modern_bottom_sheet"
    android:orientation="vertical"
    android:paddingTop="10.0dp"
    android:paddingBottom="18.0dp">

    <View
        android:layout_width="32.0dp"
        android:layout_height="3.5dp"
        android:layout_gravity="center_horizontal"
        android:layout_marginBottom="10.0dp"
        android:background="@drawable/bg_modern_sheet_handle" />

    <androidx.recyclerview.widget.RecyclerView
        android:id="@id/recycler_view"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:clipToPadding="false"
        android:overScrollMode="never"
        android:paddingTop="6.0dp"
        android:paddingBottom="2.0dp" />

    <View
        android:layout_width="match_parent"
        android:layout_height="0.75dp"
        android:layout_marginStart="20.0dp"
        android:layout_marginTop="2.0dp"
        android:layout_marginEnd="20.0dp"
        android:layout_marginBottom="10.0dp"
        android:background="#12ffffff" />

    <androidx.appcompat.widget.AppCompatTextView
        android:id="@id/tv_cancel"
        android:layout_width="match_parent"
        android:layout_height="48.0dp"
        android:layout_marginLeft="16.0dp"
        android:layout_marginRight="16.0dp"
        android:background="@drawable/bg_modern_pill_secondary"
        android:clickable="true"
        android:focusable="true"
        android:fontFamily="sans-serif-medium"
        android:gravity="center"
        android:includeFontPadding="false"
        android:text="@string/cancel"
        android:textColor="#ffd8d8df"
        android:textSize="14.5sp" />
</LinearLayout>
"""

MODERN_COMMON_DIALOG_BG = """<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android"
    android:shape="rectangle">
    <solid android:color="@color/bg_01" />
    <corners android:radius="20.0dp" />
    <stroke
        android:width="0.75dp"
        android:color="#1affffff" />
</shape>
"""

MODERN_COMMON_BOTTOM_DIALOG_BG = """<?xml version="1.0" encoding="utf-8"?>
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item>
        <shape android:shape="rectangle">
            <solid android:color="#1affffff" />
            <corners
                android:topLeftRadius="20.0dp"
                android:topRightRadius="20.0dp" />
        </shape>
    </item>
    <item android:top="1.0dp">
        <shape android:shape="rectangle">
            <solid android:color="@color/bg_01" />
            <corners
                android:topLeftRadius="20.0dp"
                android:topRightRadius="20.0dp" />
        </shape>
    </item>
</layer-list>
"""

MODERN_CONFIRM_BTN_BG = """<?xml version="1.0" encoding="utf-8"?>
<ripple xmlns:android="http://schemas.android.com/apk/res/android"
    android:color="#33ffffff">
    <item>
        <shape android:shape="rectangle">
            <solid android:color="#22ffffff" />
            <corners android:radius="999.0dp" />
        </shape>
    </item>
</ripple>
"""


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


def _write_res_override(path: Path, content: str, *, verbose: bool, tag: str) -> bool:
    if not path.parent.is_dir():
        return False
    if path.is_file() and path.read_text(encoding="utf-8", errors="ignore") == content:
        return False
    path.write_text(content, encoding="utf-8")
    if verbose and tag:
        print(f"    [OK] {tag} ({path.name})")
    return True


def _transform_locale_bean(text: str) -> Optional[str]:
    if ".field public c:Z" in text:
        return None
    if ".field private c:Z" not in text:
        raise RuntimeError("Could not locate private c:Z in vw/a.smali")
    return text.replace(".field private c:Z", ".field public c:Z", 1)


def _transform_locale_auto_adapter(text: str) -> Optional[str]:
    marker = "Lapp/patches/ui/DialogRedesignHelper;->bindLanguageOption("
    if marker in text:
        return None
    method_re = re.compile(
        r"\.method public y\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/a;\)V[\s\S]*?\.end method"
    )
    if not method_re.search(text):
        raise RuntimeError("Could not locate y(BaseViewHolder, vw/a) in usercenter/setting/adapter/a.smali")
    replacement = (
        ".method public y(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/a;)V\n"
        "    .locals 4\n\n"
        '    const-string v0, "holder"\n\n'
        "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        '    const-string v0, "item"\n\n'
        "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    sget v1, Lcom/transsion/usercenter/R$id;->tv_title:I\n\n"
        "    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Landroid/widget/TextView;\n\n"
        "    sget v2, Lcom/transsion/usercenter/R$id;->tv_language:I\n\n"
        "    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;\n\n"
        "    move-result-object v2\n\n"
        "    check-cast v2, Landroid/widget/TextView;\n\n"
        "    iget-boolean v3, p2, Lvw/a;->c:Z\n\n"
        "    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/DialogRedesignHelper;->bindLanguageOption(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Z)V\n\n"
        "    return-void\n"
        ".end method"
    )
    return method_re.sub(replacement, text, count=1)


def _transform_locale_item_adapter(text: str) -> Optional[str]:
    marker = "Lapp/patches/ui/DialogRedesignHelper;->bindLanguageOption("
    if marker in text:
        return None
    method_re = re.compile(
        r"\.method public y\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/a;\)V[\s\S]*?\.end method"
    )
    if not method_re.search(text):
        raise RuntimeError("Could not locate y(BaseViewHolder, vw/a) in usercenter/setting/adapter/c.smali")
    replacement = (
        ".method public y(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lvw/a;)V\n"
        "    .locals 4\n\n"
        '    const-string v0, "holder"\n\n'
        "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        '    const-string v0, "item"\n\n'
        "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    sget v1, Lcom/transsion/usercenter/R$id;->tv_language:I\n\n"
        "    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Landroid/widget/TextView;\n\n"
        "    invoke-virtual {p2}, Lvw/a;->a()Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V\n\n"
        "    const/4 v2, 0x0\n\n"
        "    iget-boolean v3, p2, Lvw/a;->c:Z\n\n"
        "    invoke-static {v0, v2, v1, v3}, Lapp/patches/ui/DialogRedesignHelper;->bindLanguageOption(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Z)V\n\n"
        "    return-void\n"
        ".end method"
    )
    return method_re.sub(replacement, text, count=1)


def _transform_locale_dialog(text: str) -> Optional[str]:
    updated = text
    bounce_marker = "Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce("
    if bounce_marker not in updated:
        t0_re = re.compile(
            r"(\.method private final t0\(Landroid/view/View;\)V[\s\S]*?"
            r"invoke-virtual \{p1, v0\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V)"
        )
        updated, n = t0_re.subn(
            r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate t0(View) cancel listener in LocaleLanguageListDialog.smali")

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?"
            r"invoke-virtual \{p1, v1\}, Landroid/view/Window;->setBackgroundDrawable\(Landroid/graphics/drawable/Drawable;\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onCreateDialog Window anchor in LocaleLanguageListDialog.smali")

    return updated if updated != text else None


def _transform_download_confirm_dialog(text: str) -> Optional[str]:
    updated = text

    # 1. Switch theme from centered BaseDialogStyle to BottomDialogTheme
    old_style = "sget v0, Lcom/transsnet/downloader/R$style;->BaseDialogStyle:I"
    new_style = "sget v0, Lcom/transsion/baseui/R$style;->BottomDialogTheme:I"
    if old_style in updated:
        updated = updated.replace(old_style, new_style, 1)

    # 2. Override onCreateDialog to present as a unified Material BottomSheetDialog
    if ".method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;" not in updated:
        ovc_anchor = ".method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V"
        if ovc_anchor not in updated:
            raise RuntimeError("Could not locate onViewCreated anchor in DownloadConfirmDialog.smali")
        on_create_dialog = (
            ".method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;\n"
            "    .locals 4\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;\n\n"
            "    move-result-object p1\n\n"
            '    const-string v0, "requireContext(...)"\n\n'
            "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->g(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    new-instance v0, Lcom/google/android/material/bottomsheet/c;\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getTheme()I\n\n"
            "    move-result v1\n\n"
            "    invoke-direct {v0, p1, v1}, Lcom/google/android/material/bottomsheet/c;-><init>(Landroid/content/Context;I)V\n\n"
            "    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;\n\n"
            "    move-result-object v1\n\n"
            "    if-eqz v1, :cond_miku_cd_win\n\n"
            "    sget v2, Lcom/transsion/baseui/R$style;->BaseBottomDialogAnimation:I\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setWindowAnimations(I)V\n\n"
            "    const/16 v2, 0x50\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V\n\n"
            "    const v2, 0x3e8f5c29    # 0.28f\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V\n\n"
            "    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;\n\n"
            "    move-result-object v2\n\n"
            "    if-nez v2, :cond_miku_cd_attrs\n\n"
            "    new-instance v2, Landroid/view/WindowManager$LayoutParams;\n\n"
            "    invoke-direct {v2}, Landroid/view/WindowManager$LayoutParams;-><init>()V\n\n"
            "    :cond_miku_cd_attrs\n"
            "    sget-object v3, Lcom/transsion/baseui/util/a;->a:Lcom/transsion/baseui/util/a;\n\n"
            "    invoke-virtual {v3, p1}, Lcom/transsion/baseui/util/a;->b(Landroid/content/Context;)I\n\n"
            "    move-result p1\n\n"
            "    iput p1, v2, Landroid/view/WindowManager$LayoutParams;->width:I\n\n"
            "    const/4 p1, 0x0\n\n"
            "    invoke-virtual {v1, p1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V\n\n"
            "    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V\n\n"
            "    :cond_miku_cd_win\n"
            "    return-object v0\n"
            ".end method\n\n"
        )
        updated = updated.replace(ovc_anchor, on_create_dialog + ovc_anchor, 1)

    # 3. Attach press bounce to Cancel and Confirm pills in p0()
    marker = "Lapp/patches/ui/DialogRedesignHelper;->styleConfirmButtons("
    if marker not in updated:
        p0_re = re.compile(
            r"(\.method private final p0\(Landroid/view/View;\)V\r?\n    \.locals )\d+([\s\S]*?)(\r?\n    return-void\r?\n\.end method)"
        )
        match = p0_re.search(updated)
        if not match:
            raise RuntimeError("Could not locate p0(View) in DownloadConfirmDialog.smali")
        inject = (
            "\n\n    iget-object p1, p0, Lcom/transsnet/downloader/dialog/DownloadConfirmDialog;->d:Lpy/f;\n\n"
            "    if-eqz p1, :cond_miku_done\n\n"
            "    iget-object v0, p1, Lpy/f;->b:Landroidx/appcompat/widget/AppCompatTextView;\n\n"
            "    iget-object v1, p1, Lpy/f;->c:Landroidx/appcompat/widget/AppCompatTextView;\n\n"
            "    invoke-static {v0, v1}, Lapp/patches/ui/DialogRedesignHelper;->styleConfirmButtons(Landroid/view/View;Landroid/view/View;)V\n\n"
            "    :cond_miku_done"
        )
        updated = (
            updated[: match.start()]
            + match.group(1)
            + "2"
            + match.group(2)
            + inject
            + match.group(3)
            + updated[match.end() :]
        )

    # 4. Apply bottom sheet surface & edge-to-edge chrome in onViewCreated
    updated = _inject_on_view_created_chrome(updated, "DownloadConfirmDialog.smali")
    return updated if updated != text else None


def _transform_download_more_dialog(text: str) -> Optional[str]:
    updated = text
    bounce_marker = "Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce("
    if bounce_marker not in updated:
        r0_re = re.compile(
            r"(\.method private final r0\(Landroid/view/View;\)V[\s\S]*?"
            r"invoke-virtual \{p1, v0\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V)"
        )
        updated, n = r0_re.subn(
            r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate r0(View) cancel listener in DownloadMoreDialog.smali")

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?"
            r"invoke-virtual \{v1, v2\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onCreateDialog Window anchor in DownloadMoreDialog.smali")

    return updated if updated != text else None


def _transform_download_more_adapter(text: str) -> Optional[str]:
    marker = "Lapp/patches/ui/DialogRedesignHelper;->bindMoreActionItem("
    if marker in text:
        return None
    b1_re = re.compile(
        r"(\.method protected B1\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/String;\)V\r?\n    \.locals )\d+"
        r"([\s\S]*?invoke-static \{p2, v0\}, Lkotlin/jvm/internal/Intrinsics;->h\(Ljava/lang/Object;Ljava/lang/String;\)V)"
        r"([\s\S]*?)(    :goto_0\r?\n    return-void\r?\n\.end method)"
    )
    match = b1_re.search(text)
    if not match:
        raise RuntimeError("Could not locate B1(BaseViewHolder, String) in com/transsnet/downloader/dialog/l.smali")

    capture_state = (
        "\n\n    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/dialog/l;->F:Ljava/lang/String;\n\n"
        "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->c(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
        "    move-result v4\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/dialog/l;->G:Ljava/lang/String;\n\n"
        "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->c(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
        "    move-result v5"
    )
    apply_style = (
        "    :goto_0\n"
        "    invoke-static {v3, p1, v4, v5}, Lapp/patches/ui/DialogRedesignHelper;->bindMoreActionItem(Landroid/view/View;Landroid/widget/TextView;ZZ)V\n\n"
        "    return-void\n"
        ".end method"
    )
    return (
        text[: match.start()]
        + match.group(1)
        + "6"
        + match.group(2)
        + capture_state
        + match.group(3)
        + apply_style
        + text[match.end() :]
    )


def _transform_clear_history_dialog(text: str) -> Optional[str]:
    updated = text
    style_marker = "Lapp/patches/ui/DialogRedesignHelper;->styleClearHistoryViews("
    if style_marker not in updated:
        ovc_re = re.compile(
            r"(\.method public onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V[\s\S]*?)(    :cond_4\r?\n    return-void\r?\n\.end method)"
        )
        updated, n = ovc_re.subn(
            r"\g<1>    :cond_4\n"
            "    iget-object p1, p0, Lcom/transsnet/downloader/dialog/ClearHistoryDialog;->e:Lpy/p;\n\n"
            "    if-eqz p1, :cond_miku_skip_clear\n\n"
            "    iget-object p2, p1, Lpy/p;->c:Landroidx/appcompat/widget/AppCompatTextView;\n\n"
            "    iget-object p1, p1, Lpy/p;->b:Landroidx/appcompat/widget/AppCompatTextView;\n\n"
            "    invoke-static {p2, p1}, Lapp/patches/ui/DialogRedesignHelper;->styleClearHistoryViews(Landroid/widget/TextView;Landroid/view/View;)V\n\n"
            "    :cond_miku_skip_clear\n"
            "    return-void\n"
            ".end method",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onViewCreated end in ClearHistoryDialog.smali")

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?"
            r"invoke-virtual \{v1, v2\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onCreateDialog Window anchor in ClearHistoryDialog.smali")

    return _inject_on_view_created_chrome(updated, "ClearHistoryDialog.smali") if updated != text or "getDialog()Landroid/app/Dialog;" not in text else None


def _inject_on_view_created_chrome(text: str, name: str) -> str:
    updated = text
    surface_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetSurface("
    if surface_marker not in updated:
        super_re = re.compile(
            r"(\.method public onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V[\s\S]*?"
            r"invoke-super \{p0, p1, p2\}, Landroidx/fragment/app/Fragment;->onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V)"
        )
        updated, n = super_re.subn(
            r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetSurface(Landroid/view/View;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError(f"Could not locate super.onViewCreated in {name}")

    marker = "# miku_ovc_sheet_chrome"
    if marker in updated:
        return updated
    ovc_re = re.compile(
        r"(\.method public onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V[\s\S]*?)(    return-void\r?\n\.end method)"
    )
    inject = (
        f"    {marker}\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;\n\n"
        "    move-result-object p1\n\n"
        "    if-eqz p1, :cond_miku_ovc_done\n\n"
        "    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;\n\n"
        "    move-result-object p1\n\n"
        "    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V\n\n"
        "    :cond_miku_ovc_done\n"
    )
    updated, n = ovc_re.subn(r"\g<1>" + inject + r"\g<2>", updated, count=1)
    if n == 0:
        raise RuntimeError(f"Could not locate onViewCreated end in {name}")
    return updated


def _transform_locale_dialog_v2(text: str) -> Optional[str]:
    base = _transform_locale_dialog(text)
    cur = base if base is not None else text
    updated = _inject_on_view_created_chrome(cur, "LocaleLanguageListDialog.smali")
    return updated if updated != text else None


def _transform_download_more_dialog_v2(text: str) -> Optional[str]:
    base = _transform_download_more_dialog(text)
    cur = base if base is not None else text
    updated = _inject_on_view_created_chrome(cur, "DownloadMoreDialog.smali")
    return updated if updated != text else None


def _transform_downloading_tips_dialog(text: str) -> Optional[str]:
    updated = text

    # 1. Neutralize showAd() (P0) so bottom tips sheet stays compact and instant
    p0_re = re.compile(r"\.method private final P0\(\)V[\s\S]*?\.end method")
    m_p0 = p0_re.search(updated)
    if m_p0 and "showAd" in m_p0.group(0):
        updated = p0_re.sub(".method private final P0()V\n    .locals 0\n\n    return-void\n.end method", updated, count=1)

    # 2. Apply clean OLED sheet chrome and wrap_content height on onCreateDialog
    dim_old = "const/high16 v2, 0x3f000000    # 0.5f"
    dim_new = "const v2, 0x3e8f5c29    # 0.28f"
    if dim_old in updated:
        updated = updated.replace(dim_old, dim_new, 1)

    height_old = "    invoke-direct {p0}, Lcom/transsnet/downloader/view/DownloadingTipsDialogFragment;->H0()I\n\n    move-result p1"
    height_new = "    const/4 p1, -0x1"
    if height_old in updated:
        updated = updated.replace(height_old, height_new, 1)

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?"
            r"invoke-virtual \{v1, v2\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onCreateDialog Window anchor in DownloadingTipsDialogFragment.smali")

    # 3. Attach press bounce & icon tint in Q0()
    tips_marker = "Lapp/patches/ui/DialogRedesignHelper;->styleDownloadingTipsViews("
    if tips_marker not in updated:
        q0_re = re.compile(
            r"(\.method private final Q0\(\)V[\s\S]*?)(    return-void\r?\n\.end method)"
        )
        inject_q0 = (
            "    iget-object v0, p0, Lcom/transsnet/downloader/view/DownloadingTipsDialogFragment;->d:Lpy/r;\n\n"
            "    if-eqz v0, :cond_miku_tips_done\n\n"
            "    iget-object v1, v0, Lpy/r;->f:Lcom/noober/background/view/BLTextView;\n\n"
            "    iget-object v2, v0, Lpy/r;->g:Lcom/noober/background/view/BLTextView;\n\n"
            "    iget-object v3, v0, Lpy/r;->d:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    iget-object v0, v0, Lpy/r;->e:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    invoke-static {v1, v2, v3, v0}, Lapp/patches/ui/DialogRedesignHelper;->styleDownloadingTipsViews("
            "Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/ImageView;)V\n\n"
            "    :cond_miku_tips_done\n"
        )
        updated, n = q0_re.subn(r"\g<1>" + inject_q0 + r"\g<2>", updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate Q0() end in DownloadingTipsDialogFragment.smali")

    # 4. Also clean BottomSheetDialog container on onViewCreated
    updated = _inject_on_view_created_chrome(updated, "DownloadingTipsDialogFragment.smali")
    return updated if updated != text else None


MODERN_DOWNLOAD_TASK_CONTROL_LAYOUT = """<?xml version="1.0" encoding="utf-8"?>
<FrameLayout xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="wrap_content">

    <androidx.constraintlayout.widget.ConstraintLayout
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:background="@drawable/bg_modern_bottom_sheet"
        android:clickable="true"
        android:focusable="true"
        android:paddingTop="10.0dp"
        android:paddingBottom="18.0dp">

        <View
            android:id="@id/divider"
            android:layout_width="32.0dp"
            android:layout_height="3.5dp"
            android:background="@drawable/bg_modern_sheet_handle"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="parent" />

        <TextView
            android:id="@id/tvResumeAll"
            style="@style/style_medium_text"
            android:layout_width="0.0dp"
            android:layout_height="48.0dp"
            android:layout_marginStart="16.0dp"
            android:layout_marginTop="14.0dp"
            android:layout_marginEnd="16.0dp"
            android:background="@drawable/bg_modern_sheet_option_card"
            android:clickable="true"
            android:drawablePadding="12.0dp"
            android:focusable="true"
            android:fontFamily="sans-serif-medium"
            android:gravity="center_vertical|start"
            android:includeFontPadding="false"
            android:paddingStart="18.0dp"
            android:paddingEnd="18.0dp"
            android:text="@string/download_resume_all"
            android:textColor="#fff2f2f7"
            android:textSize="15.0sp"
            app:drawableStartCompat="@drawable/ic_sheet_dl_resume"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toBottomOf="@id/divider" />

        <View
            android:id="@id/viewLine1"
            android:layout_width="0.0dp"
            android:layout_height="8.0dp"
            android:background="@android:color/transparent"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toBottomOf="@id/tvResumeAll" />

        <TextView
            android:id="@id/tvDownloadXXSizeAtOnce"
            style="@style/style_medium_text"
            android:layout_width="0.0dp"
            android:layout_height="48.0dp"
            android:layout_marginStart="16.0dp"
            android:layout_marginEnd="16.0dp"
            android:background="@drawable/bg_modern_sheet_option_card"
            android:clickable="true"
            android:drawablePadding="12.0dp"
            android:focusable="true"
            android:fontFamily="sans-serif-medium"
            android:gravity="center_vertical|start"
            android:includeFontPadding="false"
            android:paddingStart="18.0dp"
            android:paddingEnd="18.0dp"
            android:text="@string/download_pause_all"
            android:textColor="#fff2f2f7"
            android:textSize="15.0sp"
            app:drawableStartCompat="@drawable/ic_sheet_dl_pause"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toBottomOf="@id/viewLine1" />

        <View
            android:id="@id/viewBgPremium"
            android:layout_width="0.0dp"
            android:layout_height="0.0dp"
            android:visibility="gone"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="@id/tvDownloadXXSizeAtOnce" />

        <androidx.appcompat.widget.AppCompatImageView
            android:id="@id/ivPremium"
            android:layout_width="0.0dp"
            android:layout_height="0.0dp"
            android:src="@drawable/me_icon_premium_2"
            android:visibility="gone"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="@id/tvDownloadXXSizeAtOnce" />

        <TextView
            android:id="@id/tvPremium"
            android:layout_width="0.0dp"
            android:layout_height="0.0dp"
            android:text="@string/download_premium"
            android:textColor="#ff130f26"
            android:visibility="gone"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="@id/tvDownloadXXSizeAtOnce" />

        <View
            android:id="@id/viewLine2"
            android:layout_width="0.0dp"
            android:layout_height="8.0dp"
            android:background="@android:color/transparent"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toBottomOf="@id/tvDownloadXXSizeAtOnce" />

        <androidx.constraintlayout.widget.Group
            android:id="@id/groupPremium"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            app:constraint_referenced_ids="tvResumeAll,viewLine1,tvDownloadXXSizeAtOnce,viewLine2" />

        <TextView
            android:id="@id/tvBatteryPermission"
            style="@style/style_medium_text"
            android:layout_width="0.0dp"
            android:layout_height="48.0dp"
            android:layout_marginStart="16.0dp"
            android:layout_marginEnd="16.0dp"
            android:background="@drawable/bg_modern_sheet_option_card"
            android:clickable="true"
            android:drawablePadding="12.0dp"
            android:focusable="true"
            android:fontFamily="sans-serif-medium"
            android:gravity="center_vertical|start"
            android:includeFontPadding="false"
            android:paddingStart="18.0dp"
            android:paddingEnd="18.0dp"
            android:text="@string/download_in_background"
            android:textColor="#fff2f2f7"
            android:textSize="15.0sp"
            app:drawableStartCompat="@drawable/ic_sheet_dl_background"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toBottomOf="@id/viewLine2"
            app:layout_goneMarginTop="14.0dp" />

        <View
            android:id="@id/viewLine3"
            android:layout_width="0.0dp"
            android:layout_height="8.0dp"
            android:background="@android:color/transparent"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toBottomOf="@id/tvBatteryPermission" />

        <androidx.constraintlayout.widget.Group
            android:id="@id/groupBatteryPermission"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            app:constraint_referenced_ids="tvBatteryPermission,viewLine3" />

        <TextView
            android:id="@id/tvCancel"
            style="@style/style_medium_text"
            android:layout_width="0.0dp"
            android:layout_height="48.0dp"
            android:layout_marginStart="16.0dp"
            android:layout_marginTop="4.0dp"
            android:layout_marginEnd="16.0dp"
            android:background="@drawable/bg_modern_pill_secondary"
            android:clickable="true"
            android:focusable="true"
            android:gravity="center"
            android:includeFontPadding="false"
            android:text="@string/download_cancel"
            android:textColor="#ffd8d8df"
            android:textSize="14.5sp"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toBottomOf="@id/viewLine3"
            app:layout_goneMarginTop="4.0dp" />
    </androidx.constraintlayout.widget.ConstraintLayout>
</FrameLayout>
"""


def _transform_request_authorization_dialog(text: str) -> Optional[str]:
    updated = text
    dim_old = "const/high16 v2, 0x3f000000    # 0.5f"
    dim_new = "const v2, 0x3e8f5c29    # 0.28f"
    if dim_old in updated:
        updated = updated.replace(dim_old, dim_new, 1)

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?"
            r"invoke-virtual \{v1, v2\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onCreateDialog Window anchor in RequestAuthorizationDialog.smali")

    bounce_marker = "Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce("
    if bounce_marker not in updated:
        p0_re = re.compile(
            r"(\.method private final p0\(Landroid/view/View;\)V[\s\S]*?)(    return-void\r?\n\.end method)"
        )
        inject = (
            "    iget-object p1, p0, Lcom/transsnet/downloader/dialog/RequestAuthorizationDialog;->e:Lpy/n;\n\n"
            "    if-eqz p1, :cond_miku_auth_bounce\n\n"
            "    iget-object v0, p1, Lpy/n;->b:Landroid/view/View;\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
            "    iget-object p1, p1, Lpy/n;->c:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
            "    :cond_miku_auth_bounce\n"
        )
        updated, n = p0_re.subn(r"\g<1>" + inject + r"\g<2>", updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate p0(View) end in RequestAuthorizationDialog.smali")

    updated = _inject_on_view_created_chrome(updated, "RequestAuthorizationDialog.smali")
    return updated if updated != text else None


def _transform_download_task_control_manager_dialog(text: str) -> Optional[str]:
    updated = text
    dim_old = "const/high16 v0, 0x3f000000    # 0.5f"
    dim_new = "const v0, 0x3e8f5c29    # 0.28f"
    if dim_old in updated:
        updated = updated.replace(dim_old, dim_new, 1)

    if ".method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;" not in updated:
        ovc_anchor = ".method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V"
        if ovc_anchor not in updated:
            raise RuntimeError("Could not locate onViewCreated anchor in DownloadTaskControlManagerDialog.smali")
        bottom_sheet_methods = (
            ".method public onCreate(Landroid/os/Bundle;)V\n"
            "    .locals 1\n\n"
            "    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V\n\n"
            "    const/4 p1, 0x0\n\n"
            "    sget v0, Lcom/transsion/baseui/R$style;->BottomDialogTheme:I\n\n"
            "    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/DialogFragment;->setStyle(II)V\n\n"
            "    return-void\n"
            ".end method\n\n"
            ".method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;\n"
            "    .locals 4\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;\n\n"
            "    move-result-object p1\n\n"
            '    const-string v0, "requireContext(...)"\n\n'
            "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->g(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    new-instance v0, Lcom/google/android/material/bottomsheet/c;\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getTheme()I\n\n"
            "    move-result v1\n\n"
            "    invoke-direct {v0, p1, v1}, Lcom/google/android/material/bottomsheet/c;-><init>(Landroid/content/Context;I)V\n\n"
            "    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;\n\n"
            "    move-result-object v1\n\n"
            "    if-eqz v1, :cond_miku_ctrl_win\n\n"
            "    sget v2, Lcom/transsion/baseui/R$style;->BaseBottomDialogAnimation:I\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setWindowAnimations(I)V\n\n"
            "    const/16 v2, 0x50\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V\n\n"
            "    const v2, 0x3e8f5c29    # 0.28f\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V\n\n"
            "    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;\n\n"
            "    move-result-object v2\n\n"
            "    if-nez v2, :cond_miku_ctrl_attrs\n\n"
            "    new-instance v2, Landroid/view/WindowManager$LayoutParams;\n\n"
            "    invoke-direct {v2}, Landroid/view/WindowManager$LayoutParams;-><init>()V\n\n"
            "    :cond_miku_ctrl_attrs\n"
            "    sget-object v3, Lcom/transsion/baseui/util/a;->a:Lcom/transsion/baseui/util/a;\n\n"
            "    invoke-virtual {v3, p1}, Lcom/transsion/baseui/util/a;->b(Landroid/content/Context;)I\n\n"
            "    move-result p1\n\n"
            "    iput p1, v2, Landroid/view/WindowManager$LayoutParams;->width:I\n\n"
            "    const/4 p1, 0x0\n\n"
            "    invoke-virtual {v1, p1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V\n\n"
            "    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V\n\n"
            "    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V\n\n"
            "    :cond_miku_ctrl_win\n"
            "    return-object v0\n"
            ".end method\n\n"
        )
        updated = updated.replace(ovc_anchor, bottom_sheet_methods + ovc_anchor, 1)

    surface_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetSurface("
    if surface_marker not in updated:
        super_re = re.compile(
            r"(\.method public onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V[\s\S]*?"
            r"invoke-super \{p0, p1, p2\}, Landroidx/fragment/app/Fragment;->onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V)"
        )
        updated, n = super_re.subn(
            r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetSurface(Landroid/view/View;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate super.onViewCreated in DownloadTaskControlManagerDialog.smali")

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V[\s\S]*?"
            r"invoke-virtual \{p2, v0, v1\}, Landroid/view/Window;->setLayout\(II\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {p2}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate setLayout in DownloadTaskControlManagerDialog.smali")

    style_marker = "Lapp/patches/ui/DialogRedesignHelper;->styleTaskControlButtons("
    if style_marker not in updated:
        t0_re = re.compile(
            r"(\.method private final t0\(\)V[\s\S]*?)(    return-void\r?\n\.end method)"
        )
        inject = (
            "    iget-object v0, p0, Lcom/transsnet/downloader/dialog/DownloadTaskControlManagerDialog;->e:Lpy/l;\n\n"
            "    if-eqz v0, :cond_miku_ctrl_bounce\n\n"
            "    iget-object v1, v0, Lpy/l;->i:Landroid/widget/TextView;\n\n"
            "    iget-object v2, v0, Lpy/l;->e:Landroid/widget/TextView;\n\n"
            "    invoke-static {v1, v2}, Lapp/patches/ui/DialogRedesignHelper;->styleTaskControlButtons(Landroid/widget/TextView;Landroid/widget/TextView;)V\n\n"
            "    iget-object v1, v0, Lpy/l;->f:Landroid/widget/TextView;\n\n"
            "    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
            "    iget-object v1, v0, Lpy/l;->g:Landroid/widget/TextView;\n\n"
            '    const-string v2, "ic_sheet_dl_pause"\n\n'
            "    invoke-static {v1, v2}, Lapp/patches/ui/DialogRedesignHelper;->bindSheetActionIcon(Landroid/widget/TextView;Ljava/lang/String;)V\n\n"
            "    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
            "    :cond_miku_ctrl_bounce\n"
        )
        updated, n = t0_re.subn(r"\g<1>" + inject + r"\g<2>", updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate t0() end in DownloadTaskControlManagerDialog.smali")

    return updated if updated != text else None


def _transform_download_bottom_analyze_dialog(text: str) -> Optional[str]:
    updated = text
    dim_old = "const/high16 v2, 0x3f000000    # 0.5f"
    dim_new = "const v2, 0x3e8f5c29    # 0.28f"
    if dim_old in updated:
        updated = updated.replace(dim_old, dim_new, 1)

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?"
            r"invoke-virtual \{v1, v2\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onCreateDialog Window anchor in DownloadBottomAnalyzeFragment.smali")

    updated = _inject_on_view_created_chrome(updated, "DownloadBottomAnalyzeFragment.smali")
    return updated if updated != text else None


def _transform_download_analysing_fragment(text: str) -> Optional[str]:
    marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetSurface("
    if marker in text:
        return None
    ovc_re = re.compile(
        r"(\.method public onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V[\s\S]*?"
        r"invoke-super \{p0, p1, p2\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V)"
    )
    updated, n = ovc_re.subn(
        r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetSurface(Landroid/view/View;)V",
        text,
        count=1,
    )
    if n == 0:
        return None
    return updated


def _transform_state_view(text: str) -> Optional[str]:
    marker = "Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce("
    if marker in text:
        return None
    init_re = re.compile(
        r"(\.method public constructor <init>\(Landroid/content/Context;Landroid/util/AttributeSet;I\)V\r?\n    \.locals )\d+"
        r"([\s\S]*?invoke-virtual \{p0, p1, p2\}, Lcom/tn/lib/view/StateView;->b\(Landroid/content/Context;Landroid/util/AttributeSet;\)V)"
        r"([\s\S]*?\r?\n    return-void\r?\n\.end method)"
    )
    match = init_re.search(text)
    if not match:
        raise RuntimeError("Could not locate constructor in StateView.smali")
    inject = (
        "\n\n    iget-object v0, p0, Lcom/tn/lib/view/StateView;->a:Lth/b;\n\n"
        "    if-eqz v0, :cond_miku_sv_done\n\n"
        "    iget-object v0, v0, Lth/b;->f:Landroid/widget/TextView;\n\n"
        "    if-eqz v0, :cond_miku_sv_done\n\n"
        "    const v1, -0xd0d05\n\n"
        "    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V\n\n"
        "    invoke-static {v0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
        "    :cond_miku_sv_done"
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


def _transform_download_save_dialog(text: str) -> Optional[str]:
    updated = text

    height_old = (
        "    invoke-direct {p0}, Lcom/transsnet/downloader/dialog/DownloadReDetectorSaveDialog;->x0()I\n\n"
        "    move-result v2\n\n"
        "    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I"
    )
    height_new = (
        "    const/4 v2, -0x2\n\n"
        "    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I"
    )
    if height_old in updated:
        updated = updated.replace(height_old, height_new, 1)

    dim_old = "const/high16 v1, 0x3f000000    # 0.5f"
    dim_new = "const v1, 0x3e8f5c29    # 0.28f"
    if dim_old in updated:
        updated = updated.replace(dim_old, dim_new, 1)

    chrome_marker = "Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome("
    if chrome_marker not in updated:
        win_re = re.compile(
            r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?"
            r"invoke-virtual \{p1, v1\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V)"
        )
        updated, n = win_re.subn(
            r"\g<1>\n\n    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V",
            updated,
            count=1,
        )
        if n == 0:
            raise RuntimeError("Could not locate onCreateDialog Window anchor in DownloadReDetectorSaveDialog.smali")

    bounce_marker = "Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce("
    if bounce_marker not in updated:
        listener_re = re.compile(
            r"(\.method public final initListener\(\)V[\s\S]*?)(    return-void\r?\n\.end method)"
        )
        inject = (
            "    iget-object v0, p0, Lcom/transsnet/downloader/dialog/DownloadReDetectorSaveDialog;->c:Lpy/c0;\n\n"
            "    if-eqz v0, :cond_miku_save_bounce\n\n"
            "    iget-object v0, v0, Lpy/c0;->b:Lpy/z0;\n\n"
            "    if-eqz v0, :cond_miku_save_bounce\n\n"
            "    iget-object v1, v0, Lpy/z0;->h:Landroidx/appcompat/widget/AppCompatTextView;\n\n"
            "    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
            "    iget-object v1, v0, Lpy/z0;->c:Landroid/widget/ImageView;\n\n"
            "    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
            "    iget-object v0, v0, Lpy/z0;->d:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    invoke-static {v0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
            "    :cond_miku_save_bounce\n"
        )
        updated, n = listener_re.subn(r"\g<1>" + inject + r"\g<2>", updated, count=1)
        if n == 0:
            raise RuntimeError("Could not locate initListener() end in DownloadReDetectorSaveDialog.smali")

    updated = _inject_on_view_created_chrome(updated, "DownloadReDetectorSaveDialog.smali")
    return updated if updated != text else None


def _transform_save_album_adapter(text: str) -> Optional[str]:
    marker = "# miku_save_album_option_style"
    if marker in text:
        return None
    method_re = re.compile(
        r"\.method private final A\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z\)V[\s\S]*?\.end method"
    )
    if not method_re.search(text):
        raise RuntimeError("Could not locate A(BaseViewHolder, Z) in adapter/o.smali")
    replacement = (
        ".method private final A(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V\n"
        "    .locals 1\n\n"
        f"    {marker}\n"
        "    sget v0, Lcom/transsnet/downloader/R$id;->iv_album_check:I\n\n"
        "    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Landroid/widget/ImageView;\n\n"
        "    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setSelected(Z)V\n\n"
        "    sget v0, Lcom/transsnet/downloader/R$id;->v_phone_storage_album_bg:I\n\n"
        "    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object p1\n\n"
        "    invoke-virtual {p1, p2}, Landroid/view/View;->setSelected(Z)V\n\n"
        "    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
        "    return-void\n"
        ".end method"
    )
    return method_re.sub(replacement, text, count=1)


def _transform_save_sdcard_adapter(text: str) -> Optional[str]:
    marker = "# miku_save_sdcard_option_style"
    if marker in text:
        return None
    method_re = re.compile(
        r"\.method private final A\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z\)V[\s\S]*?\.end method"
    )
    if not method_re.search(text):
        raise RuntimeError("Could not locate A(BaseViewHolder, Z) in adapter/q.smali")
    replacement = (
        ".method private final A(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V\n"
        "    .locals 1\n\n"
        f"    {marker}\n"
        "    sget v0, Lcom/transsnet/downloader/R$id;->iv_sdcard_check:I\n\n"
        "    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Landroid/widget/ImageView;\n\n"
        "    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setSelected(Z)V\n\n"
        "    sget v0, Lcom/transsnet/downloader/R$id;->v_sd_bg:I\n\n"
        "    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object p1\n\n"
        "    invoke-virtual {p1, p2}, Landroid/view/View;->setSelected(Z)V\n\n"
        "    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V\n\n"
        "    return-void\n"
        ".end method"
    )
    return method_re.sub(replacement, text, count=1)


def _transform_downloading_adapter_g(text: str) -> Optional[str]:
    marker = "# miku_single_real_speed"
    if marker in text:
        return None
    method_re = re.compile(
        r"\.method private final C\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;"
        r"Lcom/transsion/baselib/db/download/DownloadBean;Z\)V[\s\S]*?\.end method"
    )
    if not method_re.search(text):
        raise RuntimeError("Could not locate C(BaseViewHolder, DownloadBean, Z) in ly/g.smali")
    replacement = (
        ".method private final C(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;"
        "Lcom/transsion/baselib/db/download/DownloadBean;Z)V\n"
        "    .locals 0\n\n"
        f"    {marker}\n"
        "    sget p2, Lcom/transsnet/downloader/R$id;->speedLimitContainer:I\n\n"
        "    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object p2\n\n"
        "    const/16 p3, 0x8\n\n"
        "    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V\n\n"
        "    sget p2, Lcom/transsnet/downloader/R$id;->tvSpeedLimitSpeed:I\n\n"
        "    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object p1\n\n"
        "    check-cast p1, Landroid/widget/TextView;\n\n"
        '    const-string p2, ""\n\n'
        "    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V\n\n"
        "    return-void\n"
        ".end method"
    )
    return method_re.sub(replacement, text, count=1)


def _patch_strings_xml(res_dir: Path, *, verbose: bool) -> int:
    if not res_dir.is_dir():
        return 0
    new_tip_en = "Allow background activity so your downloads finish smoothly even when switching apps or locking your screen."
    new_tip_hi = "बैकग्राउंड गतिविधि की अनुमति दें ताकि ऐप्स बदलते या स्क्रीन लॉक करते समय भी आपके डाउनलोड सुचारू रूप से पूरे हों।"
    pattern = re.compile(
        r'(<string name="request_authorization_tips">)[^<]*(</string>)'
    )
    updated_files = 0
    for spath in res_dir.rglob("strings.xml"):
        if "values" not in spath.parent.name:
            continue
        tip = new_tip_hi if spath.parent.name == "values-hi" else new_tip_en
        orig = spath.read_text(encoding="utf-8", errors="ignore")
        new = pattern.sub(rf"\g<1>{tip}\g<2>", orig)
        if new != orig:
            spath.write_text(new, encoding="utf-8")
            updated_files += 1
    if verbose and updated_files:
        print(f"    [OK] Rewrote request_authorization_tips in {updated_files} strings.xml files")
    return updated_files


def _patch_styles_xml(styles_path: Path, *, verbose: bool) -> bool:
    if not styles_path.is_file():
        return False
    original = styles_path.read_text(encoding="utf-8", errors="ignore")
    updated = original

    for style_name in ("BottomDialogTheme", "DownloadBottomDialogTheme"):
        block_re = re.compile(
            rf'(<style name="{style_name}"[\s\S]*?</style>)'
        )
        match = block_re.search(updated)
        if match:
            block = match.group(1)
            new_block = block.replace(
                '<item name="android:windowFullscreen">true</item>',
                '<item name="android:windowFullscreen">false</item>',
            ).replace(
                '<item name="android:windowTranslucentStatus">true</item>',
                '<item name="android:windowTranslucentStatus">false</item>',
            ).replace(
                '<item name="android:windowTranslucentNavigation">true</item>',
                '<item name="android:windowTranslucentNavigation">false</item>',
            ).replace(
                '<item name="android:backgroundDimAmount">0.5</item>',
                '<item name="android:backgroundDimAmount">0.28</item>',
            )
            if new_block != block:
                updated = updated[: match.start()] + new_block + updated[match.end() :]

    if updated == original:
        return False
    styles_path.write_text(updated, encoding="utf-8")
    if verbose:
        print("    [OK] Updated BottomDialogTheme & DownloadBottomDialogTheme (styles.xml)")
    return True


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    res_dir = root / "res"
    for styles_rel in ("values/styles.xml", "values-v35/styles.xml"):
        if _patch_styles_xml(res_dir / styles_rel, verbose=verbose):
            patched += 1
    patched += _patch_strings_xml(res_dir, verbose=verbose)
    if _write_res_override(
        res_dir / "layout" / "dialog_download_more.xml",
        MODERN_DOWNLOAD_MORE_LAYOUT,
        verbose=verbose,
        tag="Redesigned DownloadMoreDialog sheet",
    ):
        patched += 1
    if _write_res_override(
        res_dir / "layout" / "dialog_download_task_control_manager_layout.xml",
        MODERN_DOWNLOAD_TASK_CONTROL_LAYOUT,
        verbose=verbose,
        tag="Redesigned DownloadTaskControlManagerDialog sheet",
    ):
        patched += 1
    if _write_res_override(
        res_dir / "drawable" / "libui_common_dialog_bg.xml",
        MODERN_COMMON_DIALOG_BG,
        verbose=verbose,
        tag="Minimal OLED common dialog card",
    ):
        patched += 1
    if _write_res_override(
        res_dir / "drawable" / "libui_common_bottom_dialog_bg.xml",
        MODERN_COMMON_BOTTOM_DIALOG_BG,
        verbose=verbose,
        tag="Minimal OLED common bottom sheet",
    ):
        patched += 1
    if _write_res_override(
        res_dir / "drawable" / "bg_shape_confirm_dialog_btn.xml",
        MODERN_CONFIRM_BTN_BG,
        verbose=verbose,
        tag="Minimal pill confirm dialog button",
    ):
        patched += 1

    smali_targets = [
        ("vw/a.smali", _transform_locale_bean, "Expose LocaleLanguage selected state"),
        ("com/transsion/usercenter/setting/adapter/a.smali", _transform_locale_auto_adapter, "Style Auto language option"),
        ("com/transsion/usercenter/setting/adapter/c.smali", _transform_locale_item_adapter, "Style Locale language option"),
        ("com/transsion/usercenter/setting/dialog/LocaleLanguageListDialog.smali", _transform_locale_dialog_v2, "Attach press bounce & OLED sheet chrome to LocaleLanguageListDialog"),
        ("com/transsnet/downloader/dialog/DownloadConfirmDialog.smali", _transform_download_confirm_dialog, "Attach press bounce to DownloadConfirmDialog pills"),
        ("com/transsnet/downloader/dialog/DownloadMoreDialog.smali", _transform_download_more_dialog_v2, "Attach press bounce & OLED sheet chrome to DownloadMoreDialog"),
        ("com/transsnet/downloader/dialog/l.smali", _transform_download_more_adapter, "Style DownloadMoreDialog rows cleanly"),
        ("com/transsnet/downloader/dialog/ClearHistoryDialog.smali", _transform_clear_history_dialog, "Style ClearHistoryDialog danger row & OLED chrome"),
        ("com/transsnet/downloader/view/DownloadingTipsDialogFragment.smali", _transform_downloading_tips_dialog, "Compact OLED sheet chrome & bounce for DownloadingTipsDialogFragment"),
        ("com/transsnet/downloader/dialog/RequestAuthorizationDialog.smali", _transform_request_authorization_dialog, "Retheme RequestAuthorizationDialog OLED sheet & CTA bounce"),
        ("com/transsnet/downloader/dialog/DownloadTaskControlManagerDialog.smali", _transform_download_task_control_manager_dialog, "Unify DownloadTaskControlManagerDialog sheet & capsule bounce"),
        ("com/transsnet/downloader/fragment/DownloadBottomAnalyzeFragment.smali", _transform_download_bottom_analyze_dialog, "Sync OLED sheet surface & chrome on DownloadBottomAnalyzeFragment"),
        ("com/transsnet/downloader/fragment/DownloadReDetectorAnalysingFragment.smali", _transform_download_analysing_fragment, "Sync OLED sheet surface on DownloadReDetectorAnalysingFragment"),
        ("com/transsnet/downloader/dialog/DownloadReDetectorSaveDialog.smali", _transform_download_save_dialog, "Redesign Save-to bottom sheet wrap height, OLED chrome & bounce"),
        ("com/transsnet/downloader/adapter/o.smali", _transform_save_album_adapter, "Highlight selected My Album/Gallery capsule pill & attach bounce"),
        ("com/transsnet/downloader/adapter/q.smali", _transform_save_sdcard_adapter, "Highlight selected SD card card & attach bounce"),
        ("com/tn/lib/view/StateView.smali", _transform_state_view, "Attach press bounce & contrast to StateView retry/empty pill"),
        ("ly/g.smali", _transform_downloading_adapter_g, "Hide synthetic VIP boost speed so only single real speed displays"),
    ]

    for rel_path, fn, tag in smali_targets:
        target = _find_smali(root, rel_path)
        if target is not None and _patch_file(target, fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(
            "  -> Minimal OLED Dialogs & Smooth Sheets Redesign applied "
            f"({patched} files updated)"
        )
    return patched > 0
