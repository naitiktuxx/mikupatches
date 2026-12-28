#!/usr/bin/env python3
"""
Hook: manage_cache

Prevents multi-gigabyte cache accumulation across MovieBox / Miku without
touching user-downloaded videos, watchlists, or app preferences:

1. SubRoomAppLike:
   - Calls CacheManagerHelper.initCachePolicy(app) in onCreate() (main process).
   - Forwards onTrimMemory(app, level) to CacheManagerHelper.onTrimMemory().
2. AliPlayer (com/transsion/player/orplayer/w.smali & ORPlayerPreloadManager.smali):
   - Enforces AliPlayerGlobalSettings.setCacheFileClearConfig(1440m, 256MB, 512MB)
     immediately after enableLocalCache(...).
   - Caps per-player CacheConfig.mMaxSizeMB at 256 MB (0x100), overriding both
     stock config and fast_video_buffering's 1024 MB (0x400).
3. Media3 SimpleCache (co/a.smali):
   - Caps ShortTV / ExoPlayer preload SimpleCache from 300 MB (0x12c00000)
     to 100 MB (0x6400000).
4. Glide Disk Cache (CustomGlideModule.smali):
   - Registers InternalCacheDiskCacheFactory(context, 100 MB) in applyOptions().
5. Settings UI (SettingActivity.smali):
   - Adds a native "Clear cache" row showing live formatted cache size (via
     SettingActivity.N0(long)), with spinner + toast feedback on tap.
   - Compatible whether clean_settings_menu is enabled or skipped.
"""

from __future__ import annotations

import os
import re
from pathlib import Path
from typing import Callable, Optional


CLEAR_CACHE_TITLE_RES = "0x7f120725"    # com.transsion.usercenter.R$string.profile_setting_clear_cache
CLEAR_CACHE_SUCCESS_RES = "0x7f120a72"  # com.transsion.usercenter.R$string.user_setting_clear_cache_success


def _read(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="ignore")


def _write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def _find_smali_rel(root: Path, class_rel: str) -> Optional[str]:
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            candidate = entry / class_rel
            if candidate.is_file():
                return f"{entry.name}/{class_rel}"
    return None


def _find_smali_by_substring(root: Path, needle: str) -> Optional[str]:
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            for smali_file in entry.rglob("*.smali"):
                try:
                    if needle in smali_file.read_text(encoding="utf-8", errors="ignore"):
                        return str(smali_file.relative_to(root))
                except OSError:
                    continue
    return None


def _patch_file(
    root: Path,
    rel_path: Optional[str],
    transform: Callable[[str], Optional[str]],
    *,
    required: bool = True,
    verbose: bool = False,
    tag: str = "",
) -> bool:
    if not rel_path:
        if required:
            raise RuntimeError(f"Target smali not found for: {tag}")
        return False
    path = root / rel_path
    if not path.is_file():
        if required:
            raise RuntimeError(f"Missing target file for {tag}: {rel_path}")
        return False
    original = _read(path)
    updated = transform(original)
    if updated is None or updated == original:
        return False
    _write(path, updated)
    if verbose and tag:
        print(f"    [OK] {tag} ({rel_path})")
    return True


# ---------------------------------------------------------------------------
# 1. SubRoomAppLike: Startup policy + onTrimMemory pruning
# ---------------------------------------------------------------------------

