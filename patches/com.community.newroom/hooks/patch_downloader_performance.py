#!/usr/bin/env python3
"""
Independent hook: downloader_parallel_and_speed

Eliminates artificial download speed throttling (0.3x ratio & Thread.sleep),
raises OkHttp per-host request limits for multi-stream CDN downloads, scales
DownloadExecutor thread pool capacity, and enables 3 simultaneous video
downloads instead of 1-at-a-time sequential queueing.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


DEFAULT_PARALLEL_VIDEOS = 2
THREADS_PER_VIDEO = 2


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


def _transform_download_config(text: str) -> Optional[str]:
    marker = "# miku_parallel_unthrottled_config"
    if marker in text:
        return None
    updated = text

    # 1. Default max concurrent downloads (d) = 3 and per-video threads (e) = 3
    init_old = (
        "    const/4 v0, 0x1\n\n"
        "    iput v0, p0, Loy/c;->d:I\n\n"
        "    sget-object v0, Lcom/transsnet/downloader/core/thread/DownloadExecutor;->a:Lcom/transsnet/downloader/core/thread/DownloadExecutor$b;\n\n"
        "    invoke-virtual {v0}, Lcom/transsnet/downloader/core/thread/DownloadExecutor$b;->a()I\n\n"
        "    move-result v0\n\n"
        "    div-int/lit8 v0, v0, 0x2\n\n"
        "    add-int/lit8 v0, v0, 0x2\n\n"
        "    iget v1, p0, Loy/c;->d:I\n\n"
        "    div-int/2addr v0, v1\n\n"
        "    iput v0, p0, Loy/c;->e:I"
    )
    init_new = (
        f"    {marker}\n"
        f"    const/4 v0, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n"
        "    iput v0, p0, Loy/c;->d:I\n\n"
        f"    const/4 v0, 0x{THREADS_PER_VIDEO}\n\n"
        "    iput v0, p0, Loy/c;->e:I"
    )
    if init_old in updated:
        updated = updated.replace(init_old, init_new, 1)

    # 2. l()D -> 0.0 penalty ratio (no speed reduction)
    l_re = re.compile(r"\.method private final l\(\)D[\s\S]*?\.end method")
    l_repl = (
        ".method private final l()D\n"
        "    .locals 2\n\n"
        "    const-wide/16 v0, 0x0\n\n"
        "    return-wide v0\n"
        ".end method"
    )
    updated, _ = l_re.subn(l_repl, updated, count=1)

    # 3. m(I)V -> floor concurrent videos >= 3 and keep balanced per-task threads
    m_re = re.compile(r"\.method public final m\(I\)V[\s\S]*?\.end method")
    m_repl = (
        ".method public final m(I)V\n"
        "    .locals 1\n\n"
        f"    const/4 v0, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n"
        "    if-ge p1, v0, :cond_miku_max_ok\n\n"
        "    move p1, v0\n\n"
        "    :cond_miku_max_ok\n"
        "    iput p1, p0, Loy/c;->d:I\n\n"
        f"    const/4 v0, 0x{THREADS_PER_VIDEO}\n\n"
        "    iput v0, p0, Loy/c;->e:I\n\n"
        "    return-void\n"
        ".end method"
    )
    updated, _ = m_re.subn(m_repl, updated, count=1)

    return updated if updated != text else None


def _transform_download_thread_worker(text: str) -> Optional[str]:
    marker = "# miku_unthrottled_worker"
    if marker in text:
        return None
    h_re = re.compile(r"\.method private final h\(\)Ljava/lang/Double;[\s\S]*?\.end method")
    if not h_re.search(text):
        return None
    h_repl = (
        ".method private final h()Ljava/lang/Double;\n"
        "    .locals 1\n\n"
        f"    {marker}\n"
        "    const/4 v0, 0x0\n\n"
        "    return-object v0\n"
        ".end method"
    )
    updated = h_re.sub(h_repl, text, count=1)
    return updated if updated != text else None


def _transform_okhttp_client(text: str) -> Optional[str]:
    marker = "setMaxRequestsPerHost"
    if marker in text:
        return None
    updated = text

    pool_old = (
        "    new-instance v1, Lokhttp3/ConnectionPool;\n\n"
        "    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;\n\n"
        "    const/16 v3, 0x10"
    )
    pool_new = (
        "    new-instance v1, Lokhttp3/ConnectionPool;\n\n"
        "    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;\n\n"
        "    const/16 v3, 0x20"
    )
    if pool_old in updated:
        updated = updated.replace(pool_old, pool_new, 1)

    build_anchor = "    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;"
    dispatcher_inject = (
        "    new-instance v1, Lokhttp3/Dispatcher;\n\n"
        "    invoke-direct {v1}, Lokhttp3/Dispatcher;-><init>()V\n\n"
        "    const/16 v2, 0x40\n\n"
        "    invoke-virtual {v1, v2}, Lokhttp3/Dispatcher;->setMaxRequests(I)V\n\n"
        "    const/16 v2, 0x10\n\n"
        "    invoke-virtual {v1, v2}, Lokhttp3/Dispatcher;->setMaxRequestsPerHost(I)V\n\n"
        "    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->dispatcher(Lokhttp3/Dispatcher;)Lokhttp3/OkHttpClient$Builder;\n\n"
        "    move-result-object v0\n\n"
        + build_anchor
    )
    if build_anchor not in updated:
        return None
    updated = updated.replace(build_anchor, dispatcher_inject, 1)
    return updated if updated != text else None


def _transform_download_executor(text: str) -> Optional[str]:
    marker = "# miku_scaled_executor"
    if marker in text:
        return None
    clinit_re = re.compile(r"\.method static constructor <clinit>\(\)V[\s\S]*?\.end method")
    m = clinit_re.search(text)
    if not m:
        return None
    old_block = m.group(0)
    old_pool_snip = (
        "    const/16 v1, 0x8\n\n"
        "    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->f(II)I\n\n"
        "    move-result v2\n\n"
        "    sput v2, Lcom/transsnet/downloader/core/thread/DownloadExecutor;->d:I\n\n"
        "    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->f(II)I\n\n"
        "    move-result v0\n\n"
        "    sput v0, Lcom/transsnet/downloader/core/thread/DownloadExecutor;->e:I\n\n"
        "    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;\n\n"
        "    const/16 v1, 0x40"
    )
    if old_pool_snip not in old_block:
        return None
    new_pool_snip = (
        f"    {marker}\n"
        "    mul-int/lit8 v1, v0, 0x2\n\n"
        "    const/16 v2, 0xc\n\n"
        "    if-ge v1, v2, :cond_miku_exec_min\n\n"
        "    move v1, v2\n\n"
        "    :cond_miku_exec_min\n"
        "    const/16 v2, 0x10\n\n"
        "    if-le v1, v2, :cond_miku_exec_max\n\n"
        "    move v1, v2\n\n"
        "    :cond_miku_exec_max\n"
        "    sput v1, Lcom/transsnet/downloader/core/thread/DownloadExecutor;->d:I\n\n"
        "    sput v1, Lcom/transsnet/downloader/core/thread/DownloadExecutor;->e:I\n\n"
        "    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;\n\n"
        "    const/16 v1, 0x80"
    )
    new_block = old_block.replace(old_pool_snip, new_pool_snip, 1)
    return text[: m.start()] + new_block + text[m.end() :]


def _transform_parallel_caller_fallback(text: str) -> Optional[str]:
    marker = "# miku_parallel_fallback"
    if marker in text:
        return None
    updated = text

    # FileManagerFragment.smali: keep v5=1 intact for Kotlin $default mask below; force m(3)
    old_fm_unlogged = (
        "    if-eqz v3, :cond_2\n\n"
        "    invoke-virtual {v3}, Lcom/transsnet/loginapi/bean/UserInfo;->getUserType()I\n\n"
        "    move-result v3\n\n"
        "    if-nez v3, :cond_2\n\n"
        "    invoke-virtual {v1, v5}, Loy/c;->m(I)V"
    )
    if old_fm_unlogged in updated:
        updated = updated.replace(
            old_fm_unlogged,
            old_fm_unlogged.replace(
                "    invoke-virtual {v1, v5}, Loy/c;->m(I)V",
                f"    {marker}\n    const/4 v0, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n    invoke-virtual {{v1, v0}}, Loy/c;->m(I)V",
                1,
            ),
            1,
        )

    old_fm_member = (
        "    :cond_3\n"
        "    move v0, v5\n\n"
        "    :goto_2\n"
        "    invoke-virtual {v1, v0}, Loy/c;->m(I)V"
    )
    if old_fm_member in updated:
        updated = updated.replace(
            old_fm_member,
            (
                "    :cond_3\n"
                f"    const/4 v0, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n"
                "    :goto_2\n"
                f"    {marker}\n"
                f"    const/4 v3, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n"
                "    if-ge v0, v3, :cond_miku_fm_ok\n\n"
                "    move v0, v3\n\n"
                "    :cond_miku_fm_ok\n"
                "    invoke-virtual {v1, v0}, Loy/c;->m(I)V"
            ),
            1,
        )

    # DownloadTaskControlManagerDialog$a.smali: keep v2=1 intact for Kotlin $default mask below
    old_dlg = (
        "    :cond_0\n"
        "    move v1, v2\n\n"
        "    :goto_0\n"
        "    invoke-virtual {v0, v1}, Loy/c;->m(I)V"
    )
    if old_dlg in updated:
        updated = updated.replace(
            old_dlg,
            (
                "    :cond_0\n"
                f"    const/4 v1, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n"
                "    :goto_0\n"
                f"    {marker}\n"
                f"    const/4 v3, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n"
                "    if-ge v1, v3, :cond_miku_dlg_ok\n\n"
                "    move v1, v3\n\n"
                "    :cond_miku_dlg_ok\n"
                "    invoke-virtual {v0, v1}, Loy/c;->m(I)V"
            ),
            1,
        )
    return updated if updated != text else None


def _transform_download_manager_impl(text: str) -> Optional[str]:
    marker = "# miku_reliable_resume_guard"
    if marker in text:
        return None
    updated = text

    # 1. Remove 500ms global debounce in v0() that silently dropped pause/resume/resumeAll taps
    v0_re = re.compile(r"\.method private final v0\(\)Z[\s\S]*?\.end method")
    v0_repl = (
        ".method private final v0()Z\n"
        "    .locals 1\n\n"
        f"    {marker}\n"
        "    const/4 v0, 0x1\n\n"
        "    return v0\n"
        ".end method"
    )
    updated, _ = v0_re.subn(v0_repl, updated, count=1)

    # 2. Fix u0() concurrency check to prune ALL stale/dead entries instead of only inspecting the first one
    u0_re = re.compile(r"\.method private final u0\(\)Z[\s\S]*?\.end method")
    u0_repl = (
        ".method private final u0()Z\n"
        "    .locals 6\n\n"
        "    iget-object v0, p0, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->e:Loy/c;\n\n"
        "    if-eqz v0, :cond_def_max\n\n"
        "    invoke-virtual {v0}, Loy/c;->e()I\n\n"
        "    move-result v0\n\n"
        "    goto :goto_max\n\n"
        "    :cond_def_max\n"
        f"    const/4 v0, 0x{DEFAULT_PARALLEL_VIDEOS}\n\n"
        "    :goto_max\n"
        "    const/4 v1, 0x0\n\n"
        "    iget-object v2, p0, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->b:Ljava/util/concurrent/ConcurrentHashMap;\n\n"
        "    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;\n\n"
        "    move-result-object v2\n\n"
        "    :goto_iter\n"
        "    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z\n\n"
        "    move-result v3\n\n"
        "    if-eqz v3, :cond_done\n\n"
        "    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;\n\n"
        "    move-result-object v3\n\n"
        "    check-cast v3, Ljava/util/Map$Entry;\n\n"
        "    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;\n\n"
        "    move-result-object v4\n\n"
        "    check-cast v4, Lcom/transsnet/downloader/core/task/b;\n\n"
        "    if-eqz v4, :cond_prune\n\n"
        "    invoke-interface {v4}, Lcom/transsnet/downloader/core/task/b;->b()Lcom/transsion/baselib/db/download/DownloadBean;\n\n"
        "    move-result-object v4\n\n"
        "    if-eqz v4, :cond_prune\n\n"
        "    invoke-virtual {v4}, Lcom/transsion/baselib/db/download/DownloadBean;->isDownloading()Z\n\n"
        "    move-result v4\n\n"
        "    if-eqz v4, :cond_prune\n\n"
        "    add-int/lit8 v1, v1, 0x1\n\n"
        "    goto :goto_iter\n\n"
        "    :cond_prune\n"
        "    invoke-interface {v2}, Ljava/util/Iterator;->remove()V\n\n"
        "    goto :goto_iter\n\n"
        "    :cond_done\n"
        "    if-lt v1, v0, :cond_not_full\n\n"
        "    const/4 v0, 0x1\n\n"
        "    return v0\n\n"
        "    :cond_not_full\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n"
        ".end method"
    )
    updated, _ = u0_re.subn(u0_repl, updated, count=1)

    # 3. Reset orphan status=1/2 beans (not in active map b) to waiting(3) before D0() in O0(false) (Resume All)
    o0_anchor = (
        "    :cond_2\n"
        "    invoke-direct {p0, v1}, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->D0(Lcom/transsion/baselib/db/download/DownloadBean;)V"
    )
    o0_repl = (
        "    :cond_2\n"
        "    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I\n\n"
        "    move-result v5\n\n"
        "    const/4 v6, 0x1\n\n"
        "    if-eq v5, v6, :cond_miku_chk_b_o0\n\n"
        "    const/4 v6, 0x2\n\n"
        "    if-ne v5, v6, :cond_miku_call_d0_o0\n\n"
        "    :cond_miku_chk_b_o0\n"
        "    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;\n\n"
        "    move-result-object v5\n\n"
        "    if-nez v5, :cond_miku_key_o0\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;\n\n"
        "    move-result-object v5\n\n"
        "    :cond_miku_key_o0\n"
        "    iget-object v6, p0, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->b:Ljava/util/concurrent/ConcurrentHashMap;\n\n"
        "    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z\n\n"
        "    move-result v5\n\n"
        "    if-nez v5, :cond_miku_call_d0_o0\n\n"
        "    const/4 v5, 0x3\n\n"
        "    invoke-virtual {v1, v5}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V\n\n"
        "    :cond_miku_call_d0_o0\n"
        "    invoke-direct {p0, v1}, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->D0(Lcom/transsion/baselib/db/download/DownloadBean;)V"
    )
    if o0_anchor in updated:
        updated = updated.replace(o0_anchor, o0_repl, 1)

    # 4. Same orphan status=1/2 reset before D0() in t() (individual resume tap)
    t_anchor = (
        "    invoke-interface {p2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z\n\n"
        "    invoke-direct {p0, p1}, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->D0(Lcom/transsion/baselib/db/download/DownloadBean;)V"
    )
    t_repl = (
        "    invoke-interface {p2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z\n\n"
        "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I\n\n"
        "    move-result p2\n\n"
        "    const/4 v1, 0x1\n\n"
        "    if-eq p2, v1, :cond_miku_chk_b_t\n\n"
        "    const/4 v1, 0x2\n\n"
        "    if-ne p2, v1, :cond_miku_call_d0_t\n\n"
        "    :cond_miku_chk_b_t\n"
        "    iget-object p2, p0, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->b:Ljava/util/concurrent/ConcurrentHashMap;\n\n"
        "    invoke-virtual {p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z\n\n"
        "    move-result p2\n\n"
        "    if-nez p2, :cond_miku_call_d0_t\n\n"
        "    const/4 p2, 0x3\n\n"
        "    invoke-virtual {p1, p2}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V\n\n"
        "    :cond_miku_call_d0_t\n"
        "    invoke-direct {p0, p1}, Lcom/transsnet/downloader/manager/DownloadManagerImpl;->D0(Lcom/transsion/baselib/db/download/DownloadBean;)V"
    )
    if t_anchor in updated:
        updated = updated.replace(t_anchor, t_repl, 1)

    return updated if updated != text else None


def _transform_get_in_station_subtitle_list_task(text: str) -> Optional[str]:
    marker = "# miku_auto_download_all_subtitles"
    if marker in text:
        return None
    anchor_re = re.compile(
        r"(\s+sget-object v0, Lcom/transsion/subtitle_download/utils/d;->a:Lcom/transsion/subtitle_download/utils/d;[\s\S]{0,400}?"
        r'const-string v1, "k_subtitle_select_lan")'
    )
    if not anchor_re.search(text):
        return None
    inject = (
        f"\n    {marker}\n"
        "    sget-object v0, Lcom/transsion/subtitle_download/task/p;->a:Lcom/transsion/subtitle_download/task/p;\n\n"
        "    const/4 v7, 0x0\n\n"
        "    const/4 v1, 0x2\n\n"
        "    const/4 v6, 0x0\n\n"
        "    invoke-static {v0, v4, v7, v1, v6}, Lcom/transsion/subtitle_download/task/p;->e(Lcom/transsion/subtitle_download/task/p;Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;ZILjava/lang/Object;)V\n\n"
        "    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->a(Z)Ljava/lang/Boolean;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n"
    )
    updated, count = anchor_re.subn(lambda m: inject + m.group(1), text, count=1)
    return updated if count > 0 and updated != text else None


def _transform_video_subtitle_control(text: str) -> Optional[str]:
    marker = "# miku_subtitle_selection_guard"
    if marker in text:
        return None
    updated = text

    # 1. Add tracking fields on VideoSubtitleControl
    field_anchor = ".field private H:Ljava/lang/String;"
    if field_anchor not in updated:
        return None
    updated = updated.replace(
        field_anchor,
        field_anchor
        + f"\n\n{marker}\n"
        ".field private mikuPendingSubId:Ljava/lang/String;\n\n"
        ".field private mikuUserTouched:Z",
        1,
    )

    # 2. Reset flags in Z()
    z_anchor = (
        ".method public final Z()V\n"
        "    .locals 3\n\n"
        '    const-string v0, ""\n\n'
        "    iput-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->H:Ljava/lang/String;"
    )
    if z_anchor not in updated:
        return None
    updated = updated.replace(
        z_anchor,
        z_anchor
        + "\n\n    const/4 v0, 0x0\n\n"
        "    iput-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuPendingSubId:Ljava/lang/String;\n\n"
        "    const/4 v0, 0x0\n\n"
        "    iput-boolean v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuUserTouched:Z",
        1,
    )

    # 3. Record manual pending subtitle tap in O(Leu/a;)
    o_anchor = (
        "    const/4 v4, 0x1\n\n"
        "    invoke-virtual {v2, v4}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->setSetImmediately(Z)V"
    )
    if o_anchor not in updated:
        return None
    updated = updated.replace(
        o_anchor,
        o_anchor
        + "\n\n    invoke-virtual {p1}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v2}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getId()Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {p0, v2}, Lcom/transsion/subtitle/VideoSubtitleControl;->setMikuPendingSubtitle(Ljava/lang/String;)V",
        1,
    )

    # 4. Mark manual Off in Q(Z)
    q_anchor = (
        "    :cond_0\n"
        "    iput-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->H:Ljava/lang/String;\n\n"
        "    invoke-direct {p0}, Lcom/transsion/subtitle/VideoSubtitleControl;->I()V"
    )
    if q_anchor not in updated:
        return None
    updated = updated.replace(
        q_anchor,
        q_anchor
        + "\n\n    invoke-virtual {p0}, Lcom/transsion/subtitle/VideoSubtitleControl;->markMikuManualSelection()V",
        1,
    )

    # 5. In J() (initDefaultSubtitle), don't fall back to the first random downloaded language
    # (e.g. Arabic/Hindi) when English isn't downloaded yet.
    j_anchor = (
        "    :cond_9\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->l:Ljava/util/List;"
    )
    if j_anchor in updated:
        updated = updated.replace(
            j_anchor,
            "    :cond_9\n"
            "    return-void\n\n"
            "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->l:Ljava/util/List;",
            1,
        )

    # 6. Append clean helper methods
    helpers = """

