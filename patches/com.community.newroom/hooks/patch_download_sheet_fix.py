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


def _hook_method_void_returns(
    text: str,
    sig_prefix: str,
    extra_locals: int,
    entry_code_fn: Callable[[int], str],
    return_code_fn: Callable[[int], str],
) -> str:
    start = text.find(sig_prefix)
    if start < 0:
        raise RuntimeError(f"Method not found: {sig_prefix}")
    end = text.find(".end method", start)
    if end < 0:
        raise RuntimeError(f"Missing .end method for: {sig_prefix}")
    body = text[start:end]
    m_loc = re.search(r"(\n    \.locals )(\d+)", body)
    if not m_loc:
        raise RuntimeError(f".locals not found in: {sig_prefix}")
    old_locals = int(m_loc.group(2))
    new_locals = old_locals + extra_locals
    body = body[: m_loc.start()] + f"\n    .locals {new_locals}" + body[m_loc.end() :]
    if extra_locals > 0:
        m_ins = re.search(
            r"\n    \.locals \d+(?:\n    \.annotation[\s\S]*?\.end annotation)?\n",
            body,
        )
        if not m_ins:
            raise RuntimeError(f"Entry insertion point not found in: {sig_prefix}")
        entry_code = entry_code_fn(old_locals)
        if entry_code:
            body = body[: m_ins.end()] + "\n" + entry_code + "\n" + body[m_ins.end() :]
    ret_code = return_code_fn(old_locals)
    body = body.replace("    return-void", ret_code + "\n\n    return-void")
    return text[:start] + body + text[end:]


def _transform_resolution_tab_view(s: str) -> str:
    if "setResolutionTabsSilent" not in s:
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
            "    invoke-static {p0, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->onResolutionDataApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;Ljava/util/List;)V\n\n"
            "    check-cast p1, Ljava/util/Collection;\n\n"
            "    invoke-virtual {v0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1(Ljava/util/Collection;)V\n\n"
            "    :cond_silent_done\n"
            "    invoke-static {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V\n\n"
            "    return-void\n"
            ".end method\n\n"
        )
        s = _sub_regex(
            s,
            r"(\.method public final setResolutionContentData\(Ljava/util/List;I\)V)",
            silent_method + r"\g<1>",
            label="DownloadResolutionTabView add setResolutionTabsSilent",
        )
    if "DownloadSelectorUiHelper" not in s:
        if "onResolutionDataApplied" not in s:
            s = _sub_regex(
                s,
                r"(:cond_silent_done\s+)(return-void)",
                r"\g<1>invoke-static {p0, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->onResolutionDataApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;Ljava/util/List;)V\n\n    \g<2>",
                label="DownloadResolutionTabView silent sync UI hook",
            )
        s = _hook_method_void_returns(
            s,
            ".method private final l()V",
            1,
            lambda n: f"    move-object/from16 v{n}, p0",
            lambda n: f"    invoke-static {{v{n}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V",
        )
        s = _hook_method_void_returns(
            s,
            ".method private final o(Lcom/chad/library/adapter/base/BaseQuickAdapter;I)V",
            1,
            lambda n: f"    move-object/from16 v{n}, p0",
            lambda n: f"    invoke-static {{v{n}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V",
        )
        s = _hook_method_void_returns(
            s,
            ".method private final t(I)V",
            1,
            lambda n: f"    move-object/from16 v{n}, p0",
            lambda n: f"    invoke-static {{v{n}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V",
        )
        s = _hook_method_void_returns(
            s,
            ".method public final setSeason(I)V",
            1,
            lambda n: f"    move-object/from16 v{n}, p0",
            lambda n: f"    invoke-static {{v{n}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V",
        )
        s = _hook_method_void_returns(
            s,
            ".method public final updateAudioTrack(Ljava/lang/String;)V",
            1,
            lambda n: f"    move-object/from16 v{n}, p0",
            lambda n: f"    invoke-static {{v{n}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V",
        )
        s = _hook_method_void_returns(
            s,
            ".method public final setSeasons(I)V",
            2,
            lambda n: f"    move-object/from16 v{n}, p0\n\n    move/from16 v{n + 1}, p1",
            lambda n: f"    invoke-static {{v{n}, v{n + 1}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->onSeasonsCountApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;I)V",
        )
        s = _hook_method_void_returns(
            s,
            ".method public final setAudioContentData(Ljava/util/List;I)V",
            2,
            lambda n: f"    move-object/from16 v{n}, p0\n\n    move-object/from16 v{n + 1}, p1",
            lambda n: f"    invoke-static {{v{n}, v{n + 1}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->onAudioDataApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;Ljava/util/List;)V",
        )
        s = _hook_method_void_returns(
            s,
            ".method public final setResolutionContentData(Ljava/util/List;I)V",
            2,
            lambda n: f"    move-object/from16 v{n}, p0\n\n    move-object/from16 v{n + 1}, p1",
            lambda n: f"    invoke-static {{v{n}, v{n + 1}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->onResolutionDataApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;Ljava/util/List;)V",
        )
    return s