def _patch_subroom_app_like(root: Path, verbose: bool) -> bool:
    rel = _find_smali_rel(root, "com/transsion/subroom/app/SubRoomAppLike.smali")

    def transform(text: str) -> Optional[str]:
        updated = text
        if "CacheManagerHelper;->initCachePolicy" not in updated:
            anchor = "invoke-virtual {v0, v2, v3}, Landroidx/work/WorkManager$a;->b(Landroid/content/Context;Landroidx/work/b;)V"
            if anchor not in updated:
                raise RuntimeError("WorkManager init anchor not found in SubRoomAppLike.onCreate")
            updated = updated.replace(
                anchor,
                anchor + "\n\n    invoke-static {v2}, Lapp/patches/cache/CacheManagerHelper;->initCachePolicy(Landroid/content/Context;)V",
                1,
            )

        if "CacheManagerHelper;->onTrimMemory" not in updated:
            trim_pat = re.compile(
                r"(\.method public onTrimMemory\(I\)V.*?invoke-virtual \{v0, p1, v1\}, Lcom/transsion/startup/StartupManager;->j0\(IZ\)V\s+)(return-void)",
                re.DOTALL,
            )
            trim_repl = (
                r"\g<1>if-eqz v1, :cond_miku_trim_skip\n\n"
                "    invoke-virtual {p0}, Lcom/tencent/tinker/entry/ApplicationLike;->getApplication()Landroid/app/Application;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-static {v0, p1}, Lapp/patches/cache/CacheManagerHelper;->onTrimMemory(Landroid/content/Context;I)V\n\n"
                "    :cond_miku_trim_skip\n"
                r"    \g<2>"
            )
            updated, n = trim_pat.subn(trim_repl, updated, count=1)
            if n == 0:
                raise RuntimeError("onTrimMemory anchor not found in SubRoomAppLike.smali")

        return updated if updated != text else None

    return _patch_file(root, rel, transform, required=True, verbose=verbose, tag="SubRoomAppLike cache policy")


# ---------------------------------------------------------------------------
# 2. AliPlayer: Global clear config + 256 MB CacheConfig cap
# ---------------------------------------------------------------------------

def _patch_aliplayer_impl(root: Path, verbose: bool) -> bool:
    rel = _find_smali_rel(root, "com/transsion/player/orplayer/w.smali")
    if not rel:
        rel = _find_smali_by_substring(root, '"Aliplayer config:"')

    def transform(text: str) -> Optional[str]:
        m = re.search(
            r'(\.method\s+[^\n]*\n(?:(?!\.method).)*?"video_cache"(?:(?!\.method).)*?CacheConfig.*?\.end method)',
            text,
            re.DOTALL,
        )
        if not m:
            raise RuntimeError("CacheConfig method containing 'video_cache' not found in ORPlayerImpl")

        m_orig = m.group(1)
        m_new = m_orig

        # Cap CacheConfig.mMaxSizeMB to 256 MB (0x100)
        if "const/16 " in m_new and "0x400" in m_new:
            m_new = re.sub(
                r"const/16\s+(\w+),\s+0x400(\s+iput\s+\1,\s+\w+,\s+Lcom/aliyun/player/nativeclass/CacheConfig;->mMaxSizeMB:I)",
                r"const/16 \1, 0x100\2",
                m_new,
            )
        elif "0x100" not in m_new:
            m_new, n_cap = re.subn(
                r"(iput\s+(\w+),\s+(\w+),\s+Lcom/aliyun/player/nativeclass/CacheConfig;->mMaxSizeMB:I)",
                r"\1\n\n    const/16 \2, 0x100\n\n    iput \2, \3, Lcom/aliyun/player/nativeclass/CacheConfig;->mMaxSizeMB:I",
                m_new,
                count=1,
            )
            if n_cap == 0:
                raise RuntimeError("CacheConfig.mMaxSizeMB assignment not found in ORPlayerImpl")

        # Enforce global AliPlayer clear config immediately after enableLocalCache(...)
        if "CacheManagerHelper;->applyAliPlayerGlobalConfig" not in m_new:
            m_new, n_global = re.subn(
                r"(invoke-static\s+\{[^}]+\},\s+Lcom/aliyun/player/AliPlayerGlobalSettings;->enableLocalCache\(ZILjava/lang/String;\)V)",
                r"\1\n\n    invoke-static {}, Lapp/patches/cache/CacheManagerHelper;->applyAliPlayerGlobalConfig()V",
                m_new,
                count=1,
            )
            if n_global == 0:
                raise RuntimeError("enableLocalCache call not found in ORPlayerImpl")

        if m_new == m_orig:
            return None
        return text.replace(m_orig, m_new, 1)

    return _patch_file(root, rel, transform, required=True, verbose=verbose, tag="ORPlayerImpl AliPlayer cache cap")