.method public final clearMikuPendingImmediate()V
    .locals 3

    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->l:Ljava/util/List;

    if-eqz v0, :cond_done

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_loop
    :goto_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_done

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/a;

    if-eqz v1, :cond_loop

    invoke-virtual {v1}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;

    move-result-object v1

    if-eqz v1, :cond_loop

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->setSetImmediately(Z)V

    goto :goto_loop

    :cond_done
    return-void
.end method

.method public final markMikuManualSelection()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuPendingSubId:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuUserTouched:Z

    invoke-virtual {p0}, Lcom/transsion/subtitle/VideoSubtitleControl;->clearMikuPendingImmediate()V

    return-void
.end method

.method public final setMikuPendingSubtitle(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/transsion/subtitle/VideoSubtitleControl;->clearMikuPendingImmediate()V

    iput-object p1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuPendingSubId:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuUserTouched:Z

    return-void
.end method

.method public final shouldApplyMikuDownload(Leu/a;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_have_bean

    return v0

    :cond_have_bean
    invoke-virtual {p1}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;

    move-result-object p1

    if-nez p1, :cond_have_tbl

    return v0

    :cond_have_tbl
    invoke-virtual {p1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->isSetImmediately()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_not_imm

    iget-object v1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuPendingSubId:Ljava/lang/String;

    if-eqz v1, :cond_no_pending_id

    invoke-virtual {p1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_mismatch

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuPendingSubId:Ljava/lang/String;

    return v2

    :cond_mismatch
    return v0

    :cond_no_pending_id
    iget-boolean p1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuUserTouched:Z

    if-nez p1, :cond_touched_block

    iput-boolean v2, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuUserTouched:Z

    return v2

    :cond_touched_block
    return v0

    :cond_not_imm
    iget-boolean v1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->mikuUserTouched:Z

    if-eqz v1, :cond_check_h

    return v0

    :cond_check_h
    iget-object v1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->H:Ljava/lang/String;

    if-eqz v1, :cond_check_f

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_check_f

    return v0

    :cond_check_f
    iget-object v1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->F:Ljava/util/Set;

    if-eqz v1, :cond_check_pref

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_check_pref

    return v0

    :cond_check_pref
    sget-object v1, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;

    invoke-virtual {v1}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;

    move-result-object v1

    const-string v3, "k_subtitle_language"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_check_locale

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_check_locale

    invoke-virtual {p1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getLanName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_ret_false

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    :cond_ret_false
    return v0

    :cond_check_locale
    invoke-static {}, Lcom/transsion/subtitle/helper/e;->a()Ljava/util/Locale;

    move-result-object v1

    if-eqz v1, :cond_default_en

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    goto :goto_have_loc

    :cond_default_en
    const/4 v1, 0x0

    :goto_have_loc
    if-eqz v1, :cond_use_en

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_cmp_loc

    :cond_use_en
    const-string v1, "en"

    :cond_cmp_loc
    invoke-virtual {p1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getLan()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_cmp_abbr

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_cmp_abbr

    return v2

    :cond_cmp_abbr
    invoke-virtual {p1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getLanAbbr()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_loc_false

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    :cond_loc_false
    return v0
.end method

.method public final upsertMikuDownloadedItemOnly(Leu/a;)V
    .locals 5

    if-nez p1, :cond_ok

    return-void

    :cond_ok
    invoke-virtual {p1}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;

    move-result-object v0

    if-eqz v0, :cond_no_tbl

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->setSetImmediately(Z)V

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->setStatus(I)V

    :cond_no_tbl
    iget-object v1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->l:Ljava/util/List;

    if-nez v1, :cond_have_list

    return-void

    :cond_have_list
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_id_done

    invoke-virtual {v0}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getId()Ljava/lang/String;

    move-result-object v2

    :cond_id_done
    :goto_scan
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_append

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Leu/a;

    if-eqz v3, :cond_next_scan

    invoke-virtual {v3}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;

    move-result-object v4

    if-eqz v4, :cond_next_scan

    if-eqz v2, :cond_next_scan

    invoke-virtual {v4}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_next_scan

    invoke-virtual {v3, v0}, Leu/a;->h(Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;)V

    iget-object p1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->i:Lkotlin/jvm/functions/Function1;

    if-eqz p1, :cond_ret_upd

    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->l:Ljava/util/List;

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ret_upd
    return-void

    :cond_next_scan
    goto :goto_scan

    :cond_append
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Leu/a;->l(Z)V

    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->l:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->i:Lkotlin/jvm/functions/Function1;

    if-eqz p1, :cond_ret_app

    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl;->l:Ljava/util/List;

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ret_app
    return-void
.end method
"""
    updated = updated + helpers
    return updated if updated != text else None


def _transform_video_subtitle_control_c(text: str) -> Optional[str]:
    marker = "# miku_subtitle_selection_guard_c"
    if marker in text:
        return None
    anchor = (
        ".method public k(Leu/a;Leu/a;ZLeu/a;)V\n"
        "    .locals 7\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$c;->a:Lcom/transsion/subtitle/VideoSubtitleControl;"
    )
    if anchor not in text:
        return None
    repl = (
        ".method public k(Leu/a;Leu/a;ZLeu/a;)V\n"
        "    .locals 7\n\n"
        f"    {marker}\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$c;->a:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-virtual {v0}, Lcom/transsion/subtitle/VideoSubtitleControl;->markMikuManualSelection()V\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$c;->a:Lcom/transsion/subtitle/VideoSubtitleControl;"
    )
    updated = text.replace(anchor, repl, 1)
    updated += (
        "\n\n.method public final setMikuPendingSubtitleFromUi(Ljava/lang/String;)V\n"
        "    .locals 1\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$c;->a:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-virtual {v0, p1}, Lcom/transsion/subtitle/VideoSubtitleControl;->setMikuPendingSubtitle(Ljava/lang/String;)V\n\n"
        "    return-void\n"
        ".end method\n"
    )
    return updated


def _transform_video_subtitle_on_complete(text: str) -> Optional[str]:
    marker = "# miku_subtitle_selection_guard_complete"
    if marker in text:
        return None
    # Replace the toast + Leu/a wrap + unconditional switch preamble in onComplete$1
    old = (
        "    :cond_1\n"
        "    iget-object p1, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->this$0:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-static {p1}, Lcom/transsion/subtitle/VideoSubtitleControl;->n(Lcom/transsion/subtitle/VideoSubtitleControl;)Lkotlin/jvm/functions/Function1;\n\n"
        "    move-result-object p1\n\n"
        "    if-eqz p1, :cond_2\n\n"
        "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
        "    move-result-object v0\n\n"
        "    sget v1, Lcom/transsion/subtitle/R$string;->subtitle_downloaded_successfully:I\n\n"
        "    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;\n\n"
        "    :cond_2\n"
        "    new-instance p1, Leu/a;\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->$stDownloadTable:Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;\n\n"
        "    invoke-direct {p1, v0}, Leu/a;-><init>(Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;)V"
    )
    if old not in text:
        return None
    new = (
        "    :cond_1\n"
        f"    {marker}\n"
        "    new-instance p1, Leu/a;\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->$stDownloadTable:Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;\n\n"
        "    invoke-direct {p1, v0}, Leu/a;-><init>(Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;)V\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->this$0:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-virtual {v0, p1}, Lcom/transsion/subtitle/VideoSubtitleControl;->shouldApplyMikuDownload(Leu/a;)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_miku_apply_sub\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->this$0:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-virtual {v0, p1}, Lcom/transsion/subtitle/VideoSubtitleControl;->upsertMikuDownloadedItemOnly(Leu/a;)V\n\n"
        "    sget-object p1, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
        "    return-object p1\n\n"
        "    :cond_miku_apply_sub\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->$stDownloadTable:Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;\n\n"
        "    invoke-virtual {v0}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->isSetImmediately()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_2\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->this$0:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-static {v0}, Lcom/transsion/subtitle/VideoSubtitleControl;->n(Lcom/transsion/subtitle/VideoSubtitleControl;)Lkotlin/jvm/functions/Function1;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :cond_2\n\n"
        "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
        "    move-result-object v1\n\n"
        "    sget v2, Lcom/transsion/subtitle/R$string;->subtitle_downloaded_successfully:I\n\n"
        "    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;\n\n"
        "    :cond_2"
    )
    updated = text.replace(old, new, 1)

    # Also ensure only explicit manual taps (isSetImmediately == true) overwrite
    # k_subtitle_language / subtitleSelectId in saveSelectedFlag.
    old_save = (
        "    invoke-virtual {p1}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->isSetImmediately()Z\n\n"
        "    move-result v1\n\n"
        "    if-nez v1, :cond_a\n\n"
        "    if-eqz v0, :cond_a\n\n"
        "    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_b\n\n"
        "    :cond_a\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->this$0:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-static {v0, p1}, Lcom/transsion/subtitle/VideoSubtitleControl;->C(Lcom/transsion/subtitle/VideoSubtitleControl;Leu/a;)V\n\n"
        "    :cond_b"
    )
    new_save = (
        "    invoke-virtual {p1}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->isSetImmediately()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_b\n\n"
        "    iget-object v0, p0, Lcom/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1;->this$0:Lcom/transsion/subtitle/VideoSubtitleControl;\n\n"
        "    invoke-static {v0, p1}, Lcom/transsion/subtitle/VideoSubtitleControl;->C(Lcom/transsion/subtitle/VideoSubtitleControl;Leu/a;)V\n\n"
        "    invoke-virtual {p1}, Leu/a;->b()Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;\n\n"
        "    move-result-object v0\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-virtual {v0, v1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->setSetImmediately(Z)V\n\n"
        "    :cond_b"
    )
    if old_save in updated:
        updated = updated.replace(old_save, new_save, 1)

    return updated if updated != text else None


def _transform_subtitle_select_list_fragment(text: str) -> Optional[str]:
    marker = "# miku_subtitle_selection_guard_frag"
    if marker in text:
        return None
    g0_anchor = ".method private final G0(I)V\n    .locals 3"
    anchor = (
        "    invoke-virtual {v1, v2}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->setSetImmediately(Z)V\n\n"
        "    invoke-direct {p0, p1, v0}, Lcom/transsion/subtitle/fragment/SubtitleSelectListFragment;->p0(ILeu/a;)V"
    )
    if g0_anchor not in text or anchor not in text:
        return None
    updated = text.replace(
        g0_anchor,
        ".method private final G0(I)V\n    .locals 4",
        1,
    )
    repl = (
        f"    {marker}\n"
        "    iget-object v2, p0, Lcom/transsion/subtitle/fragment/SubtitleSelectListFragment;->h:Lhu/b;\n\n"
        "    instance-of v3, v2, Lcom/transsion/subtitle/VideoSubtitleControl$c;\n\n"
        "    if-eqz v3, :cond_miku_skip_pending\n\n"
        "    check-cast v2, Lcom/transsion/subtitle/VideoSubtitleControl$c;\n\n"
        "    invoke-virtual {v1}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->getId()Ljava/lang/String;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-virtual {v2, v3}, Lcom/transsion/subtitle/VideoSubtitleControl$c;->setMikuPendingSubtitleFromUi(Ljava/lang/String;)V\n\n"
        "    :cond_miku_skip_pending\n"
        "    const/4 v2, 0x1\n\n"
        "    invoke-virtual {v1, v2}, Lcom/transsion/subtitle_download/db/SubtitleDownloadTable;->setSetImmediately(Z)V\n\n"
        "    invoke-direct {p0, p1, v0}, Lcom/transsion/subtitle/fragment/SubtitleSelectListFragment;->p0(ILeu/a;)V"
    )
    return updated.replace(anchor, repl, 1)


def apply_hook(decompiled_dir: str | Path, app_profile=None, verbose: bool = False) -> bool:
    root = Path(decompiled_dir)
    patched = 0

    targets = [
        ("oy/c.smali", _transform_download_config, "Configure 3 parallel videos & zero speed penalty in DownloadConfig"),
        ("com/transsnet/downloader/core/thread/b.smali", _transform_download_thread_worker, "Bypass speed throttle sleep & buffer cap in download worker"),
        ("com/transsnet/downloader/core/b.smali", _transform_okhttp_client, "Raise OkHttp maxRequestsPerHost=16 & ConnectionPool=32"),
        ("com/transsnet/downloader/core/thread/DownloadExecutor.smali", _transform_download_executor, "Scale DownloadExecutor worker pool to 12-16 threads"),
        ("com/transsnet/downloader/fragment/FileManagerFragment.smali", _transform_parallel_caller_fallback, "Use 3 parallel downloads fallback in FileManagerFragment"),
        ("com/transsnet/downloader/dialog/DownloadTaskControlManagerDialog$a.smali", _transform_parallel_caller_fallback, "Use 3 parallel downloads fallback in DownloadTaskControlManagerDialog"),
        ("com/transsnet/downloader/manager/DownloadManagerImpl.smali", _transform_download_manager_impl, "Fix Resume All & single resume debounce/orphan-status/concurrency bugs"),
        ("com/transsion/subtitle_download/task/GetInStationSubtitleListTask.smali", _transform_get_in_station_subtitle_list_task, "Auto-download all available subtitles for offline videos"),
        ("com/transsion/subtitle/VideoSubtitleControl.smali", _transform_video_subtitle_control, "Track manual subtitle selection & stop background hijack"),
        ("com/transsion/subtitle/VideoSubtitleControl$c.smali", _transform_video_subtitle_control_c, "Lock manual subtitle selection on tap"),
        ("com/transsion/subtitle/VideoSubtitleControl$downloadListener$1$onComplete$1.smali", _transform_video_subtitle_on_complete, "Ignore background subtitle completions unless requested"),
        ("com/transsion/subtitle/fragment/SubtitleSelectListFragment.smali", _transform_subtitle_select_list_fragment, "Record pending subtitle tap in SubtitleSelectListFragment"),
    ]
    for rel_path, fn, tag in targets:
        if _patch_file(_find_smali(root, rel_path), fn, verbose=verbose, tag=tag):
            patched += 1

    if verbose or patched:
        print(
            "  -> Parallel Downloads & Unthrottled Speed applied "
            f"({patched} files updated)"
        )
    return patched > 0