def _transform_resolution_adapter(s: str) -> str:
    if "DownloadSelectorUiHelper;->bindResolutionSegment" in s:
        return s
    return _hook_method_void_returns(
        s,
        ".method private final D1(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;ZLcom/transsion/moviedetailapi/bean/DownloadResolutionItem;)V",
        2,
        lambda n: f"    move-object/from16 v{n}, p1\n\n    move/from16 v{n + 1}, p2",
        lambda n: f"    invoke-static {{v{n}, v{n + 1}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->bindResolutionSegment(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V",
    )


def _transform_picker_option_adapter(s: str) -> str:
    if "DownloadSelectorUiHelper;->bindPickerOptionCard" in s:
        return s
    return _hook_method_void_returns(
        s,
        ".method private final D1(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V",
        2,
        lambda n: f"    move-object/from16 v{n}, p1\n\n    move/from16 v{n + 1}, p2",
        lambda n: f"    invoke-static {{v{n}, v{n + 1}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->bindPickerOptionCard(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V",
    )


def _transform_picker_fragment(s: str) -> str:
    if "DownloadSelectorUiHelper;->setupPickerFromRoot" not in s:
        s = _hook_method_void_returns(
            s,
            ".method public initViewData()V",
            2,
            lambda n: f"    move-object/from16 v{n}, p0",
            lambda n: (
                f"    invoke-virtual {{v{n}}}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n"
                f"    move-result-object v{n + 1}\n\n"
                f"    invoke-static {{v{n}, v{n + 1}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setupPickerFromRoot(Landroidx/fragment/app/Fragment;Landroid/view/View;)V"
            ),
        )
    if ".method public onResume()V" not in s:
        resume_method = (
            "\n.method public onResume()V\n"
            "    .locals 1\n\n"
            "    invoke-super {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->onResume()V\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setupPickerFromRoot(Landroidx/fragment/app/Fragment;Landroid/view/View;)V\n\n"
            "    return-void\n"
            ".end method\n"
        )
        s = s.replace(".method public retryLoadData()V", resume_method + "\n.method public retryLoadData()V", 1)
    return s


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


