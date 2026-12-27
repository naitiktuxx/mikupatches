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


DEFAULT_PARALLEL_VIDEOS = 3
THREADS_PER_VIDEO = 3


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