def _patch_aliplayer_preload(root: Path, verbose: bool) -> bool:
    rel = _find_smali_rel(root, "com/transsion/player/orplayer/ORPlayerPreloadManager.smali")

    def transform(text: str) -> Optional[str]:
        if "CacheManagerHelper;->applyAliPlayerGlobalConfig" in text:
            return None
        updated, n = re.subn(
            r"(invoke-static\s+\{[^}]+\},\s+Lcom/aliyun/player/AliPlayerGlobalSettings;->enableLocalCache\(ZILjava/lang/String;\)V)",
            r"\1\n\n    invoke-static {}, Lapp/patches/cache/CacheManagerHelper;->applyAliPlayerGlobalConfig()V",
            text,
            count=1,
        )
        if n == 0:
            raise RuntimeError("enableLocalCache call not found in ORPlayerPreloadManager")
        return updated

    return _patch_file(root, rel, transform, required=True, verbose=verbose, tag="ORPlayerPreloadManager global config")


# ---------------------------------------------------------------------------
# 3. Media3 SimpleCache: Cap ShortTV / ExoPlayer preload cache to 100 MB
# ---------------------------------------------------------------------------

def _patch_media3_cache(root: Path, verbose: bool) -> bool:
    rel = _find_smali_rel(root, "co/a.smali")

    def transform(text: str) -> Optional[str]:
        if "0x12c00000" not in text:
            return None
        return text.replace("const-wide/32 v4, 0x12c00000", "const-wide/32 v4, 0x6400000", 1)

    return _patch_file(root, rel, transform, required=True, verbose=verbose, tag="Media3 SimpleCache 100MB cap")


# ---------------------------------------------------------------------------
# 4. Glide Disk Cache: Cap image_manager_disk_cache to 100 MB
# ---------------------------------------------------------------------------

def _patch_glide_disk_cache(root: Path, verbose: bool) -> bool:
    rel = _find_smali_rel(root, "com/transsion/base/image/CustomGlideModule.smali")

    def transform(text: str) -> Optional[str]:
        if "InternalCacheDiskCacheFactory" in text:
            return None
        anchor = (
            ".method public applyOptions(Landroid/content/Context;Lcom/bumptech/glide/GlideBuilder;)V\n"
            "    .locals 2\n\n"
            '    const-string v0, "context"\n\n'
            "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            '    const-string v0, "builder"\n\n'
            "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V"
        )
        if anchor not in text:
            raise RuntimeError("applyOptions anchor not found in CustomGlideModule.smali")

        replacement = (
            ".method public applyOptions(Landroid/content/Context;Lcom/bumptech/glide/GlideBuilder;)V\n"
            "    .locals 3\n\n"
            '    const-string v0, "context"\n\n'
            "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            '    const-string v0, "builder"\n\n'
            "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    new-instance v0, Lcom/bumptech/glide/load/engine/cache/InternalCacheDiskCacheFactory;\n\n"
            "    const-wide/32 v1, 0x6400000\n\n"
            "    invoke-direct {v0, p1, v1, v2}, Lcom/bumptech/glide/load/engine/cache/InternalCacheDiskCacheFactory;-><init>(Landroid/content/Context;J)V\n\n"
            "    invoke-virtual {p2, v0}, Lcom/bumptech/glide/GlideBuilder;->setDiskCache(Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;)Lcom/bumptech/glide/GlideBuilder;"
        )
        return text.replace(anchor, replacement, 1)

    return _patch_file(root, rel, transform, required=True, verbose=verbose, tag="CustomGlideModule 100MB disk cache")


# ---------------------------------------------------------------------------
# 5. Settings UI: "Clear cache" row with live size & async wipe
# ---------------------------------------------------------------------------

