"""Diagnostic logging hook for Miku Download sheet latency & quality switching.

Logs ONLY sanitized URL paths/query keys (never tokens, cookies, signatures, or
auth headers) under logcat tag ``MikuDLDiag``:
- Network start/clock, total/apply/proceed/repair durations, HTTP codes, errors
- H5 resolver per-request timings & HTTP codes inside repairDownloadResponse
- DownloadSpeedHelper cache hit/miss/join, block/chunk timings, api.g timings, prefetch timings
- DownloadResourcesDetectorViewModel request start/end/error timings
- DownloadReDetectorGroupMainFragment & DownloadReDetectorGroupFragment parse/bind/render timings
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


def _patch_file(
    path: Path,
    transform: Callable[[str], str],
    verbose: bool,
    tag: str,
) -> bool:
    orig = path.read_text(encoding="utf-8")
    updated = transform(orig)
    if updated == orig:
        return False
    path.write_text(updated, encoding="utf-8")
    if verbose:
        print(f"    [diag] {tag} ({path.name})")
    return True


def _sub_regex(text: str, pattern: str, repl: str, label: str, count: int = 1) -> str:
    new_text, n = re.subn(pattern, repl, text, count=count)
    if n == 0:
        raise RuntimeError(f"Diagnostic hook anchor not found: {label}")
    return new_text


def _transform_dynamic_host_interceptor(s: str) -> str:
    if "DownloadDiagLog;->interceptWithDiag" in s:
        return s
    return _sub_regex(
        s,
        r"invoke-static \{v0\}, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->apply\(Lokhttp3/Request;\)Lokhttp3/Request;\s+"
        r"move-result-object v0\s+"
        r"move-object v6, p1\s+"
        r"invoke-interface \{p1, v0\}, Lokhttp3/Interceptor\$Chain;->proceed\(Lokhttp3/Request;\)Lokhttp3/Response;\s+"
        r"move-result-object p1\s+"
        r"invoke-static \{v6, v0, p1\}, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->applyResponse\(Lokhttp3/Interceptor\$Chain;Lokhttp3/Request;Lokhttp3/Response;\)Lokhttp3/Response;\s+"
        r"move-result-object p1",
        "invoke-static {p1, v0}, Lapp/patches/downloader/DownloadDiagLog;->interceptWithDiag(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;)Lokhttp3/Response;\n\n"
        "    move-result-object p1",
        label="xg/c DynamicHostInterceptor interceptWithDiag",
    )


def _transform_playback_request_patch(s: str) -> str:
    if "DownloadDiagLog;->endRepairResp" in s:
        return s
    s = _sub_regex(
        s,
        r"(:goto_1\s+)(invoke-virtual \{p2\}, Lokhttp3/Response;->isSuccessful\(\)Z)",
        r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->beginRepair()V\n\n    \g<2>",
        label="PlaybackRequestPatch beginRepair",
    )
    return _sub_regex(
        s,
        r"(:goto_2\s+)"
        r"invoke-static \{p1, p2, p0\}, Lcom/mymovie/playbackfix/H5StreamResolver;->repairDownloadResponse\(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/String;\)Lokhttp3/Response;\s+"
        r"move-result-object p0\s+"
        r"return-object p0",
        r"\g<1>invoke-static {p1, p2, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->repairDownloadResponse(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {p0}, Ljava/lang/String;->length()I\n\n"
        "    move-result v1\n\n"
        "    invoke-static {p1, p2, v0, v1}, Lapp/patches/downloader/DownloadDiagLog;->endRepairResp(Lokhttp3/Request;Lokhttp3/Response;Lokhttp3/Response;I)V\n\n"
        "    return-object v0",
        label="PlaybackRequestPatch endRepairResp",
    )


def _transform_h5_stream_resolver(s: str) -> str:
    if "DownloadDiagLog;->executeH5CallWithDiag" in s:
        return s
    return _sub_regex(
        s,
        r"(sget-object p1, Lcom/mymovie/playbackfix/H5StreamResolver;->API_CLIENT:Lokhttp3/OkHttpClient;\s+)"
        r"invoke-virtual \{p1, p0\}, Lokhttp3/OkHttpClient;->newCall\(Lokhttp3/Request;\)Lokhttp3/Call;\s+"
        r"move-result-object p0\s+"
        r"invoke-interface \{p0\}, Lokhttp3/Call;->execute\(\)Lokhttp3/Response;\s+"
        r"move-result-object p0",
        r"\g<1>invoke-static {p1, p0}, Lapp/patches/downloader/DownloadDiagLog;->executeH5CallWithDiag(Lokhttp3/OkHttpClient;Lokhttp3/Request;)Lokhttp3/Response;\n\n"
        "    move-result-object p0",
        label="H5StreamResolver executeH5CallWithDiag",
    )


def _transform_download_speed_helper(s: str) -> str:
    if "DownloadDiagLog" in s:
        return s
    if "DownloadDiagLog;->beginFetchBlock" not in s:
        s = _sub_regex(
            s,
            r"(\.method public static fetchBlockBlocking\([^\)]+\)Lcom/tn/lib/net/bean/BaseDto;\s+"
            r"\.locals 13[\s\S]*?)(const/4 v12, 0x1\s+"
            r"move-object v0, p0[\s\S]*?"
            r"invoke-static/range \{v0 \.\. v12\}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchBlockInternal\([^\)]+\)Lcom/tn/lib/net/bean/BaseDto;\s+"
            r"move-result-object p0\s+)"
            r"return-object p0",
            r"\g<1>move-object/from16 v0, p1\n\n"
            "    move/from16 v1, p9\n\n"
            "    move/from16 v2, p8\n\n"
            "    move/from16 v3, p7\n\n"
            "    move/from16 v4, p10\n\n"
            "    move/from16 v5, p11\n\n"
            "    const/4 v6, -0x1\n\n"
            "    invoke-static/range {v0 .. v6}, Lapp/patches/downloader/DownloadDiagLog;->beginFetchBlock(Ljava/lang/String;IIIIII)V\n\n"
            r"    \g<2>move-object/from16 v0, p1" "\n\n"
            "    move/from16 v1, p9\n\n"
            "    move/from16 v2, p8\n\n"
            "    move-object/from16 v3, p0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    invoke-static {v0, v1, v2, v3, v4}, Lapp/patches/downloader/DownloadDiagLog;->endFetchBlock(Ljava/lang/String;IILcom/tn/lib/net/bean/BaseDto;Z)V\n\n"
            "    return-object p0",
            label="DownloadSpeedHelper fetchBlockBlocking",
        )

    if "DownloadDiagLog;->beginApiG" not in s:
        s = _sub_regex(
            s,
            r"(\.method private static invokeApiSingle\([^\)]+\)Lcom/tn/lib/net/bean/BaseDto;\s+)\.locals 23",
            r"\g<1>.locals 31",
            label="DownloadSpeedHelper invokeApiSingle locals",
        )
        s = _sub_regex(
            s,
            r"(:goto_3\s+const/4 v0, 0x2\s+if-ge v11, v0, :cond_d\s+)",
            r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->beginApiG()V\n\n    ",
            label="DownloadSpeedHelper beginApiG",
        )
        s = _sub_regex(
            s,
            r"(if-eqz v0, :cond_9\s+(?:\.line \d+\s+)?)return-object v11(\s+(?:\.line \d+\s+)?:cond_9)",
            r"\g<1>move/from16 v23, v10\n\n"
            "    move/from16 v24, v1\n\n"
            "    move/from16 v25, v12\n\n"
            "    move/from16 v26, v9\n\n"
            "    move/from16 v27, v13\n\n"
            "    move/from16 v28, v14\n\n"
            "    move-object/from16 v29, v11\n\n"
            "    const/16 v30, 0x0\n\n"
            "    invoke-static/range {v23 .. v30}, Lapp/patches/downloader/DownloadDiagLog;->endApiG(IIIIIILcom/tn/lib/net/bean/BaseDto;Ljava/lang/Throwable;)V\n\n"
            r"    return-object v11\g<2>",
            label="DownloadSpeedHelper endApiG ok",
        )
        s = _sub_regex(
            s,
            r"(invoke-static \{v4, v0\}, Landroid/util/Log;->w\(Ljava/lang/String;Ljava/lang/String;\)I[\s\S]*?:goto_10\s+)(goto/16 :goto_15)",
            r"\g<1>move/from16 v23, v10\n\n"
            "    move/from16 v24, v1\n\n"
            "    move/from16 v25, v12\n\n"
            "    move/from16 v26, v9\n\n"
            "    move/from16 v27, v13\n\n"
            "    move/from16 v28, v14\n\n"
            "    move-object/from16 v29, v17\n\n"
            "    const/16 v30, 0x0\n\n"
            "    invoke-static/range {v23 .. v30}, Lapp/patches/downloader/DownloadDiagLog;->endApiG(IIIIIILcom/tn/lib/net/bean/BaseDto;Ljava/lang/Throwable;)V\n\n"
            r"    \g<2>",
            label="DownloadSpeedHelper endApiG non-ok",
        )
        s = _sub_regex(
            s,
            r"(:goto_14\s+)(new-instance v5, Ljava/lang/StringBuilder;)",
            r"\g<1>move/from16 v23, v10\n\n"
            "    move/from16 v24, v1\n\n"
            "    move/from16 v25, v12\n\n"
            "    move/from16 v26, v9\n\n"
            "    move/from16 v27, v13\n\n"
            "    move/from16 v28, v14\n\n"
            "    const/16 v29, 0x0\n\n"
            "    move-object/from16 v30, v0\n\n"
            "    invoke-static/range {v23 .. v30}, Lapp/patches/downloader/DownloadDiagLog;->endApiG(IIIIIILcom/tn/lib/net/bean/BaseDto;Ljava/lang/Throwable;)V\n\n"
            r"    \g<2>",
            label="DownloadSpeedHelper endApiG err",
        )

    if "DownloadDiagLog;->logKeyEvent" not in s:
        s = _sub_regex(
            s,
            r"(if-eqz p9, :cond_0\s+(?:\.line \d+\s+)?)(iget-object p0, p9, Lapp/patches/downloader/DownloadSpeedHelper\$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;\s+return-object p0)",
            r'\g<1>const-string v0, "HIT_EXACT"\n\n'
            "    invoke-static {v0, p8}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V\n\n"
            r"    \g<2>",
            label="DownloadSpeedHelper logKeyEvent HIT_EXACT",
        )
        s = _sub_regex(
            s,
            r"(if-eqz p1, :cond_3\s+(?:\.line \d+\s+)?)(iget-object p0, p1, Lapp/patches/downloader/DownloadSpeedHelper\$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;\s+return-object p0)",
            r'\g<1>const-string v0, "HIT_LOOSE"\n\n'
            "    invoke-static {v0, p8}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V\n\n"
            r"    \g<2>",
            label="DownloadSpeedHelper logKeyEvent HIT_LOOSE",
        )
        s = _sub_regex(
            s,
            r"(if-eqz p1, :cond_9)",
            "if-eqz p1, :cond_miss_cache",
            label="DownloadSpeedHelper tryGetCachedOrJoinBlocking branch miss",
        )
        s = _sub_regex(
            s,
            r"(iget-object p0, p1, Lapp/patches/downloader/DownloadSpeedHelper\$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;\s+"
            r"invoke-virtual \{p0, p10\}, Ljava/util/concurrent/CompletableFuture;->complete\(Ljava/lang/Object;\)Z\s+(?:\.line \d+\s+)?)"
            r"return-object p10",
            r'\g<1>const-string v0, "JOIN_CANCEL"\n\n'
            "    invoke-static {v0, p8}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V\n\n"
            "    return-object p10",
            label="DownloadSpeedHelper logKeyEvent JOIN_CANCEL",
        )
        s = _sub_regex(
            s,
            r"(:cond_7\s+(?:\.line \d+\s+)?)(:try_start_0\s+iget-object p0, p1, Lapp/patches/downloader/DownloadSpeedHelper\$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;)",
            r"\g<1>invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->beginJoin()V\n\n    \g<2>",
            label="DownloadSpeedHelper beginJoin",
        )
        s = _sub_regex(
            s,
            r"(if-eqz p0, :cond_8\s+(?:\.line \d+\s+)?)(return-object p0)",
            r'\g<1>const-string v0, "JOIN_OK"\n\n'
            "    invoke-static {v0, p8, p0}, Lapp/patches/downloader/DownloadDiagLog;->endJoinKey(Ljava/lang/String;Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V\n\n"
            r"    \g<2>",
            label="DownloadSpeedHelper endJoinKey JOIN_OK",
        )
        s = _sub_regex(
            s,
            r"(:cond_8\s+(?:\.line \d+\s+)?)(goto :goto_1)",
            r'\g<1>const-string v0, "JOIN_NULL"\n\n'
            "    const/4 v1, 0x0\n\n"
            "    invoke-static {v0, p8, v1}, Lapp/patches/downloader/DownloadDiagLog;->endJoinKey(Ljava/lang/String;Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V\n\n"
            r"    \g<2>",
            label="DownloadSpeedHelper endJoinKey JOIN_NULL",
        )
        s = _sub_regex(
            s,
            r"(const-string p1, \"DL_SPEED\"\s+invoke-static \{p1, p0\}, Landroid/util/Log;->w\(Ljava/lang/String;Ljava/lang/String;\)I\s+(?:\.line \d+\s+)?)(:cond_9\s+(?:\.line \d+\s+)?:goto_1\s+)(return-object p10)",
            r'\g<1>const-string v0, "JOIN_ERR"\n\n'
            "    const/4 v1, 0x0\n\n"
            "    invoke-static {v0, p8, v1}, Lapp/patches/downloader/DownloadDiagLog;->endJoinKey(Ljava/lang/String;Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V\n\n"
            "    goto :goto_1\n\n"
            "    :cond_miss_cache\n"
            '    const-string v0, "MISS"\n\n'
            "    invoke-static {v0, p8}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V\n\n"
            r"    \g<2>\g<3>",
            label="DownloadSpeedHelper endJoinKey JOIN_ERR & MISS",
        )
    return s


def _transform_prefetch_task(s: str) -> str:
    if "DownloadDiagLog" in s or "DownloadDiagLog;->beginPrefetch" in s:
        return s
    s = _sub_regex(
        s,
        r"(const/4 v15, 0x0\s+)(invoke-static/range \{v3 \.\. v15\}, Lapp/patches/downloader/DownloadSpeedHelper;->access\$300)",
        r"\g<1>invoke-static {v4, v12, v11}, Lapp/patches/downloader/DownloadDiagLog;->beginPrefetch(Ljava/lang/String;II)V\n\n    \g<2>",
        label="PrefetchTask beginPrefetch",
    )
    s = _sub_regex(
        s,
        r"(invoke-virtual \{v3, v0\}, Ljava/util/concurrent/CompletableFuture;->complete\(Ljava/lang/Object;\)Z\s+)(:try_end_3)",
        r'\g<1>const-string v0, "OK"\n\n'
        "    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;\n\n"
        "    iget v12, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I\n\n"
        "    iget v11, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I\n\n"
        "    move-object/from16 v3, v16\n\n"
        "    invoke-static {v0, v4, v12, v11, v3}, Lapp/patches/downloader/DownloadDiagLog;->endPrefetch(Ljava/lang/String;Ljava/lang/String;IILcom/tn/lib/net/bean/BaseDto;)V\n\n"
        r"    \g<2>",
        label="PrefetchTask endPrefetch OK",
    )
    s = _sub_regex(
        s,
        r"(:cond_5\s+:try_start_4\s+)(iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper\$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper\$InFlightHandle;)",
        r'\g<1>const-string v0, "EMPTY"\n\n'
        "    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;\n\n"
        "    iget v12, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I\n\n"
        "    iget v11, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I\n\n"
        "    move-object/from16 v3, v16\n\n"
        "    invoke-static {v0, v4, v12, v11, v3}, Lapp/patches/downloader/DownloadDiagLog;->endPrefetch(Ljava/lang/String;Ljava/lang/String;IILcom/tn/lib/net/bean/BaseDto;)V\n\n"
        r"    \g<2>",
        label="PrefetchTask endPrefetch EMPTY",
    )
    return _sub_regex(
        s,
        r"(:catchall_0\s+move-exception v0[\s\S]*?:try_start_5\s+)(iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper\$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper\$InFlightHandle;)",
        r'\g<1>const-string v0, "ERR"\n\n'
        "    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;\n\n"
        "    iget v12, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I\n\n"
        "    iget v11, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I\n\n"
        "    const/4 v3, 0x0\n\n"
        "    invoke-static {v0, v4, v12, v11, v3}, Lapp/patches/downloader/DownloadDiagLog;->endPrefetch(Ljava/lang/String;Ljava/lang/String;IILcom/tn/lib/net/bean/BaseDto;)V\n\n"
        r"    \g<2>",
        label="PrefetchTask endPrefetch ERR",
    )


def _transform_vm_simple_flow(
    cls_tail: str,
    begin_method: str,
    end_method: str,
    bean_type: str,
) -> Callable[[str], str]:
    def _fn(s: str) -> str:
        if f"DownloadDiagLog;->{begin_method}" in s:
            return s
        s = _sub_regex(
            s,
            rf"(invoke-interface \{{p1, v5, v6, p0\}}, Lqy/a;->[bc]\(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;\)Ljava/lang/Object;)",
            rf"invoke-static {{v6}}, Lapp/patches/downloader/DownloadDiagLog;->{begin_method}(Ljava/lang/String;)V\n\n    \g<1>",
            label=f"{cls_tail} {begin_method}",
        )
        escaped_tail = re.escape(cls_tail)
        s = _sub_regex(
            s,
            rf"(const/4 v5, 0x0\s+if-nez v4, :cond_5\s+)(iput-object v5, p0, Lcom/transsnet/downloader/viewmodel/{escaped_tail};->L\$0:Ljava/lang/Object;)",
            rf"\g<1>iget-object v4, p0, Lcom/transsnet/downloader/viewmodel/{cls_tail};->$subjectId:Ljava/lang/String;\n\n"
            rf"    invoke-static {{v4, v5}}, Lapp/patches/downloader/DownloadDiagLog;->{end_method}(Ljava/lang/String;{bean_type})V\n\n"
            r"    \g<2>",
            label=f"{cls_tail} {end_method} null",
        )
        return _sub_regex(
            s,
            r"(:cond_5\s+invoke-virtual \{p1\}, Lcom/tn/lib/net/bean/BaseDto;->getData\(\)Ljava/lang/Object;\s+move-result-object p1\s+)",
            rf"\g<1>iget-object v4, p0, Lcom/transsnet/downloader/viewmodel/{cls_tail};->$subjectId:Ljava/lang/String;\n\n"
            rf"    move-object v6, p1\n\n"
            rf"    check-cast v6, {bean_type}\n\n"
            rf"    invoke-static {{v4, v6}}, Lapp/patches/downloader/DownloadDiagLog;->{end_method}(Ljava/lang/String;{bean_type})V\n\n    ",
            label=f"{cls_tail} {end_method} ok",
        )

    return _fn


def _transform_vm_download_list(s: str) -> str:
    if "DownloadDiagLog;->beginVmList" in s:
        return s
    s = _sub_regex(
        s,
        r"(iget v10, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel\$getDownloadList\$1\$1;->\$epTo:I\s+)"
        r"(invoke-static/range \{v0 \.\. v10\}, Lapp/patches/downloader/DownloadSpeedHelper;->tryGetCachedOrJoinBlocking)",
        r"\g<1>invoke-static {v0, v8, v7, v9, v10}, Lapp/patches/downloader/DownloadDiagLog;->beginVmList(Ljava/lang/String;IIII)V\n\n    \g<2>",
        label="getDownloadList beginVmList",
    )
    s = _sub_regex(
        s,
        r"(if-nez v0, :cond_dto_ok\s+move-object/from16 v3, p0\s+const/4 v4, 0x0\s+)",
        r"\g<1>invoke-static {v4}, Lapp/patches/downloader/DownloadDiagLog;->endVmList(Lcom/transsnet/downloader/bean/DownloadListBean;)V\n\n    ",
        label="getDownloadList endVmList null dto",
    )
    s = _sub_regex(
        s,
        r"(const/4 v4, 0x0\s+if-nez v3, :cond_5\s+move-object/from16 v3, p0\s+)",
        r"\g<1>invoke-static {v4}, Lapp/patches/downloader/DownloadDiagLog;->endVmList(Lcom/transsnet/downloader/bean/DownloadListBean;)V\n\n    ",
        label="getDownloadList endVmList non-0 code",
    )
    return _sub_regex(
        s,
        r"(:cond_5\s+move-object/from16 v3, p0\s+invoke-virtual \{v0\}, Lcom/tn/lib/net/bean/BaseDto;->getData\(\)Ljava/lang/Object;\s+move-result-object v0\s+)",
        r"\g<1>move-object v5, v0\n\n"
        "    check-cast v5, Lcom/transsnet/downloader/bean/DownloadListBean;\n\n"
        "    invoke-static {v5}, Lapp/patches/downloader/DownloadDiagLog;->endVmList(Lcom/transsnet/downloader/bean/DownloadListBean;)V\n\n    ",
        label="getDownloadList endVmList ok",
    )


def _transform_vm_catch(op_name: str) -> Callable[[str], str]:
    def _fn(s: str) -> str:
        if "DownloadDiagLog;->logFlowError" in s:
            return s
        return _sub_regex(
            s,
            r"(\.method public final invoke\(Lkotlinx/coroutines/flow/c;Ljava/lang/Throwable;Lkotlin/coroutines/Continuation;\)Ljava/lang/Object;\s+)\.locals 0(\s+)",
            rf'\g<1>.locals 1\g<2>const-string v0, "{op_name}"\n\n'
            "    invoke-static {v0, p2}, Lapp/patches/downloader/DownloadDiagLog;->logFlowError(Ljava/lang/String;Ljava/lang/Throwable;)V\n\n    ",
            label=f"catch logFlowError {op_name}",
        )

    return _fn


def _transform_main_fragment(s: str) -> str:
    if "DownloadDiagLog;->logMainResBind" in s:
        return s
    s = _sub_regex(
        s,
        r"(\.method private static final H1\([^\)]+\)Lkotlin/Unit;\s+\.locals \d+[\s\S]*?invoke-direct \{p0, v0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->b2\(I\)V\s+)",
        r'\g<1>const-string v1, "QUALITY_CLICK"\n\n'
        "    const/4 v2, 0x0\n\n"
        "    invoke-static {v1, v0, p1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logUiAction(Ljava/lang/String;IIZ)V\n\n    ",
        label="MainFragment H1 QUALITY_CLICK",
    )
    s = _sub_regex(
        s,
        r"(\.method private static final P1\([^\)]+\)Lkotlin/Unit;\s+\.locals \d+\s+)",
        r"\g<1>invoke-static {p1}, Lapp/patches/downloader/DownloadDiagLog;->logDubBind(Lcom/transsion/moviedetailapi/bean/DubsInfoData;)V\n\n    ",
        label="MainFragment P1 logDubBind",
    )
    s = _sub_regex(
        s,
        r"(\.method private static final R1\([^\)]+\)Lkotlin/Unit;\s+\.locals \d+\s+move-object/from16 v9, p0\s+move/from16 v0, p1\s+)",
        r"\g<1>move-object/from16 v1, p2\n\n"
        "    iget v2, v9, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->A:I\n\n"
        "    move/from16 v3, p1\n\n"
        "    invoke-static {v1, v2, v3}, Lapp/patches/downloader/DownloadDiagLog;->logSeasonBind(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;II)V\n\n    ",
        label="MainFragment R1 logSeasonBind",
    )
    s = _sub_regex(
        s,
        r"(\.method private final V1\(Lcom/transsnet/downloader/bean/DownloadListBean;\)V\s+\.locals \d+\s+move-object/from16 v9, p0\s+)",
        r"\g<1>move-object/from16 v0, p1\n\n"
        "    invoke-static {v0}, Lapp/patches/downloader/DownloadDiagLog;->logMainResBind(Lcom/transsnet/downloader/bean/DownloadListBean;)V\n\n    ",
        label="MainFragment V1 logMainResBind",
    )
    s = _sub_regex(
        s,
        r"(\.method private final d2\(IILjava/lang/String;Ljava/lang/Integer;IZ\)V\s+\.locals \d+\s+)",
        r'\g<1>const-string v0, "SWITCH_FRAG"\n\n'
        "    invoke-static {v0, p1, p5, p6}, Lapp/patches/downloader/DownloadDiagLog;->logUiAction(Ljava/lang/String;IIZ)V\n\n    ",
        label="MainFragment d2 SWITCH_FRAG",
    )
    return s


def _transform_group_fragment(s: str) -> str:
    if "DownloadDiagLog;->markRenderDone" in s:
        return s
    s = _sub_regex(
        s,
        r"(\.method private static final i1\([^\)]+\)Lkotlin/Unit;[\s\S]*?const/4 v1, 0x0\s+if-nez p1, :cond_3\s+)",
        r"\g<1>iget v2, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->m:I\n\n"
        "    iget v3, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->s:I\n\n"
        "    iget-object v4, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->l:Lcom/transsnet/downloader/adapter/g;\n\n"
        "    if-eqz v4, :cond_diag_cnt0\n\n"
        "    invoke-virtual {v4}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;\n\n"
        "    move-result-object v4\n\n"
        "    if-eqz v4, :cond_diag_cnt0\n\n"
        "    invoke-interface {v4}, Ljava/util/List;->size()I\n\n"
        "    move-result v4\n\n"
        "    goto :goto_diag_cnt\n\n"
        "    :cond_diag_cnt0\n"
        "    const/4 v4, -0x1\n\n"
        "    :goto_diag_cnt\n"
        "    sget-object v5, Lnh/m;->a:Lnh/m;\n\n"
        "    invoke-virtual {v5}, Lnh/m;->e()Z\n\n"
        "    move-result v5\n\n"
        "    invoke-static {v2, v3, v4, v5}, Lapp/patches/downloader/DownloadDiagLog;->logGroupNull(IIIZ)V\n\n    ",
        label="GroupFragment i1 logGroupNull",
    )
    s = _sub_regex(
        s,
        r"(sget-object v6, Lcom/transsnet/downloader/util/DownloadUtil;->a:Lcom/transsnet/downloader/util/DownloadUtil;)",
        "move-object/from16 v3, p1\n\n"
        "    invoke-static {v3}, Lapp/patches/downloader/DownloadDiagLog;->markParseStart(Lcom/transsnet/downloader/bean/DownloadListBean;)V\n\n    \\g<1>",
        label="GroupFragment i1 markParseStart",
    )
    return _sub_regex(
        s,
        r"(invoke-direct \{v0, v1, v2\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->y1\(Ljava/util/List;Z\)V)",
        "invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->markParseDone()V\n\n"
        r"    \g<1>" "\n\n"
        "    iget v3, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->m:I\n\n"
        "    iget v4, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->s:I\n\n"
        "    invoke-virtual {v0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object v5\n\n"
        "    check-cast v5, Lpy/z;\n\n"
        "    if-eqz v5, :cond_diag_rv0\n\n"
        "    iget-object v5, v5, Lpy/z;->d:Landroidx/recyclerview/widget/RecyclerView;\n\n"
        "    goto :goto_diag_rv\n\n"
        "    :cond_diag_rv0\n"
        "    const/4 v5, 0x0\n\n"
        "    :goto_diag_rv\n"
        "    invoke-static {v3, v4, v1, v5}, Lapp/patches/downloader/DownloadDiagLog;->markRenderDone(IILjava/util/List;Landroid/view/View;)V",
        label="GroupFragment i1 markParseDone & markRenderDone",
    )


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    targets = [
        ("xg/c.smali", _transform_dynamic_host_interceptor, "DynamicHostInterceptor HTTP timing & errors"),
        ("com/mymovie/playbackfix/PlaybackRequestPatch.smali", _transform_playback_request_patch, "PlaybackRequestPatch repairDownloadResponse timing"),
        ("com/mymovie/playbackfix/H5StreamResolver.smali", _transform_h5_stream_resolver, "H5StreamResolver H5 call timing & errors"),
        ("app/patches/downloader/DownloadSpeedHelper.smali", _transform_download_speed_helper, "DownloadSpeedHelper cache/join/block/api.g timing"),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourceAllLangInfo$1$1.smali",
            _transform_vm_simple_flow(
                "DownloadResourcesDetectorViewModel$getResourceAllLangInfo$1$1",
                "beginVmDub",
                "endVmDub",
                "Lcom/transsion/moviedetailapi/bean/DubsInfoData;",
            ),
            "VM dubInfo timing",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$1.smali",
            _transform_vm_simple_flow(
                "DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$1",
                "beginVmSeason",
                "endVmSeason",
                "Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;",
            ),
            "VM seasonInfo timing",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1.smali",
            _transform_vm_download_list,
            "VM downloadList timing",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourceAllLangInfo$1$2.smali",
            _transform_vm_catch("dubInfo"),
            "VM dubInfo error logging",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getResourcesSeasonInfo$1$2.smali",
            _transform_vm_catch("seasonInfo"),
            "VM seasonInfo error logging",
        ),
        (
            "com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$2.smali",
            _transform_vm_catch("downloadList"),
            "VM downloadList error logging",
        ),
        (
            "com/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment.smali",
            _transform_main_fragment,
            "DownloadReDetectorGroupMainFragment UI actions & binds",
        ),
        (
            "com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali",
            _transform_group_fragment,
            "DownloadReDetectorGroupFragment parse & render timing",
        ),
    ]

    for rel_path, fn, tag in targets:
        if _patch_file(_find_smali(root, rel_path), fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(f"  -> Download diagnostics logging (MikuDLDiag) applied ({patched} files updated)")
    return patched > 0
