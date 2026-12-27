"""Smali hooks fixing Miku Download sheet latency, instant season rendering,
4-worker H5 resolution with backoff, in-place quality switching, dynamic per-season+language
quality tabs, disabled partial-availability rows, accurate Select All & Download counts,
cancellation, and non-blank error UI.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable


def _find_smali(root: Path, rel_path: str) -> Path:
    candidates = sorted(
        root.glob("smali*"),
        key=lambda p: (
            0 if p.name == "smali" else 1,
            int(p.name.replace("smali_classes", ""))
            if p.name.startswith("smali_classes") and p.name[13:].isdigit()
            else 999,
        ),
    )
    for d in candidates:
        p = d / rel_path
        if p.is_file():
            return p
    raise FileNotFoundError(f"Could not find {rel_path} under {root}/smali*")


def _patch_file(path: Path, transform: Callable[[str], str], verbose: bool, tag: str) -> bool:
    orig = path.read_text(encoding="utf-8")
    updated = transform(orig)
    if updated == orig:
        return False
    path.write_text(updated, encoding="utf-8")
    if verbose:
        print(f"    [dl_fix] {tag} ({path.name})")
    return True


def _sub_regex(text: str, pattern: str, repl: str, label: str, count: int = 1) -> str:
    new_text, n = re.subn(pattern, repl, text, count=count)
    if n == 0:
        raise RuntimeError(f"Download sheet hook anchor not found: {label}")
    return new_text


def _replace_method(text: str, method_sig_prefix: str, replacement: str) -> str:
    start = text.find(method_sig_prefix)
    if start < 0:
        raise RuntimeError(f"Method not found: {method_sig_prefix}")
    end = text.find(".end method", start)
    if end < 0:
        raise RuntimeError(f"Missing .end method for: {method_sig_prefix}")
    end += len(".end method")
    return text[:start] + replacement + text[end:]


def _transform_resolution_tab_view(s: str) -> str:
    if "setResolutionTabsSilent" in s:
        return s
    silent_method = (
        ".method public final setResolutionTabsSilent(Ljava/util/List;I)V\n"
        "    .locals 2\n"
        "    .annotation system Ldalvik/annotation/Signature;\n"
        "        value = {\n"
        '            "(",\n'
        '            "Ljava/util/List<",\n'
        '            "Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;",\n'
        '            ">;I)V"\n'
        "        }\n"
        "    .end annotation\n\n"
        '    const-string v0, "data"\n\n'
        "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->b:Lpy/y0;\n\n"
        "    iget-object v0, v0, Lpy/y0;->h:Landroidx/recyclerview/widget/RecyclerView;\n\n"
        '    const-string v1, "qualityRecyclerView"\n\n'
        "    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->g(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        "    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_silent_show\n\n"
        "    invoke-static {v0}, Ljg/c;->g(Landroid/view/View;)V\n\n"
        "    goto :goto_silent_line\n\n"
        "    :cond_silent_show\n"
        "    invoke-static {v0}, Ljg/c;->k(Landroid/view/View;)V\n\n"
        "    :goto_silent_line\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->b:Lpy/y0;\n\n"
        "    iget-object v0, v0, Lpy/y0;->k:Landroid/view/View;\n\n"
        '    const-string v1, "vLine"\n\n'
        "    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->g(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        "    invoke-static {v0}, Ljg/c;->g(Landroid/view/View;)V\n\n"
        "    iput p2, p0, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->i:I\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->d:Lcom/transsnet/downloader/adapter/r;\n\n"
        "    if-eqz v0, :cond_silent_done\n\n"
        "    check-cast p1, Ljava/util/Collection;\n\n"
        "    invoke-virtual {v0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1(Ljava/util/Collection;)V\n\n"
        "    :cond_silent_done\n"
        "    return-void\n"
        ".end method\n\n"
    )
    return _sub_regex(
        s,
        r"(\.method public final setResolutionContentData\(Ljava/util/List;I\)V)",
        silent_method + r"\g<1>",
        label="DownloadResolutionTabView add setResolutionTabsSilent",
    )


def _transform_vm(s: str) -> str:
    if "DownloadSheetController;->trackVmJob" in s:
        return s
    s = _sub_regex(
        s,
        r"(\.method public final j\([^\)]+\)V[\s\S]*?invoke-static/range \{p1 \.\. p6\}, Lkotlinx/coroutines/i;->d\([^\)]+\)Lkotlinx/coroutines/t1;\s+)(return-void)",
        r'\g<1>move-result-object v0\n\n    const-string v1, "list"\n\n    invoke-static {v1, v0}, Lapp/patches/downloader/DownloadSheetController;->trackVmJob(Ljava/lang/String;Lkotlinx/coroutines/t1;)V\n\n    \g<2>',
        label="ViewModel j trackVmJob",
    )
    s = _sub_regex(
        s,
        r"(\.method public final t\(Ljava/lang/String;\)V[\s\S]*?invoke-static/range \{v1 \.\. v6\}, Lkotlinx/coroutines/i;->d\([^\)]+\)Lkotlinx/coroutines/t1;\s+)(return-void)",
        r'\g<1>move-result-object v0\n\n    const-string v1, "dub"\n\n    invoke-static {v1, v0}, Lapp/patches/downloader/DownloadSheetController;->trackVmJob(Ljava/lang/String;Lkotlinx/coroutines/t1;)V\n\n    \g<2>',
        label="ViewModel t trackVmJob",
    )
    return _sub_regex(
        s,
        r"(\.method public final u\(Ljava/lang/String;\)V[\s\S]*?invoke-static/range \{v1 \.\. v6\}, Lkotlinx/coroutines/i;->d\([^\)]+\)Lkotlinx/coroutines/t1;\s+)(return-void)",
        r'\g<1>move-result-object v0\n\n    const-string v1, "season"\n\n    invoke-static {v1, v0}, Lapp/patches/downloader/DownloadSheetController;->trackVmJob(Ljava/lang/String;Lkotlinx/coroutines/t1;)V\n\n    \g<2>',
        label="ViewModel u trackVmJob",
    )


def _transform_vm_simple_flow_gen_guard(cls_tail: str, op_label: str) -> Callable[[str], str]:
    cls_desc = f"Lcom/transsnet/downloader/viewmodel/{cls_tail};"

    def _fn(s: str) -> str:
        if "->mGen:J" in s:
            return s
        s = _sub_regex(
            s,
            r"(\.field label:I\s+)",
            r"\g<1>.field private mGen:J\n\n",
            label=f"{cls_tail} add mGen field",
        )
        s = _sub_regex(
            s,
            r"(\.method public final invokeSuspend\(Ljava/lang/Object;\)Ljava/lang/Object;\s+)\.locals (\d+)",
            lambda m: f"{m.group(1)}.locals {max(int(m.group(2)) + 4, 11)}",
            label=f"{cls_tail} bump locals",
        )
        s = _sub_regex(
            s,
            r"(:cond_3\s+invoke-static \{p1\}, Lkotlin/ResultKt;->b\(Ljava/lang/Object;\)V\s+)",
            rf"\g<1>invoke-static {{}}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J\n\n    move-result-wide v7\n\n    iput-wide v7, p0, {cls_desc}->mGen:J\n\n    ",
            label=f"{cls_tail} capture mGen",
        )
        return _sub_regex(
            s,
            r"(invoke-interface \{v1, p1, p0\}, Lkotlinx/coroutines/flow/c;->emit\(Ljava/lang/Object;Lkotlin/coroutines/Continuation;\)Ljava/lang/Object;)",
            rf"iget-wide v7, p0, {cls_desc}->mGen:J\n\n"
            r"    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J\n\n"
            r"    move-result-wide v9\n\n"
            r"    cmp-long v7, v7, v9\n\n"
            r"    if-eqz v7, :cond_emit_gen_ok\n\n"
            rf'    const-string v7, "STALE_FLOW_{op_label}"' "\n\n"
            r'    const-string v8, "dropped"' "\n\n"
            r"    invoke-static {v7, v9, v10, v8}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V\n\n"
            r"    goto :goto_2\n\n"
            r"    :cond_emit_gen_ok\n"
            r"    \g<1>",
            label=f"{cls_tail} check mGen before emit",
        )

    return _fn


def _transform_vm_download_list_gen_guard(s: str) -> str:
    cls_desc = "Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;"
    if "->mGen:J" in s:
        return s
    s = _sub_regex(
        s,
        r"(\.field label:I\s+)",
        r"\g<1>.field private mGen:J\n\n",
        label="getDownloadList add mGen field",
    )
    s = _sub_regex(
        s,
        r"(:cond_3\s+invoke-static/range \{p1 \.\. p1\}, Lkotlin/ResultKt;->b\(Ljava/lang/Object;\)V\s+)",
        rf"\g<1>invoke-static {{}}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J\n\n    move-result-wide v3\n\n    iput-wide v3, v15, {cls_desc}->mGen:J\n\n    ",
        label="getDownloadList capture mGen",
    )
    return _sub_regex(
        s,
        r"(:cond_5\s+move-object/from16 v3, p0\s+invoke-virtual \{v0\}, Lcom/tn/lib/net/bean/BaseDto;->getData\(\)Ljava/lang/Object;\s+move-result-object v0\s+)",
        rf"\g<1>iget-wide v6, v3, {cls_desc}->mGen:J\n\n"
        r"    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J\n\n"
        r"    move-result-wide v8\n\n"
        r"    cmp-long v6, v6, v8\n\n"
        r"    if-eqz v6, :cond_dl_emit_gen_ok\n\n"
        r"    goto :goto_2\n\n"
        r"    :cond_dl_emit_gen_ok\n    ",
        label="getDownloadList guard stale emit",
    )


def _transform_episode_adapter(s: str) -> str:
    if "DownloadSheetController;->bindEpisodeRowState" not in s:
        s = _sub_regex(
            s,
            r"(\.method protected D1\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;\)V\s+\.locals )6(\s+)",
            r"\g<1>7\g<2>move-object v6, p1\n\n    ",
            label="adapter g.D1 preserve holder v6",
        )
        s = _sub_regex(
            s,
            r"(invoke-direct \{p0, p2\}, Lcom/transsnet/downloader/adapter/g;->I1\(Lcom/transsion/baselib/db/download/DownloadBean;\)V\s+)(return-void)",
            r"\g<1>invoke-static {p0, v6, p2}, Lapp/patches/downloader/DownloadSheetController;->bindEpisodeRowState(Lcom/transsnet/downloader/adapter/g;Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V\n\n    \g<2>",
            label="adapter g.D1 bindEpisodeRowState",
        )
    if "ROW_TAP" not in s:
        s = _sub_regex(
            s,
            r"(\.method private static final E1\(Lcom/transsnet/downloader/adapter/g;Landroidx/appcompat/widget/AppCompatImageView;Lcom/transsion/baselib/db/download/DownloadBean;Landroid/view/View;\)V\s+\.locals \d+\s+invoke-virtual \{p0\}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->h0\(\)Lr6/f;\s+move-result-object p3\s+invoke-virtual \{p3\}, Lr6/f;->r\(\)Z\s+move-result p3\s+)(if-eqz p3, :cond_0)",
            r'\g<1>const-string v0, "ROW_TAP"' "\n\n"
            "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z\n\n"
            "    move-result v2\n\n"
            "    invoke-static {v0, v1, p3, v2}, Lapp/patches/downloader/DownloadDiagLog;->logUiAction(Ljava/lang/String;IIZ)V\n\n"
            r"    \g<2>",
            label="adapter g.E1 log ROW_TAP",
        )
    if "DownloadSheetController;->isEpisodeSelectable" not in s:
        s = _sub_regex(
            s,
            r"(:cond_0\s+invoke-virtual \{p1\}, Landroid/view/View;->isSelected\(\)Z)",
            ":cond_0\n    invoke-static {p0, p2}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z\n\n"
            "    move-result p3\n\n"
            "    if-nez p3, :cond_e1_selectable\n\n"
            "    return-void\n\n"
            "    :cond_e1_selectable\n"
            "    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z",
            label="adapter g.E1 block non-selectable episodes",
        )
    if "ROW_TOGGLED" not in s:
        s = _sub_regex(
            s,
            r"(\.method private final M1\(Landroidx/appcompat/widget/AppCompatImageView;Lcom/transsion/baselib/db/download/DownloadBean;\)V\s+\.locals )1(\s+)",
            r"\g<1>4\g<2>",
            label="adapter g.M1 bump locals",
        )
        s = _sub_regex(
            s,
            r"(invoke-direct \{p0, p2\}, Lcom/transsnet/downloader/adapter/g;->J1\(Lcom/transsion/baselib/db/download/DownloadBean;\)V\s+)(return-void)",
            r'\g<1>const-string v0, "ROW_TOGGLED"' "\n\n"
            "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I\n\n"
            "    move-result v1\n\n"
            "    iget-object v2, p0, Lcom/transsnet/downloader/adapter/g;->N:Ljava/util/concurrent/CopyOnWriteArrayList;\n\n"
            "    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I\n\n"
            "    move-result v2\n\n"
            "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->isCheck()Z\n\n"
            "    move-result v3\n\n"
            "    invoke-static {v0, v1, v2, v3}, Lapp/patches/downloader/DownloadDiagLog;->logUiAction(Ljava/lang/String;IIZ)V\n\n"
            r"    \g<2>",
            label="adapter g.M1 log ROW_TOGGLED",
        )
    return s


def _transform_group_fragment(s: str) -> str:
    if "DownloadSheetController;->selectAllInPlace" in s:
        return s

    attach_method = (
        ".method public final attachUnifiedSession()V\n"
        "    .locals 10\n\n"
        "    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_attach_go\n\n"
        "    return-void\n\n"
        "    :cond_attach_go\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->v:Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    const/4 v9, 0x0\n\n"
        "    if-eqz v0, :cond_attach_api0\n\n"
        "    invoke-static {v0}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->e(Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;)Lqy/a;\n\n"
        "    move-result-object v0\n\n"
        "    move-object v1, v0\n\n"
        "    goto :goto_attach_api\n\n"
        "    :cond_attach_api0\n"
        "    move-object v1, v9\n\n"
        "    :goto_attach_api\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;\n\n"
        "    move-result-object v0\n\n"
        "    instance-of v2, v0, Lcom/transsion/baseui/fragment/PageStatusFragment;\n\n"
        "    if-eqz v2, :cond_attach_mb0\n\n"
        "    check-cast v0, Lcom/transsion/baseui/fragment/PageStatusFragment;\n\n"
        "    invoke-virtual {v0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    instance-of v2, v0, Lpy/a0;\n\n"
        "    if-eqz v2, :cond_attach_mb0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    move-object v2, v0\n\n"
        "    goto :goto_attach_mb\n\n"
        "    :cond_attach_mb0\n"
        "    move-object v2, v9\n\n"
        "    :goto_attach_mb\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    move-object v3, v0\n\n"
        "    check-cast v3, Lpy/z;\n\n"
        "    iget-object v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->l:Lcom/transsnet/downloader/adapter/g;\n\n"
        "    if-eqz v3, :cond_attach_rv0\n\n"
        "    iget-object v5, v3, Lpy/z;->d:Landroidx/recyclerview/widget/RecyclerView;\n\n"
        "    goto :goto_attach_rv\n\n"
        "    :cond_attach_rv0\n"
        "    move-object v5, v9\n\n"
        "    :goto_attach_rv\n"
        "    iget-object v6, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->P:Lkotlin/jvm/functions/Function2;\n\n"
        "    iget-object v7, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->Q:Lkotlin/jvm/functions/Function1;\n\n"
        "    const/4 v8, 0x0\n\n"
        "    move-object v0, p0\n\n"
        "    invoke-static/range {v0 .. v8}, Lapp/patches/downloader/DownloadSheetController;->onManagedFragmentReady(Ljava/lang/Object;Lqy/a;Lpy/a0;Lpy/z;Lcom/transsnet/downloader/adapter/g;Landroidx/recyclerview/widget/RecyclerView;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Ljava/lang/Runnable;)Z\n\n"
        "    return-void\n"
        ".end method\n\n"
    )
    s = _sub_regex(
        s,
        r"(\.method private final loadData\(\)V)",
        attach_method + r"\g<1>",
        label="GroupFragment add attachUnifiedSession",
    )

    s = _sub_regex(
        s,
        r"(\.method private static final g1\(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Lcom/transsnet/downloader/adapter/g;\)V\s+\.locals \d+\s+)",
        r"\g<1>invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_g1_unmanaged\n\n"
        "    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->h0()Lr6/f;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :cond_g1_done\n\n"
        "    invoke-virtual {v0}, Lr6/f;->s()V\n\n"
        "    const/4 v1, 0x1\n\n"
        "    invoke-virtual {v0, v1}, Lr6/f;->t(Z)V\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-virtual {v0, v1}, Lr6/f;->y(Z)V\n\n"
        "    invoke-virtual {v0, v1}, Lr6/f;->z(Z)V\n\n"
        "    :cond_g1_done\n"
        "    return-void\n\n"
        "    :cond_g1_unmanaged\n    ",
        label="GroupFragment g1 disable loadMore when managed",
    )
    s = _sub_regex(
        s,
        r"(\.method private final loadData\(\)V\s+\.locals 18\s+move-object/from16 v0, p0\s+)",
        r"\g<1>invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_unmanaged_load\n\n"
        "    invoke-virtual {v0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->attachUnifiedSession()V\n\n"
        "    return-void\n\n"
        "    :cond_unmanaged_load\n    ",
        label="GroupFragment loadData skip duplicate /resource when managed",
    )

    s = _sub_regex(
        s,
        r"(invoke-direct \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->loadData\(\)V\s+)"
        r"(iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->P:Lkotlin/jvm/functions/Function2;[\s\S]*?invoke-interface \{v0, v1, v2\}, Lkotlin/jvm/functions/Function2;->invoke\(Ljava/lang/Object;Ljava/lang/Object;\)Ljava/lang/Object;\s+:cond_5)",
        r"\g<1>invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_5\n\n"
        r"    \g<2>",
        label="GroupFragment initViewModel preserve managed selection",
    )

    s = _sub_regex(
        s,
        r"(\.method private static final i1\([^\)]+\)Lkotlin/Unit;\s+\.locals 17\s+move-object/from16 v0, p0\s+invoke-direct/range \{p0 \.\. p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->hideLoading\(\)V\s+)",
        r"\g<1>invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_i1_unmanaged\n\n"
        "    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object v0\n\n"
        "    :cond_i1_unmanaged\n    ",
        label="GroupFragment i1 skip if managed",
    )
    s = _sub_regex(
        s,
        r"(invoke-virtual \{v1\}, Lnh/m;->e\(\)Z\s+move-result v1\s+if-eqz v1, :cond_2\s+)(invoke-direct/range \{p0 \.\. p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->showEmpty\(\)V)",
        r"\g<1>invoke-virtual/range {p0 .. p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v2\n\n"
        "    check-cast v2, Lpy/z;\n\n"
        "    new-instance v3, Lcom/transsnet/downloader/fragment/x1;\n\n"
        "    invoke-direct {v3, v0}, Lcom/transsnet/downloader/fragment/x1;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;)V\n\n"
        '    const-string v4, "Couldn\'t load download sources. Tap Retry."\n\n'
        "    const/4 v5, 0x0\n\n"
        "    invoke-static {v5, v2, v4, v3}, Lapp/patches/downloader/DownloadSheetController;->showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V",
        label="GroupFragment i1 show error+Retry instead of blank empty",
    )

    s = _sub_regex(
        s,
        r"(\.method public final n1\(Z\)V\s+\.locals 9\s+)",
        r"\g<1>invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_n1_legacy\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->l:Lcom/transsnet/downloader/adapter/g;\n\n"
        "    iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->P:Lkotlin/jvm/functions/Function2;\n\n"
        "    iget-object v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->Q:Lkotlin/jvm/functions/Function1;\n\n"
        "    invoke-static {v0, p1, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->selectAllInPlace(Lcom/transsnet/downloader/adapter/g;ZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)Z\n\n"
        "    iput-boolean p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->K:Z\n\n"
        "    return-void\n\n"
        "    :cond_n1_legacy\n    ",
        label="GroupFragment n1 selectAllInPlace",
    )

    return _sub_regex(
        s,
        r"(\.method public onDestroy\(\)V\s+\.locals 0\s+)",
        ".method public onDestroy()V\n    .locals 1\n\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSheetController;->markManagedFragment(Ljava/lang/Object;Z)V\n\n    ",
        label="GroupFragment onDestroy unmarkManaged",
    ).replace(".method public onDestroy()V\n    .locals 1\n\n    const/4 v0, 0x0\n\n    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSheetController;->markManagedFragment(Ljava/lang/Object;Z)V\n\n    .method public onDestroy()V\n    .locals 0",
              ".method public onDestroy()V\n    .locals 1\n\n    const/4 v0, 0x0\n\n    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSheetController;->markManagedFragment(Ljava/lang/Object;Z)V")


def _transform_main_fragment(s: str) -> str:
    if "DownloadSheetController;->prepareUnifiedSeason" in s:
        return s

    # 1. Add showOrAttachUnifiedFragment(II)V + initResolutionListenerOnly()V helpers on MainFragment
    unified_helper = (
        ".method private final initResolutionListenerOnly()V\n"
        "    .locals 2\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    if-eqz v0, :cond_res_lis_done\n\n"
        "    iget-object v0, v0, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;\n\n"
        "    if-eqz v0, :cond_res_lis_done\n\n"
        "    new-instance v1, Lcom/transsnet/downloader/fragment/e2;\n\n"
        "    invoke-direct {v1, p0}, Lcom/transsnet/downloader/fragment/e2;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)V\n\n"
        "    invoke-virtual {v0, v1}, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->setResolutionItemClickListener(Lkotlin/jvm/functions/Function2;)V\n\n"
        "    :cond_res_lis_done\n"
        "    return-void\n"
        ".end method\n\n"
        ".method private final showOrAttachUnifiedFragment(II)V\n"
        "    .locals 5\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_uni_out\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isDetached()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_uni_out\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isRemoving()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_uni_go\n\n"
        "    :cond_uni_out\n"
        "    return-void\n\n"
        "    :cond_uni_go\n"
        "    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object v0\n\n"
        "    iput-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    iput p2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->G:I\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    iput-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->H:Ljava/lang/String;\n\n"
        "    new-instance v1, Ljava/lang/StringBuilder;\n\n"
        "    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V\n\n"
        '    const-string v2, "fragment_download_group-unified-"\n\n'
        "    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        '    const-string v0, "-"\n\n'
        "    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    iget v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;\n\n"
        "    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->z1()V\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentManager;->k0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;\n\n"
        "    move-result-object v1\n\n"
        "    if-nez v1, :cond_uni_mark\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-direct {p0, p1, p2, v1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n1(IIZ)Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n"
        "    move-result-object v1\n\n"
        "    :cond_uni_mark\n"
        "    check-cast v1, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n"
        "    const/4 v2, 0x1\n\n"
        "    invoke-static {v1, v2}, Lapp/patches/downloader/DownloadSheetController;->markManagedFragment(Ljava/lang/Object;Z)V\n\n"
        "    iput-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->y:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n"
        "    iget-boolean v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->u:Z\n\n"
        "    invoke-virtual {v1, v2}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->t1(Z)V\n\n"
        "    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->isAdded()Z\n\n"
        "    move-result v2\n\n"
        "    if-eqz v2, :cond_uni_add\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {v0, v1}, Landroidx/fragment/app/w;->y(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {v0}, Landroidx/fragment/app/w;->l()V\n\n"
        "    invoke-virtual {v1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->attachUnifiedSession()V\n\n"
        "    return-void\n\n"
        "    :cond_uni_add\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n"
        "    move-result-object v2\n\n"
        "    sget v3, Lcom/transsnet/downloader/R$id;->fl_content:I\n\n"
        "    invoke-virtual {v2, v3, v1, v0}, Landroidx/fragment/app/w;->c(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/w;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {v0}, Landroidx/fragment/app/w;->l()V\n\n"
        "    return-void\n"
        ".end method\n\n"
    )
    s = _sub_regex(
        s,
        r"(\.method private final z1\(\)V)",
        unified_helper + r"\g<1>",
        label="MainFragment add showOrAttachUnifiedFragment",
    )

    # 2. Wire M1 (tv_retry click listener q2) -> retryLoadData() instead of X1()
    s = _replace_method(
        s,
        ".method private static final M1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;Landroid/view/View;)V",
        ".method private static final M1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;Landroid/view/View;)V\n"
        "    .locals 0\n\n"
        "    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->retryLoadData()V\n\n"
        "    return-void\n"
        ".end method",
    )

    # 3. Implement retryLoadData() cleanly
    s = _replace_method(
        s,
        ".method public retryLoadData()V",
        ".method public retryLoadData()V\n"
        "    .locals 3\n\n"
        '    const-string v0, "retry"\n\n'
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->clearMovieFallbackMark(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    const/4 v2, 0x0\n\n"
        "    invoke-static {v1, v2}, Lapp/patches/downloader/DownloadSheetController;->showLoadingState(Lpy/a0;Lpy/z;)V\n\n"
        "    if-eqz v0, :cond_retry_done\n\n"
        "    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->s0()Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    move-result-object v1\n\n"
        "    if-eqz v1, :cond_retry_done\n\n"
        "    invoke-virtual {v1, v0}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->t(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {v1, v0}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->u(Ljava/lang/String;)V\n\n"
        "    :cond_retry_done\n"
        "    return-void\n"
        ".end method",
    )

    # 4. Sync language key in initViewModel before calling t/u and bump fresh open generation + clear stale tabs
    s = _sub_regex(
        s,
        r"(\.method public initViewModel\(\)V[\s\S]*?invoke-virtual \{v0\}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectId\(\)Ljava/lang/String;\s+move-result-object v0\s+if-eqz v0, :cond_4\s+)",
        r'\g<1>const-string v1, "sheet_open"' "\n\n"
        "    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V\n\n"
        "    iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
        "    if-eqz v1, :cond_lang_init_done\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/moviedetailapi/bean/Subject;->currentDubLandCode()Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/moviedetailapi/bean/Subject;->currentDubLandName()Ljava/lang/String;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-static {v2, v1}, Lapp/patches/downloader/DownloadSheetController;->setActiveLanguageKey(Ljava/lang/String;Ljava/lang/String;)V\n\n"
        "    :cond_lang_init_done\n    ",
        label="MainFragment initViewModel setActiveLanguageKey & clear tabs",
    )

    # 4b. Disable Download button initially in initView (nothing selected yet)
    s = _sub_regex(
        s,
        r"(new-instance v2, Lcom/transsnet/downloader/fragment/s2;\s+invoke-direct \{v2, p0\}, Lcom/transsnet/downloader/fragment/s2;-><init>\(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;\)V\s+invoke-virtual \{v0, v2\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V\s+:cond_[78]\s+)",
        r"\g<1>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V\n\n    ",
        label="MainFragment initView initial Download button state",
    )

    # 5. onDestroy: cancel all requests & clean active refs
    s = _sub_regex(
        s,
        r"(\.method public onDestroy\(\)V\s+\.locals 3\s+)",
        r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->onSheetDestroy()V\n\n    ",
        label="MainFragment onDestroy clean controller",
    )

    # 6. C1 & D1 (Audio language switch): setActiveLanguageKey + cancelOldRequests + clear tabs + hit SEASON_LIST_CACHE!
    s = _sub_regex(
        s,
        r"(\.method private static final C1\([^\)]+\)Lkotlin/Unit;\s+)\.locals \d+(\s+invoke-virtual \{p1\}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId\(\)Ljava/lang/String;\s+move-result-object v0\s+if-eqz v0, :cond_3\s+)",
        r"\g<1>.locals 4\g<2>invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanCode()Ljava/lang/String;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-static {v1, v2}, Lapp/patches/downloader/DownloadSheetController;->setActiveLanguageKey(Ljava/lang/String;Ljava/lang/String;)V\n\n"
        '    const-string v1, "lang_switch_c1"\n\n'
        "    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V\n\n    ",
        label="MainFragment C1 cancelOldRequests & language key & clear tabs",
    )
    s = _sub_regex(
        s,
        r"(invoke-virtual \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->s0\(\)Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\s+move-result-object v1\s+if-eqz v1, :cond_2\s+invoke-virtual \{v1, v0\}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->u\(Ljava/lang/String;\)V)",
        "invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->getCachedSeasonList(Ljava/lang/String;)Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\n\n"
        "    move-result-object v1\n\n"
        "    if-eqz v1, :cond_c1_fetch\n\n"
        "    iget-object v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    if-eqz v2, :cond_c1_res0\n\n"
        "    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I\n\n"
        "    move-result v2\n\n"
        "    goto :goto_c1_call\n\n"
        "    :cond_c1_res0\n"
        "    const/4 v2, 0x0\n\n"
        "    :goto_c1_call\n"
        "    invoke-static {p0, v2, v1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->R1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;ILcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)Lkotlin/Unit;\n\n"
        "    goto :cond_2\n\n"
        "    :cond_c1_fetch\n"
        r"    \g<1>",
        label="MainFragment C1 cached season hit",
    )

    s = _sub_regex(
        s,
        r"(\.method private static final D1\([^\)]+\)Lkotlin/Unit;\s+)\.locals \d+([\s\S]*?invoke-virtual \{p2\}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId\(\)Ljava/lang/String;\s+move-result-object p1\s+if-eqz p1, :cond_2\s+)",
        r"\g<1>.locals 4\g<2>invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanCode()Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSheetController;->setActiveLanguageKey(Ljava/lang/String;Ljava/lang/String;)V\n\n"
        '    const-string v0, "lang_switch_d1"\n\n'
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V\n\n    ",
        label="MainFragment D1 cancelOldRequests & language key & clear tabs",
    )
    s = _sub_regex(
        s,
        r"(invoke-virtual \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->s0\(\)Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\s+move-result-object p0\s+if-eqz p0, :cond_2\s+invoke-virtual \{p0, p1\}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->u\(Ljava/lang/String;\)V)",
        "invoke-static {p1}, Lapp/patches/downloader/DownloadSheetController;->getCachedSeasonList(Ljava/lang/String;)Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :cond_d1_fetch\n\n"
        "    iget-object p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    if-eqz p1, :cond_d1_res0\n\n"
        "    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I\n\n"
        "    move-result p1\n\n"
        "    goto :goto_d1_call\n\n"
        "    :cond_d1_res0\n"
        "    const/4 p1, 0x0\n\n"
        "    :goto_d1_call\n"
        "    invoke-static {p0, p1, v0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->R1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;ILcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)Lkotlin/Unit;\n\n"
        "    goto :cond_2\n\n"
        "    :cond_d1_fetch\n"
        r"    \g<1>",
        label="MainFragment D1 cached season hit",
    )

    # 7. J1 (Season switch): cancel old work + clear old quality tabs + use cached ResourcesSeasonList immediately if available!
    s = _sub_regex(
        s,
        r"(\.method private static final J1\([^\)]+\)Lkotlin/Unit;\s+\.locals \d+\s+)",
        r'\g<1>const-string v0, "season_switch"' "\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V\n\n    ",
        label="MainFragment J1 cancelOldRequests & clearQualityTabs",
    )
    s = _sub_regex(
        s,
        r"(invoke-virtual \{p1\}, Ljava/lang/Integer;->intValue\(\)I\s+move-result v0\s+iput v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->z:I\s+)",
        r"\g<1>iput v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    const/4 v1, 0x0\n\n"
        "    iput v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->C:I\n\n"
        "    iput v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->G:I\n\n"
        "    iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->getCachedSeasonList(Ljava/lang/String;)Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\n\n"
        "    move-result-object v1\n\n"
        "    if-eqz v1, :cond_j1_fallback_legacy\n\n"
        "    invoke-static {v1, v0}, Lapp/patches/downloader/DownloadSheetController;->hasReliableSeasonEpisodes(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)Z\n\n"
        "    move-result v2\n\n"
        "    if-eqz v2, :cond_j1_fallback_legacy\n\n"
        "    iget-object v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    if-eqz v2, :cond_j1_cached_mmkv\n\n"
        "    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I\n\n"
        "    move-result v2\n\n"
        "    goto :goto_j1_cached_call\n\n"
        "    :cond_j1_cached_mmkv\n"
        "    const/4 v2, 0x0\n\n"
        "    :goto_j1_cached_call\n"
        "    invoke-static {p0, v2, v1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->R1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;ILcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)Lkotlin/Unit;\n\n"
        "    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object p0\n\n"
        "    :cond_j1_fallback_legacy\n    ",
        label="MainFragment J1 instant season switch",
    )

    # 8. R1 (season-info observer): clear old tabs, show FULL episode list immediately from season-info,
    #    attach H1 listener without pushing unverified season-info tabs, and sync tabs dynamically!
    s = _sub_regex(
        s,
        r"(invoke-virtual \{v1, v3\}, Lcom/transsion/moviedetailapi/bean/Subject;->setSubjectType\(Ljava/lang/Integer;\)V\s+:cond_1\s+)",
        r"\g<1>if-nez p2, :cond_r1_has_dto\n\n"
        "    invoke-virtual/range {p0 .. p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    sget-object v3, Lnh/m;->a:Lnh/m;\n\n"
        "    invoke-virtual {v3}, Lnh/m;->e()Z\n\n"
        "    move-result v3\n\n"
        "    new-instance v4, Lcom/transsnet/downloader/fragment/q2;\n\n"
        "    invoke-direct {v4, v9}, Lcom/transsnet/downloader/fragment/q2;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)V\n\n"
        "    invoke-static {v1, v2, v2, v3, v4}, Lapp/patches/downloader/DownloadSheetController;->handleEmptySeasonList(Lpy/a0;Lpy/z;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;ZLandroid/view/View$OnClickListener;)V\n\n"
        "    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object v0\n\n"
        "    :cond_r1_has_dto\n"
        "    iget v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->z:I\n\n"
        "    if-lez v1, :cond_r1_chk_rel\n\n"
        "    iput v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    :cond_r1_chk_rel\n"
        "    iget v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    move-object/from16 v3, p2\n\n"
        "    invoke-static {v3, v1}, Lapp/patches/downloader/DownloadSheetController;->hasReliableSeasonEpisodes(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)Z\n\n"
        "    move-result v4\n\n"
        "    if-eqz v4, :cond_r1_legacy_or_movie\n\n"
        "    invoke-static {v3, v1}, Lapp/patches/downloader/DownloadSheetController;->findSeason(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)Lcom/transsion/moviedetailapi/bean/ResourcesSeason;\n\n"
        "    move-result-object v11\n\n"
        "    if-eqz v11, :cond_r1_legacy_or_movie\n\n"
        "    invoke-virtual {v11}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getSe()I\n\n"
        "    move-result v1\n\n"
        "    iput v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    iput v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->z:I\n\n"
        "    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->s0()Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    move-result-object v4\n\n"
        "    if-eqz v4, :cond_r1_se_ld_done\n\n"
        "    invoke-virtual {v4}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->h()Landroidx/lifecycle/b0;\n\n"
        "    move-result-object v4\n\n"
        "    if-eqz v4, :cond_r1_se_ld_done\n\n"
        "    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v4, v1}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V\n\n"
        "    :cond_r1_se_ld_done\n"
        "    sget-object v1, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;\n\n"
        '    move-result-object v1\n\n    const-string v4, "download_last_resolution"\n\n'
        "    const/4 v5, 0x0\n\n"
        "    invoke-virtual {v1, v4, v5}, Lcom/tencent/mmkv/MMKV;->getInt(Ljava/lang/String;I)I\n\n"
        "    move-result v1\n\n"
        "    invoke-static {v11, v0, v1}, Lapp/patches/downloader/DownloadSheetController;->resolveInitialResolution(Lcom/transsion/moviedetailapi/bean/ResourcesSeason;II)I\n\n"
        "    move-result v12\n\n"
        "    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object v1\n\n"
        "    iput-object v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    const/4 v13, -0x1\n\n"
        "    iput v13, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->G:I\n\n"
        "    const/4 v4, 0x1\n\n"
        "    iput-boolean v4, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->I:Z\n\n"
        "    move/from16 v21, v13\n\n"
        "    invoke-virtual/range {p0 .. p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V\n\n"
        "    if-eqz v1, :cond_r1_tabs_set\n\n"
        "    iget-object v4, v1, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;\n\n"
        "    if-eqz v4, :cond_r1_tabs_set\n\n"
        "    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSeasons()Ljava/util/List;\n\n"
        "    move-result-object v5\n\n"
        "    if-eqz v5, :cond_r1_sc_done\n\n"
        "    invoke-interface {v5}, Ljava/util/List;->size()I\n\n"
        "    move-result v5\n\n"
        "    invoke-virtual {v4, v5}, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->setSeasons(I)V\n\n"
        "    :cond_r1_sc_done\n"
        "    iget v5, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    invoke-virtual {v4, v5}, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->setSeason(I)V\n\n"
        "    :cond_r1_tabs_set\n"
        "    invoke-direct/range {p0 .. p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->initResolutionListenerOnly()V\n\n"
        "    iget-object v14, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
        "    iget-object v15, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    iget v4, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    iget-object v5, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->p:Ljava/lang/String;\n\n"
        "    iget-object v6, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->l:Ljava/lang/String;\n\n"
        "    iget-object v7, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->m:Ljava/lang/String;\n\n"
        "    iget-object v8, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->q:Ljava/lang/String;\n\n"
        "    move-object v10, v3\n\n"
        "    move v3, v12\n\n"
        "    move-object v12, v14\n\n"
        "    move-object v13, v15\n\n"
        "    move v14, v4\n\n"
        "    move v15, v3\n\n"
        "    move-object/from16 v16, v5\n\n"
        "    move-object/from16 v17, v6\n\n"
        "    move-object/from16 v18, v7\n\n"
        "    move-object/from16 v19, v8\n\n"
        "    move-object/from16 v20, v1\n\n"
        "    invoke-static/range {v10 .. v20}, Lapp/patches/downloader/DownloadSheetController;->prepareUnifiedSeason(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lpy/a0;)V\n\n"
        "    move/from16 v0, v21\n\n"
        "    invoke-direct {v9, v15, v0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->showOrAttachUnifiedFragment(II)V\n\n"
        "    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->syncQualityTabsForActiveSession()V\n\n"
        "    invoke-direct {v9, v15}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->b2(I)V\n\n"
        "    invoke-direct/range {p0 .. p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->I1()V\n\n"
        "    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object v0\n\n"
        "    :cond_r1_legacy_or_movie\n    ",
        label="MainFragment R1 instant season-info list",
    )

    s = _sub_regex(
        s,
        r"(:cond_15\s+invoke-virtual/range \{p0 \.\. p0\}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding\(\)Lg4/a;\s+move-result-object v0\s+check-cast v0, Lpy/a0;\s+if-eqz v0, :cond_14\s+iget-object v0, v0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;\s+if-eqz v0, :cond_14\s+invoke-static \{v0\}, Ljg/c;->g\(Landroid/view/View;\)V)",
        r":cond_15\n    invoke-virtual/range {p0 .. p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    sget-object v1, Lnh/m;->a:Lnh/m;\n\n"
        "    invoke-virtual {v1}, Lnh/m;->e()Z\n\n"
        "    move-result v1\n\n"
        "    new-instance v2, Lcom/transsnet/downloader/fragment/q2;\n\n"
        "    invoke-direct {v2, v9}, Lcom/transsnet/downloader/fragment/q2;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)V\n\n"
        "    move-object/from16 v3, p2\n\n"
        "    const/4 v4, 0x0\n\n"
        "    invoke-static {v0, v4, v3, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->handleEmptySeasonList(Lpy/a0;Lpy/z;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;ZLandroid/view/View$OnClickListener;)V",
        label="MainFragment R1 cond_15 non-blank Retry",
    )

    # 9. H1 (Quality click): switch in place with 0 network calls when unified session active!
    s = _sub_regex(
        s,
        r"(\.method private static final H1\([^\)]+\)Lkotlin/Unit;[\s\S]*?invoke-direct \{p0, v0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->b2\(I\)V\s+)",
        r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isUnifiedSessionActive()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_h1_legacy\n\n"
        "    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object v1\n\n"
        "    iput-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    iput p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->G:I\n\n"
        "    sget-object v1, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;\n\n"
        '    move-result-object v1\n\n    const-string v2, "download_last_resolution"\n\n'
        "    invoke-virtual {v1, v2, v0}, Lcom/tencent/mmkv/MMKV;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->switchQualityInPlace(I)V\n\n"
        "    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object p0\n\n"
        "    :cond_h1_legacy\n    ",
        label="MainFragment H1 switchQualityInPlace",
    )

    # 9b. I1 (Season LiveData observer): register ViewModel.z() observer once per MainFragment
    s = _sub_regex(
        s,
        r"(\.method private final I1\(\)V[\s\S]*?invoke-direct \{v3, v2\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment\$c;-><init>\(Lkotlin/jvm/functions/Function1;\)V\s+)(invoke-virtual \{v1, v0, v3\}, Landroidx/lifecycle/LiveData;->j\(Landroidx/lifecycle/u;Landroidx/lifecycle/c0;\)V)",
        r"\g<1>invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->shouldRegisterSeasonObserver(Ljava/lang/Object;)Z\n\n"
        "    move-result v2\n\n"
        "    if-eqz v2, :cond_i1_skip_obs\n\n"
        r"    \g<2>" "\n\n"
        "    :cond_i1_skip_obs",
        label="MainFragment I1 guard duplicate season observer",
    )

    # 10. F1 (Range tab click 1-50, 51-100): scroll & reprioritize without rebuilding fragment!
    s = _sub_regex(
        s,
        r"(\.method private static final F1\([^\)]+\)Lkotlin/Unit;[\s\S]*?invoke-direct \{p0, p1\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->Z1\(Ljava/lang/String;\)V\s+)",
        r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isUnifiedSessionActive()Z\n\n"
        "    move-result p1\n\n"
        "    if-eqz p1, :cond_f1_legacy\n\n"
        "    iput p2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->C:I\n\n"
        "    invoke-static {p2}, Lapp/patches/downloader/DownloadSheetController;->scrollToEpisodeRangeAndPrioritize(I)V\n\n"
        "    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object p0\n\n"
        "    :cond_f1_legacy\n    ",
        label="MainFragment F1 scrollToEpisodeRangeAndPrioritize",
    )

    # 11. V1 (/resource observer): ignore when unified session active; for movies/null trigger H5 movie fallback + error+Retry!
    s = _sub_regex(
        s,
        r"(\.method private final V1\(Lcom/transsnet/downloader/bean/DownloadListBean;\)V\s+\.locals \d+\s+move-object/from16 v9, p0\s+)",
        r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isUnifiedSessionActive()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_v1_movie\n\n"
        "    return-void\n\n"
        "    :cond_v1_movie\n    ",
        label="MainFragment V1 skip when unified session active",
    )
    s = _sub_regex(
        s,
        r"(:cond_11\s+:goto_c\s+invoke-virtual/range \{p0 \.\. p0\}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding\(\)Lg4/a;\s+move-result-object v0\s+check-cast v0, Lpy/a0;\s+if-eqz v0, :cond_10\s+iget-object v0, v0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;\s+if-eqz v0, :cond_10\s+invoke-static \{v0\}, Ljg/c;->g\(Landroid/view/View;\)V)",
        r":cond_11\n    :goto_c\n    iget-object v0, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    iget-object v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
        "    invoke-virtual/range {p0 .. p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v2\n\n"
        "    check-cast v2, Lpy/a0;\n\n"
        "    invoke-direct/range {p0 .. p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->v1()Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-virtual {v3}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->s()Landroidx/lifecycle/b0;\n\n"
        "    move-result-object v4\n\n"
        "    new-instance v5, Lcom/transsnet/downloader/fragment/q2;\n\n"
        "    invoke-direct {v5, v9}, Lcom/transsnet/downloader/fragment/q2;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)V\n\n"
        "    const/4 v3, 0x0\n\n"
        "    invoke-static/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController;->resolveMovieFallbackIfEmpty(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/Subject;Lpy/a0;Lpy/z;Landroidx/lifecycle/b0;Landroid/view/View$OnClickListener;)V",
        label="MainFragment V1 movie H5 fallback + Retry",
    )

    # 11b. Y1 (onSelectData): ensure Download button shows episode count & disables when 0 selected!
    s = _sub_regex(
        s,
        r"(    :cond_1b\s+)(:goto_9\s+return-void)",
        r"    :cond_1b\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\n\n"
        "    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V\n\n"
        r"    \g<2>",
        label="MainFragment Y1 updateDownloadButtonState",
    )

    # 12. T1 (Download tap): resolve any missing/unloaded/expired checked links before queueing, report failures!
    s = _sub_regex(
        s,
        r"(invoke-virtual \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->p0\(\)Lcom/transsnet/downloader/manager/g;\s+"
        r"move-result-object v0\s+"
        r"iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\s+"
        r"invoke-interface \{v0, v1\}, Lcom/transsnet/downloader/manager/g;->D\(Ljava/util/List;\)V\s+"
        r"invoke-direct \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->w1\(\)Lcom/transsnet/downloader/manager/StartDownloadHelper;\s+"
        r"move-result-object v0\s+"
        r"iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\s+"
        r"invoke-virtual \{v0, v1\}, Lcom/transsnet/downloader/manager/StartDownloadHelper;->f\(Ljava/util/List;\)V)",
        "invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    iget-object v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\n\n"
        "    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->p0()Lcom/transsnet/downloader/manager/g;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->w1()Lcom/transsnet/downloader/manager/StartDownloadHelper;\n\n"
        "    move-result-object v4\n\n"
        "    new-instance v5, Lcom/transsnet/downloader/fragment/h2;\n\n"
        "    invoke-direct {v5, p0}, Lcom/transsnet/downloader/fragment/h2;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)V\n\n"
        "    invoke-static/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController;->resolveCheckedAndDownload(Landroid/content/Context;Lpy/a0;Ljava/util/concurrent/CopyOnWriteArrayList;Lcom/transsnet/downloader/manager/g;Lcom/transsnet/downloader/manager/StartDownloadHelper;Ljava/lang/Runnable;)V",
        label="MainFragment T1 resolveCheckedAndDownload",
    )
    return _sub_regex(
        s,
        r"(    invoke-virtual \{v3, v4, v1, v2\}, Landroid/view/View;->postDelayed\(Ljava/lang/Runnable;J\)Z\s+:cond_8)",
        "    :cond_8",
        label="MainFragment T1 remove premature postDelayed(h2)",
    )


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0
    targets = [
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel.smali",
            _transform_vm,
            "ViewModel job cancellation tracking",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$1.smali",
            _transform_vm_simple_flow_gen_guard("DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$1", "SEASON"),
            "VM seasonInfo stale drop",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourceAllLangInfo$1$1.smali",
            _transform_vm_simple_flow_gen_guard("DownloadResourcesDetectorViewModel$getResourceAllLangInfo$1$1", "DUB"),
            "VM dubInfo stale drop",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1.smali",
            _transform_vm_download_list_gen_guard,
            "VM downloadList stale drop",
        ),
        (
            "com/transsnet/downloader/widget/DownloadResolutionTabView.smali",
            _transform_resolution_tab_view,
            "DownloadResolutionTabView silent tab sync",
        ),
        (
            "com/transsnet/downloader/adapter/g.smali",
            _transform_episode_adapter,
            "Episode row placeholder / Retry / unavailable / non-selectable guard UI",
        ),
        (
            "com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali",
            _transform_group_fragment,
            "GroupFragment instant season binding, visible-first & Select All",
        ),
        (
            "com/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment.smali",
            _transform_main_fragment,
            "MainFragment instant season list, dynamic quality tabs, in-place switch & Download count",
        ),
    ]
    for rel, fn, tag in targets:
        if _patch_file(_find_smali(root, rel), fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(f"  -> Download sheet fix applied ({patched} files updated)")
    return patched > 0