def _patch_setting_activity(root: Path, verbose: bool) -> bool:
    rel = _find_smali_rel(root, "com/transsion/usercenter/setting/SettingActivity.smali")

    def transform(text: str) -> Optional[str]:
        if "clearCacheItem:Lvw/b;" in text:
            return None

        updated = text

        # A. Add clearCacheItem field
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor + "\n\n.field private clearCacheItem:Lvw/b;",
            1,
        )

        # B. Insert "Clear cache" item at the very end of the App Settings card in initData()
        nsfw_anchor = (
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->nsfwContentItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )
        oled_anchor = (
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->oledModeItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )
        clean_anchor = (
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    iget-object v2, v0, Lcom/transsion/usercenter/setting/SettingActivity;->p:Lvw/b;\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
            "    # Hide login button"
        )
        stock_anchor = (
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-direct/range {p0 .. p0}, Lcom/transsion/usercenter/setting/SettingActivity;->O0()Lvw/b;\n\n"
            "    move-result-object v2\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        clear_item_injection = (
            "\n    # Miku Clear cache block\n"
            "    # Convert preceding bottom row background to middle row (white_6)\n"
            "    invoke-interface {v1}, Ljava/util/List;->size()I\n\n"
            "    move-result v2\n\n"
            "    add-int/lit8 v2, v2, -0x1\n\n"
            "    if-ltz v2, :cond_miku_cache_no_prev\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    check-cast v2, Lvw/b;\n\n"
            "    sget v3, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
            "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-virtual {v2, v3}, Lvw/b;->l(Ljava/lang/Integer;)V\n\n"
            "    :cond_miku_cache_no_prev\n"
            "    # Add Clear cache row (rounded bottom card)\n"
            "    new-instance v15, Lvw/b;\n\n"
            f"    sget v3, Lcom/transsion/usercenter/R$string;->profile_setting_clear_cache:I\n\n"
            '    const-string v5, "..."\n\n'
            "    sget v2, Lcom/transsion/baseui/R$drawable;->bg_radius_bottom_6_color_white_6p:I\n\n"
            "    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/16 v13, 0x3f2\n\n"
            "    const/4 v14, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/4 v7, 0x0\n\n"
            "    const/4 v8, 0x0\n\n"
            "    const/4 v9, 0x0\n\n"
            "    const/4 v10, 0x0\n\n"
            "    const/4 v11, 0x0\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v14}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->clearCacheItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        if nsfw_anchor in updated:
            updated = updated.replace(nsfw_anchor, nsfw_anchor + "\n" + clear_item_injection, 1)
        elif oled_anchor in updated:
            updated = updated.replace(oled_anchor, oled_anchor + "\n" + clear_item_injection, 1)
        elif clean_anchor in updated:
            prefix = clean_anchor.replace("\n\n    # Hide login button", "")
            updated = updated.replace(
                clean_anchor,
                prefix + "\n" + clear_item_injection + "\n\n    # Hide login button",
                1,
            )
        elif stock_anchor in updated:
            updated = updated.replace(
                stock_anchor,
                stock_anchor + "\n" + clear_item_injection,
                1,
            )
        else:
            raise RuntimeError("App settings card tail anchor not found in SettingActivity.initData()")

        # C. Trigger async size refresh at the end of initData() and in onResume()
        init_end_anchor = (
            "    iget-object v2, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-virtual {v1, v2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->q1(Ljava/util/List;)V\n\n"
            "    :cond_a\n"
            "    return-void"
        )
        if init_end_anchor not in updated:
            raise RuntimeError("initData end anchor not found in SettingActivity.smali")
        updated = updated.replace(
            init_end_anchor,
            "    iget-object v2, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-virtual {v1, v2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->q1(Ljava/util/List;)V\n\n"
            "    :cond_a\n"
            "    invoke-static/range {p0 .. p0}, Lapp/patches/cache/CacheManagerHelper;->refreshSettingCacheSize(Landroid/app/Activity;)V\n\n"
            "    return-void",
            1,
        )

        resume_re = re.compile(
            r"(\.method public onResume\(\)V\n\s+\.locals \d+.*?)(    return-void\n\.end method)",
            re.DOTALL,
        )
        m_res = resume_re.search(updated)
        if not m_res:
            raise RuntimeError("onResume anchor not found in SettingActivity.smali")
        updated = (
            updated[: m_res.start()]
            + m_res.group(1)
            + "    invoke-static {p0}, Lapp/patches/cache/CacheManagerHelper;->refreshSettingCacheSize(Landroid/app/Activity;)V\n\n"
            + m_res.group(2)
            + updated[m_res.end() :]
        )

        # D. Intercept Clear cache tap in g1() before UserSettingType switch
        click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
        if click_anchor not in updated:
            raise RuntimeError("Click handler anchor not found in SettingActivity.g1")

        click_injection = (
            "    :cond_0\n"
            "    check-cast p1, Lvw/b;\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->clearCacheItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_cache_skip\n\n"
            "    invoke-virtual {p1}, Lvw/b;->c()Z\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :cond_miku_cache_busy\n\n"
            "    const/4 v0, 0x1\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->n(Z)V\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->a:Lcom/transsion/usercenter/setting/adapter/d;\n\n"
            "    if-eqz v0, :cond_miku_cache_no_adapter\n\n"
            "    invoke-virtual {v0, p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V\n\n"
            "    :cond_miku_cache_no_adapter\n"
            "    invoke-static {p0}, Lapp/patches/cache/CacheManagerHelper;->clearSettingCaches(Landroid/app/Activity;)V\n\n"
            "    :cond_miku_cache_busy\n"
            "    return-void\n\n"
            "    :cond_miku_cache_skip"
        )
        updated = updated.replace(click_anchor, click_injection, 1)

        # E. Append public callbacks onCacheSizeComputed(J)V and onCacheCleared()V
        callbacks = (
            "\n\n.method public final onCacheSizeComputed(J)V\n"
            "    .locals 2\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->clearCacheItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_done\n\n"
            "    invoke-direct {p0, p1, p2}, Lcom/transsion/usercenter/setting/SettingActivity;->N0(J)Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->m(Ljava/lang/String;)V\n\n"
            "    const/4 v1, 0x0\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->n(Z)V\n\n"
            "    iget-object v1, p0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I\n\n"
            "    move-result v0\n\n"
            "    if-ltz v0, :cond_done\n\n"
            "    iget-object v1, p0, Lcom/transsion/usercenter/setting/SettingActivity;->a:Lcom/transsion/usercenter/setting/adapter/d;\n\n"
            "    if-eqz v1, :cond_done\n\n"
            "    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V\n\n"
            "    :cond_done\n"
            "    return-void\n"
            ".end method\n\n"
            ".method public final onCacheCleared()V\n"
            "    .locals 6\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->clearCacheItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_toast\n\n"
            '    const-string v1, "0 KB"\n\n'
            "    invoke-virtual {v0, v1}, Lvw/b;->m(Ljava/lang/String;)V\n\n"
            "    const/4 v1, 0x0\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->n(Z)V\n\n"
            "    iget-object v1, p0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I\n\n"
            "    move-result v0\n\n"
            "    if-ltz v0, :cond_toast\n\n"
            "    iget-object v1, p0, Lcom/transsion/usercenter/setting/SettingActivity;->a:Lcom/transsion/usercenter/setting/adapter/d;\n\n"
            "    if-eqz v1, :cond_toast\n\n"
            "    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V\n\n"
            "    :cond_toast\n"
            "    sget-object v0, Luh/b;->a:Luh/b$a;\n\n"
            "    const/4 v1, 0x0\n\n"
            "    sget v2, Lcom/transsion/usercenter/R$string;->user_setting_clear_cache_success:I\n\n"
            "    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;\n\n"
            "    move-result-object v2\n\n"
            "    const/16 v3, 0x51\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/high16 v5, 0x42800000    # 64.0f\n\n"
            "    invoke-static {v5}, Lcom/blankj/utilcode/util/a0;->a(F)I\n\n"
            "    move-result v5\n\n"
            "    invoke-virtual/range {v0 .. v5}, Luh/b$a;->g(ILjava/lang/CharSequence;III)V\n\n"
            "    return-void\n"
            ".end method\n"
        )
        updated = updated.rstrip() + callbacks

        return updated

    return _patch_file(root, rel, transform, required=True, verbose=verbose, tag="SettingActivity Clear cache UI")


# ---------------------------------------------------------------------------
# Entry Point
# ---------------------------------------------------------------------------

def apply_hook(decompiled_dir: str, app_profile, verbose: bool = False) -> None:
    root = Path(decompiled_dir)
    applied = 0
    applied += int(_patch_subroom_app_like(root, verbose))
    applied += int(_patch_aliplayer_impl(root, verbose))
    applied += int(_patch_aliplayer_preload(root, verbose))
    applied += int(_patch_media3_cache(root, verbose))
    applied += int(_patch_glide_disk_cache(root, verbose))
    applied += int(_patch_setting_activity(root, verbose))

    if verbose or applied > 0:
        print(f"  -> Applied cache management caps, LRU pruning & Clear cache UI across {applied} target file(s)")