def _transform_vm_simple_flow_gen_guard(cls_tail: str, op_label: str, gen_getter: str = "getGeneration") -> Callable[[str], str]:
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
            rf"\g<1>invoke-static {{}}, Lapp/patches/downloader/DownloadSheetController;->{gen_getter}()J\n\n    move-result-wide v7\n\n    iput-wide v7, p0, {cls_desc}->mGen:J\n\n    ",
            label=f"{cls_tail} capture mGen",
        )
        return _sub_regex(
            s,
            r"(invoke-interface \{v1, p1, p0\}, Lkotlinx/coroutines/flow/c;->emit\(Ljava/lang/Object;Lkotlin/coroutines/Continuation;\)Ljava/lang/Object;)",
            rf"iget-wide v7, p0, {cls_desc}->mGen:J\n\n"
            rf"    invoke-static {{}}, Lapp/patches/downloader/DownloadSheetController;->{gen_getter}()J\n\n"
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


def _transform_vm_season_flow_outer(s: str) -> str:
    if "->mSubjectId:Ljava/lang/String;" in s:
        return s
    s = _sub_regex(
        s,
        r"(\.method public final invokeSuspend\(Ljava/lang/Object;\)Ljava/lang/Object;\s+)\.locals 5",
        r"\g<1>.locals 7",
        label="getResourcesSeasonInfo$1 bump locals",
    )
    return _sub_regex(
        s,
        r"(new-instance v1, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel\$getResourcesSeasonInfo\$1\$a;\s+"
        r"iget-object v3, p0, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel\$getResourcesSeasonInfo\$1;->this\$0:Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\s+"
        r"invoke-direct \{v1, v3\}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel\$getResourcesSeasonInfo\$1\$a;-><init>\(Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\)V)",
        r"\g<1>\n\n"
        "    iget-object v3, p0, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1;->$subjectId:Ljava/lang/String;\n\n"
        "    iput-object v3, v1, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$a;->mSubjectId:Ljava/lang/String;\n\n"
        "    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J\n\n"
        "    move-result-wide v4\n\n"
        "    iput-wide v4, v1, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$a;->mGen:J",
        label="getResourcesSeasonInfo$1 tag collector subject+gen",
    )


def _transform_vm_season_collector(s: str) -> str:
    if "->mSubjectId:Ljava/lang/String;" in s:
        return s
    s = _sub_regex(
        s,
        r"(\.field final synthetic a:Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\s+)",
        r"\g<1>.field public mGen:J\n\n.field public mSubjectId:Ljava/lang/String;\n\n",
        label="getResourcesSeasonInfo$1$a add mGen/mSubjectId",
    )
    s = _sub_regex(
        s,
        r"(\.method public final a\(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lkotlin/coroutines/Continuation;\)Ljava/lang/Object;\s+)\.locals 0\s+",
        r"\g<1>.locals 3\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$a;->mSubjectId:Ljava/lang/String;\n\n"
        "    iget-wide v1, p0, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$a;->mGen:J\n\n"
        "    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->isExpectedSeasonSubject(Ljava/lang/String;J)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_stale_season_drop\n\n    ",
        label="getResourcesSeasonInfo$1$a check subject+gen",
    )
    return _sub_regex(
        s,
        r"(    sget-object p1, Lkotlin/Unit;->a:Lkotlin/Unit;\s+return-object p1)",
        "    :cond_stale_season_drop\n"
        r"\g<1>",
        label="getResourcesSeasonInfo$1$a stale drop label",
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
        r"(const-string v1, \"PAGE\"\s+iput-object v1, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->H:Ljava/lang/String;[\s\S]*?)iget v8, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->J:I",
        r"\g<1>const/16 v8, 0x14",
        label="GroupFragment loadData legacy PAGE perPage=20",
    )

    s = _sub_regex(
        s,
        r"(\.method public retryLoadData\(\)V\s+\.locals \d+\s+)",
        r"\g<1>iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->x:Ljava/lang/String;\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->clearGroupMovieFallback(Ljava/lang/String;)V\n\n    ",
        label="GroupFragment retryLoadData clear movie fallback mark",
    )

    s = _sub_regex(
        s,
        r"(\.method public final t1\(Z\)V)",
        ".method public final setResolutionForFallback(I)V\n"
        "    .locals 0\n\n"
        "    iput p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->m:I\n\n"
        "    return-void\n"
        ".end method\n\n"
        r"\g<1>",
        label="GroupFragment add setResolutionForFallback",
    )

    s = _sub_regex(
        s,
        r"(\.method private static final i1\([^\)]+\)Lkotlin/Unit;\s+\.locals 17\s+move-object/from16 v0, p0\s+invoke-direct/range \{p0 \.\. p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->hideLoading\(\)V\s+)",
        r"\g<1>invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_i1_unmanaged\n\n"
        "    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object v0\n\n"
        "    :cond_i1_unmanaged\n"
        "    const/4 v1, 0x0\n\n"
        "    if-eqz p1, :cond_i1_chk_fb\n\n"
        "    invoke-static/range {p1 .. p1}, Lapp/patches/downloader/DownloadSpeedHelper;->hasTrapOrEmpty(Lcom/transsnet/downloader/bean/DownloadListBean;)Z\n\n"
        "    move-result v2\n\n"
        "    if-nez v2, :cond_i1_chk_fb\n\n"
        "    iget-object v3, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->x:Ljava/lang/String;\n\n"
        "    iget-object v4, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->w:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
        "    iget v5, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->s:I\n\n"
        "    move-object v1, v0\n\n"
        "    move-object/from16 v2, p1\n\n"
        "    invoke-static/range {v1 .. v5}, Lapp/patches/downloader/DownloadSheetController;->onLegacyGroupMovieResult(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/Subject;I)V\n\n"
        "    goto :cond_i1_legacy_go\n\n"
        "    :cond_i1_chk_fb\n"
        "    iget-object v2, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->l:Lcom/transsnet/downloader/adapter/g;\n\n"
        "    if-eqz v2, :cond_i1_no_items\n\n"
        "    invoke-virtual {v2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;\n\n"
        "    move-result-object v2\n\n"
        "    if-eqz v2, :cond_i1_no_items\n\n"
        "    invoke-interface {v2}, Ljava/util/List;->size()I\n\n"
        "    move-result v2\n\n"
        "    if-nez v2, :cond_i1_legacy_go\n\n"
        "    :cond_i1_no_items\n"
        "    iget-object v2, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->v:Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    if-eqz v2, :cond_i1_fb_done\n\n"
        "    invoke-virtual {v2}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->s()Landroidx/lifecycle/b0;\n\n"
        "    move-result-object v5\n\n"
        "    sget-object v2, Lnh/m;->a:Lnh/m;\n\n"
        "    invoke-virtual {v2}, Lnh/m;->e()Z\n\n"
        "    move-result v6\n\n"
        "    iget-object v2, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->x:Ljava/lang/String;\n\n"
        "    iget-object v3, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->w:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
        "    iget v4, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->s:I\n\n"
        "    move-object v1, v0\n\n"
        "    invoke-static/range {v1 .. v6}, Lapp/patches/downloader/DownloadSheetController;->tryStartGroupMovieFallback(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/Subject;ILandroidx/lifecycle/b0;Z)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_i1_fb_done\n\n"
        "    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object v0\n\n"
        "    :cond_i1_fb_done\n"
        "    const/4 v1, 0x0\n\n"
        "    if-eqz p1, :cond_i1_legacy_go\n\n"
        "    invoke-virtual/range {p0 .. p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v2\n\n"
        "    check-cast v2, Lpy/z;\n\n"
        "    new-instance v3, Lcom/transsnet/downloader/fragment/x1;\n\n"
        "    invoke-direct {v3, v0}, Lcom/transsnet/downloader/fragment/x1;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;)V\n\n"
        "    sget-object v1, Lnh/m;->a:Lnh/m;\n\n"
        "    invoke-virtual {v1}, Lnh/m;->e()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_i1_offline_msg\n\n"
        '    const-string v4, "Couldn\'t load download sources. Tap Retry."\n\n'
        "    goto :goto_i1_err_show\n\n"
        "    :cond_i1_offline_msg\n"
        '    const-string v4, "No internet connection. Tap Retry."\n\n'
        "    :goto_i1_err_show\n"
        "    const/4 v5, 0x0\n\n"
        "    invoke-static {v5, v2, v4, v3}, Lapp/patches/downloader/DownloadSheetController;->showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V\n\n"
        "    sget-object v0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object v0\n\n"
        "    :cond_i1_legacy_go\n    ",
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
        "    invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->clearChildFragments()V\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-direct {p0, p1, p2, v1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n1(IIZ)Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n"
        "    move-result-object v1\n\n"
        "    const/4 v2, 0x1\n\n"
        "    invoke-static {v1, v2}, Lapp/patches/downloader/DownloadSheetController;->markManagedFragment(Ljava/lang/Object;Z)V\n\n"
        "    iput-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->y:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n"
        "    iget-boolean v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->u:Z\n\n"
        "    invoke-virtual {v1, v2}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->t1(Z)V\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n"
        "    move-result-object v2\n\n"
        "    sget v3, Lcom/transsnet/downloader/R$id;->fl_content:I\n\n"
        "    invoke-virtual {v2, v3, v1, v0}, Landroidx/fragment/app/w;->t(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/w;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {v0}, Landroidx/fragment/app/w;->l()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method private final clearChildFragments()V\n"
        "    .locals 3\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_ccf_done\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isDetached()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_ccf_done\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->y0()Ljava/util/List;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :cond_ccf_done\n\n"
        "    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;\n\n"
        "    move-result-object v0\n\n"
        "    :goto_ccf_loop\n"
        "    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_ccf_done\n\n"
        "    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Landroidx/fragment/app/Fragment;\n\n"
        "    if-eqz v1, :goto_ccf_loop\n\n"
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v2, v1}, Landroidx/fragment/app/w;->r(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v1}, Landroidx/fragment/app/w;->l()V\n\n"
        "    goto :goto_ccf_loop\n\n"
        "    :cond_ccf_done\n"
        "    return-void\n"
        ".end method\n\n"
        ".method private final onDubSelected(Lcom/transsion/moviedetailapi/bean/DubsInfo;)V\n"
        "    .locals 5\n\n"
        "    if-eqz p1, :cond_ods_done\n\n"
        "    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId()Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :cond_ods_done\n\n"
        "    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z\n\n"
        "    move-result v1\n\n"
        "    if-nez v1, :cond_ods_done\n\n"
        "    iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_ods_proceed\n\n"
        "    return-void\n\n"
        "    :cond_ods_proceed\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    iget-object v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\n\n"
        "    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->s0()Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-static {v1, v2, v3, p1}, Lapp/patches/downloader/DownloadSheetController;->beginDubSwitch(Lpy/a0;Ljava/util/List;Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;Lcom/transsion/moviedetailapi/bean/DubsInfo;)Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\n\n"
        "    move-result-object v2\n\n"
        "    iput-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    const/4 v4, 0x0\n\n"
        "    iput-object v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    iput-object v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->B:Lcom/transsion/baseui/widget/magicindicator/ORCommonNavigator;\n\n"
        "    iput-object v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->y:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n"
        "    const/4 v4, 0x0\n\n"
        "    iput v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->G:I\n\n"
        "    iput v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->C:I\n\n"
        "    iput v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->D:I\n\n"
        "    iput-boolean v4, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->u:Z\n\n"
        "    invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->clearChildFragments()V\n\n"
        "    if-eqz v2, :cond_ods_fetch\n\n"
        "    if-eqz v1, :cond_ods_vm_q\n\n"
        "    iget-object p1, v1, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;\n\n"
        "    if-eqz p1, :cond_ods_vm_q\n\n"
        "    invoke-static {p1}, Ljg/c;->g(Landroid/view/View;)V\n\n"
        "    :cond_ods_vm_q\n"
        "    if-eqz v3, :cond_ods_done\n\n"
        "    invoke-virtual {v3}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->y()Landroidx/lifecycle/b0;\n\n"
        "    move-result-object p1\n\n"
        "    if-eqz p1, :cond_ods_done\n\n"
        "    invoke-virtual {p1, v2}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V\n\n"
        "    return-void\n\n"
        "    :cond_ods_fetch\n"
        "    const/4 p1, 0x0\n\n"
        "    invoke-static {v1, p1}, Lapp/patches/downloader/DownloadSheetController;->showLoadingState(Lpy/a0;Lpy/z;)V\n\n"
        "    if-eqz v3, :cond_ods_done\n\n"
        "    invoke-virtual {v3, v0}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->u(Ljava/lang/String;)V\n\n"
        "    :cond_ods_done\n"
        "    return-void\n"
        ".end method\n\n"
    )
    s = _sub_regex(
        s,
        r"(\.method private final z1\(\)V)",
        unified_helper + r"\g<1>",
        label="MainFragment add showOrAttachUnifiedFragment",
    )

    # 3. Implement retryLoadData() cleanly (M1 / q2 remains Select All X1())
    s = _replace_method(
        s,
        ".method public retryLoadData()V",
        ".method public retryLoadData()V\n"
        "    .locals 4\n\n"
        '    const-string v0, "retry"\n\n'
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->clearMovieFallbackMark(Ljava/lang/String;)V\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->setExpectedSeasonSubjectId(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lpy/a0;\n\n"
        "    iget-object v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\n\n"
        '    const-string v3, "retry"\n\n'
        "    invoke-static {v1, v2, v3}, Lapp/patches/downloader/DownloadSheetController;->clearSelectionsAndCardsForSwitch(Lpy/a0;Ljava/util/List;Ljava/lang/String;)V\n\n"
        "    invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->clearChildFragments()V\n\n"
        "    const/4 v2, 0x0\n\n"
        "    iput-object v2, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->y:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n"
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
        "    :cond_lang_init_done\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->setExpectedSeasonSubjectId(Ljava/lang/String;)V\n\n    ",
        label="MainFragment initViewModel setActiveLanguageKey & clear tabs",
    )

    # 4a. P1 (Dubs list observer): preserve active dub o on retry, sync DubsInfo.isSelected + activeLanguageKey
    s = _sub_regex(
        s,
        r"(    :cond_0\s+iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n:Lcom/transsion/moviedetailapi/bean/Subject;\s+const/4 v2, 0x0\s+if-eqz v0, :cond_1\s+invoke-virtual \{v0\}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectId\(\)Ljava/lang/String;\s+move-result-object v0\s+goto :goto_0\s+:cond_1\s+move-object v0, v2\s+:goto_0\s+iput-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;)",
        "    :cond_0\n"
        "    const/4 v2, 0x0\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    if-eqz v0, :cond_p1_from_n\n\n"
        "    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_p1_has_o\n\n"
        "    :cond_p1_from_n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
        "    if-eqz v0, :cond_1\n\n"
        "    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectId()Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    goto :goto_0\n\n"
        "    :cond_1\n"
        "    move-object v0, v2\n\n"
        "    :goto_0\n"
        "    iput-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    :cond_p1_has_o",
        label="MainFragment P1 preserve active dub o",
    )
    s = _sub_regex(
        s,
        r"(    check-cast v4, Lcom/transsion/moviedetailapi/bean/DubsInfo;\s+"
        r"invoke-virtual \{v4\}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId\(\)Ljava/lang/String;\s+"
        r"move-result-object v4\s+"
        r"iget-object v5, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n:Lcom/transsion/moviedetailapi/bean/Subject;\s+"
        r"if-eqz v5, :cond_4\s+"
        r"invoke-virtual \{v5\}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectId\(\)Ljava/lang/String;\s+"
        r"move-result-object v5\s+"
        r"goto :goto_1\s+"
        r":cond_4\s+move-object v5, v2\s+"
        r":goto_1\s+invoke-static \{v4, v5\}, Lkotlin/jvm/internal/Intrinsics;->c\(Ljava/lang/Object;Ljava/lang/Object;\)Z\s+"
        r"move-result v4\s+"
        r"if-eqz v4, :cond_3\s+"
        r"move-object v2, v3\s+"
        r":cond_5\s+check-cast v2, Lcom/transsion/moviedetailapi/bean/DubsInfo;\s+"
        r"if-eqz v2, :cond_6\s+"
        r"const/4 v0, 0x1\s+"
        r"invoke-virtual \{v2, v0\}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->setSelected\(Z\)V\s+"
        r"invoke-interface \{p1, v2\}, Ljava/util/List;->indexOf\(Ljava/lang/Object;\)I\s+move-result v1\s+"
        r":cond_6)",
        "    check-cast v4, Lcom/transsion/moviedetailapi/bean/DubsInfo;\n\n"
        "    const/4 v5, 0x0\n\n"
        "    invoke-virtual {v4, v5}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->setSelected(Z)V\n\n"
        "    invoke-virtual {v4}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId()Ljava/lang/String;\n\n"
        "    move-result-object v4\n\n"
        "    iget-object v5, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->c(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
        "    move-result v4\n\n"
        "    if-eqz v4, :cond_3\n\n"
        "    if-nez v2, :cond_3\n\n"
        "    move-object v2, v3\n\n"
        "    goto :cond_3\n\n"
        "    :cond_5\n"
        "    check-cast v2, Lcom/transsion/moviedetailapi/bean/DubsInfo;\n\n"
        "    if-eqz v2, :cond_6\n\n"
        "    const/4 v0, 0x1\n\n"
        "    invoke-virtual {v2, v0}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->setSelected(Z)V\n\n"
        "    invoke-interface {p1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I\n\n"
        "    move-result v1\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->s0()Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    move-result-object v3\n\n"
        "    const/4 v4, 0x0\n\n"
        "    if-eqz v3, :cond_p1_vm_sl0\n\n"
        "    invoke-virtual {v3}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->y()Landroidx/lifecycle/b0;\n\n"
        "    move-result-object v3\n\n"
        "    if-eqz v3, :cond_p1_vm_sl0\n\n"
        "    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n"
        "    move-result-object v3\n\n"
        "    check-cast v3, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\n\n"
        "    move-object v4, v3\n\n"
        "    :cond_p1_vm_sl0\n"
        "    invoke-static {v0, v2, v4}, Lapp/patches/downloader/DownloadSheetController;->syncActiveDubFromObserver(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/DubsInfo;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)V\n\n"
        "    :cond_6",
        label="MainFragment P1 sync selected dub & cache key",
    )
    s = _sub_regex(
        s,
        r"(    :cond_7\s+:goto_2\s+)(check-cast p1, Ljava/util/Collection;)",
        r"\g<1>iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-static {v0, p1, v1}, Lapp/patches/downloader/DownloadSheetController;->logDubListState(Ljava/lang/String;Ljava/util/List;I)V\n\n"
        r"    \g<2>",
        label="MainFragment P1 log dub list state",
    )
    s = _sub_regex(
        s,
        r"(    :cond_9\s+)(invoke-virtual \{p0\}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding\(\))",
        r"\g<1>iget-object p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-static {p1}, Lapp/patches/downloader/DownloadSheetController;->logDubEmptyReceived(Ljava/lang/String;)V\n\n"
        r"    \g<2>",
        label="MainFragment P1 log empty dubs",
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

    # 6. C1 & D1 (Audio language switch): unified onDubSelected -> updates ViewModel.y() on cache hit,
    #    clears selections/cards immediately, guards stale responses!
    s = _replace_method(
        s,
        ".method private static final C1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;Lcom/transsion/moviedetailapi/bean/DubsInfo;)Lkotlin/Unit;",
        ".method private static final C1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;Lcom/transsion/moviedetailapi/bean/DubsInfo;)Lkotlin/Unit;\n"
        "    .locals 0\n\n"
        "    invoke-direct {p0, p1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->onDubSelected(Lcom/transsion/moviedetailapi/bean/DubsInfo;)V\n\n"
        "    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object p0\n"
        ".end method",
    )

    s = _replace_method(
        s,
        ".method private static final D1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;ILcom/transsion/moviedetailapi/bean/DubsInfo;)Lkotlin/Unit;",
        ".method private static final D1(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;ILcom/transsion/moviedetailapi/bean/DubsInfo;)Lkotlin/Unit;\n"
        "    .locals 0\n\n"
        '    const-string p1, "item"\n\n'
        "    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
        "    invoke-direct {p0, p2}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->onDubSelected(Lcom/transsion/moviedetailapi/bean/DubsInfo;)V\n\n"
        "    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object p0\n"
        ".end method",
    )

    # 7. J1 (Season switch): cancel old work + clear old quality tabs + clear selections & old cards immediately!
    s = _sub_regex(
        s,
        r"(\.method private static final J1\([^\)]+\)Lkotlin/Unit;\s+\.locals \d+\s+)",
        r'\g<1>const-string v0, "season_switch"' "\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V\n\n"
        "    iget-object v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\n\n"
        '    const-string v2, "season_switch"\n\n'
        "    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->clearSelectionsAndCardsForSwitch(Lpy/a0;Ljava/util/List;Ljava/lang/String;)V\n\n"
        "    invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->clearChildFragments()V\n\n"
        "    const/4 v0, 0x0\n\n"
        "    iput-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->y:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;\n\n    ",
        label="MainFragment J1 cancelOldRequests & clearQualityTabs & clearSelections",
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
        "    invoke-static {v9}, Lapp/patches/downloader/DownloadSheetController;->createMainRetryListener(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)Landroid/view/View$OnClickListener;\n\n"
        "    move-result-object v4\n\n"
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
        "    iget-object v1, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->o:Ljava/lang/String;\n\n"
        "    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->s0()Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n"
        "    move-result-object v4\n\n"
        "    const/4 v5, 0x0\n\n"
        "    if-eqz v4, :cond_r1_log_vm0\n\n"
        "    invoke-virtual {v4}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->y()Landroidx/lifecycle/b0;\n\n"
        "    move-result-object v4\n\n"
        "    if-eqz v4, :cond_r1_log_vm0\n\n"
        "    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n"
        "    move-result-object v4\n\n"
        "    check-cast v4, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\n\n"
        "    move-object v5, v4\n\n"
        "    :cond_r1_log_vm0\n"
        "    iget v4, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    invoke-static {v1, v3, v5, v4}, Lapp/patches/downloader/DownloadSheetController;->logSeasonRenderState(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)V\n\n"
        "    sget-object v1, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;\n\n"
        '    move-result-object v1\n\n    const-string v4, "download_last_resolution"\n\n'
        "    const/4 v5, 0x0\n\n"
        "    invoke-virtual {v1, v4, v5}, Lcom/tencent/mmkv/MMKV;->getInt(Ljava/lang/String;I)I\n\n"
        "    move-result v1\n\n"
        "    iget-object v4, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->F:Ljava/lang/Integer;\n\n"
        "    if-eqz v4, :cond_r1_passed0\n\n"
        "    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I\n\n"
        "    move-result v4\n\n"
        "    goto :goto_r1_res_pick\n\n"
        "    :cond_r1_passed0\n"
        "    const/4 v4, 0x0\n\n"
        "    :goto_r1_res_pick\n"
        "    invoke-static {v11, v4, v1}, Lapp/patches/downloader/DownloadSheetController;->resolveInitialResolution(Lcom/transsion/moviedetailapi/bean/ResourcesSeason;II)I\n\n"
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
        r":cond_15\n    if-eqz p2, :cond_r1_empty_msg\n\n"
        "    iget-object v0, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->n:Lcom/transsion/moviedetailapi/bean/Subject;\n\n"
        "    if-eqz v0, :cond_r1_empty_msg\n\n"
        "    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Subject;->isMovieType()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_r1_empty_msg\n\n"
        "    new-instance v8, Ljava/util/ArrayList;\n\n"
        "    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V\n\n"
        "    goto/16 :cond_11\n\n"
        "    :cond_r1_empty_msg\n"
        "    invoke-virtual/range {p0 .. p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lpy/a0;\n\n"
        "    sget-object v1, Lnh/m;->a:Lnh/m;\n\n"
        "    invoke-virtual {v1}, Lnh/m;->e()Z\n\n"
        "    move-result v1\n\n"
        "    invoke-static {v9}, Lapp/patches/downloader/DownloadSheetController;->createMainRetryListener(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)Landroid/view/View$OnClickListener;\n\n"
        "    move-result-object v2\n\n"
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
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->onUserSelectedQuality(I)V\n\n"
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
        "    invoke-static {v9}, Lapp/patches/downloader/DownloadSheetController;->createMainRetryListener(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)Landroid/view/View$OnClickListener;\n\n"
        "    move-result-object v5\n\n"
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
        r"(    :cond_1\s+iget-object p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;)",
        r"\g<1>\n\n"
        "    invoke-static {p1}, Lapp/patches/downloader/DownloadSheetController;->shouldAllowDownloadTap(Ljava/util/List;)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_miku_tap_ok\n\n"
        "    return-void\n\n"
        "    :cond_miku_tap_ok",
        label="MainFragment O1 double-tap guard",
    )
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
    s = _sub_regex(
        s,
        r"(    invoke-virtual \{v3, v4, v1, v2\}, Landroid/view/View;->postDelayed\(Ljava/lang/Runnable;J\)Z\s+:cond_8)",
        "    :cond_8",
        label="MainFragment T1 remove premature postDelayed(h2)",
    )
    return _hook_method_void_returns(
        s,
        ".method public onResume()V",
        2,
        lambda n: "",
        lambda n: (
            f"    invoke-virtual {{p0}}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
            f"    move-result-object v{n}\n\n"
            f"    check-cast v{n}, Lpy/a0;\n\n"
            f"    if-eqz v{n}, :cond_res_oled_done\n\n"
            f"    iget-object v{n + 1}, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->E:Ljava/util/concurrent/CopyOnWriteArrayList;\n\n"
            f"    invoke-static {{v{n}, v{n + 1}}}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V\n\n"
            f"    iget-object v{n}, v{n}, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;\n\n"
            f"    invoke-static {{v{n}}}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V\n\n"
            f"    :cond_res_oled_done"
        ),
    )


def _transform_main_dialog(s: str) -> str:
    s = _sub_regex(
        s,
        r"(    invoke-virtual \{p0, v2\}, Landroidx/fragment/app/DialogFragment;->setCancelable\(Z\)V)",
        r"\g<1>\n\n"
        "    invoke-static {p0, p1}, Lapp/patches/downloader/DownloadSheetController;->syncBatchFetchingDialogCancelable(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;I)V",
        label="MainDialog B0 cancelable during batch Fetching",
    )
    s = _sub_regex(
        s,
        r"(    :cond_0\s+iget p3, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->d:I)",
        r"\g<1>",
        label="MainDialog y0 sanity",
    )
    s = _sub_regex(
        s,
        r"(    if-ne p1, p3, :cond_0\s+)"
        r"(sget-object v0, Llg/a;->a:Llg/a\$a;\s+const/4 v4, 0x4\s+const/4 v5, 0x0\s+const-string v1, \"DownloadReDetectorMainDialog\"\s+const-string v2, \"back click~  anima do nothing\")",
        r"\g<1>invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->handleFetchingBackKey(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_miku_back_keep\n\n"
        "    return p2\n\n"
        "    :cond_miku_back_keep\n"
        r"    \g<2>",
        label="MainDialog y0 allow Back to close Fetching",
    )
    return _sub_regex(
        s,
        r"(    invoke-super \{p0, p1\}, Lcom/transsion/baseui/dialog/BaseDialog;->onDismiss\(Landroid/content/DialogInterface;\)V)",
        r"\g<1>\n\n"
        "    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->onBatchFetchingDismissed(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;)V",
        label="MainDialog onDismiss cancel pending batch Fetching",
    )


def _transform_analysing_runnable(s: str) -> str:
    return _sub_regex(
        s,
        r"(    add-int/lit8 v1, v1, 0x1\s+)"
        r"(invoke-static \{v0, v1\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorAnalysingFragment;->Y0\(Lcom/transsnet/downloader/fragment/DownloadReDetectorAnalysingFragment;I\)V)",
        r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isBatchResolveActive()Z\n\n"
        "    move-result v2\n\n"
        "    if-eqz v2, :cond_miku_legacy_cap\n\n"
        "    const/16 v2, 0x5a\n\n"
        "    if-le v1, v2, :cond_miku_legacy_cap\n\n"
        "    move v1, v2\n\n"
        "    :cond_miku_legacy_cap\n"
        r"    \g<2>",
        label="AnalysingFragment runnable hold progress below 100 while resolving",
    )


def _transform_download_manager_api(s: str) -> str:
    return _sub_regex(
        s,
        r"(\.method private static final E0\(Lcom/transsion/baselib/db/download/DownloadBean;Ljava/lang/String;ILandroidx/fragment/app/FragmentActivity;\)V\s+)"
        r"\.locals 0",
        r"\g<1>.locals 1\n\n"
        "    invoke-static {p3}, Lapp/patches/downloader/DownloadSheetController;->canShowTipsHost(Landroidx/fragment/app/FragmentActivity;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_miku_skip_tips\n\n"
        "    goto :cond_miku_show_tips\n\n"
        "    :cond_miku_skip_tips\n"
        "    return-void\n\n"
        "    :cond_miku_show_tips",
        label="DownloadManagerApi E0 foreground activity guard",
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
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1.smali",
            _transform_vm_season_flow_outer,
            "VM seasonInfo tag collector subject & gen",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$a.smali",
            _transform_vm_season_collector,
            "VM seasonInfo collector late-drop guard",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$1.smali",
            _transform_vm_simple_flow_gen_guard("DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$1", "SEASON"),
            "VM seasonInfo stale drop",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourceAllLangInfo$1$1.smali",
            _transform_vm_simple_flow_gen_guard("DownloadResourcesDetectorViewModel$getResourceAllLangInfo$1$1", "DUB", "getDubGeneration"),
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
            "DownloadResolutionTabView silent tab sync & segmented/pill UI",
        ),
        (
            "com/transsnet/downloader/adapter/r.smali",
            _transform_resolution_adapter,
            "Quality segmented pill adapter item UI",
        ),
        (
            "com/transsnet/downloader/adapter/e.smali",
            _transform_picker_option_adapter,
            "Dub picker option card neutral OLED styling",
        ),
        (
            "com/transsnet/downloader/adapter/s.smali",
            _transform_picker_option_adapter,
            "Season picker option card neutral OLED styling",
        ),
        (
            "com/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog.smali",
            _transform_picker_fragment,
            "Dub picker drag-to-dismiss & neutral OLED theme",
        ),
        (
            "com/transsnet/downloader/dialog/DownloadSeasonsSelectFragment.smali",
            _transform_picker_fragment,
            "Season picker drag-to-dismiss & neutral OLED theme",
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
        (
            "com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali",
            _transform_main_dialog,
            "MainDialog cancelable & dismiss cancellation for batch Fetching",
        ),
        (
            "com/transsnet/downloader/fragment/DownloadReDetectorAnalysingFragment$runnable$1.smali",
            _transform_analysing_runnable,
            "AnalysingFragment hold progress below 100 while resolving",
        ),
        (
            "com/transsnet/downloader/DownloadManagerApi.smali",
            _transform_download_manager_api,
            "DownloadManagerApi foreground activity guard before DownloadingTipsDialogFragment",
        ),
    ]
    for rel, fn, tag in targets:
        if _patch_file(_find_smali(root, rel), fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(f"  -> Download sheet fix applied ({patched} files updated)")
    return patched > 0
