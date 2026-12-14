#!/usr/bin/env python3
"""
Independent hook: jiohotstar_pip_mode

Implements JioHotstar-style Picture-in-Picture & System Control Center playback:
  1. Auto-PiP ONLY on Home / app switch while video is playing (never when
     paused; never on in-app Back press; no manual PiP button in player UI).
  2. Smooth in-place PiP (hides non-video UI chrome, expands video full-bleed
     with aspect ratio and sourceRectHint, keeps playback alive during PiP).
  3. JioHotstar-style PiP window controls: Rewind 10s (<<), Play/Pause,
     Forward 10s (>>) alongside native Expand (returns cleanly to portrait/
     vertical screen), Close, and Settings actions.
  4. Screen-lock auto-pause without auto-resume on unlock.
  5. Live System UI Control Center media controls while playing, explicitly
     omitting video thumbnail/artwork.
  6. Settings ("Picture-in-Picture" / "पिक्चर-इन-पिक्चर") toggle switch.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


_ICON_DRAWABLES: dict[str, str] = {
    "ic_pip_rewind_10.xml": (
        '<vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
        '    android:width="24dp"\n'
        '    android:height="24dp"\n'
        '    android:viewportWidth="24"\n'
        '    android:viewportHeight="24">\n'
        '    <path\n'
        '        android:fillColor="#FFFFFFFF"\n'
        '        android:pathData="M11,18V6l-8.5,6 8.5,6zm0.5,-6l8.5,6V6l-8.5,6z" />\n'
        '</vector>\n'
    ),
    "ic_pip_forward_10.xml": (
        '<vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
        '    android:width="24dp"\n'
        '    android:height="24dp"\n'
        '    android:viewportWidth="24"\n'
        '    android:viewportHeight="24">\n'
        '    <path\n'
        '        android:fillColor="#FFFFFFFF"\n'
        '        android:pathData="M4,18l8.5,-6L4,6v12zm9,-12v12l8.5,-6L13,6z" />\n'
        '</vector>\n'
    ),
    "ic_pip_play.xml": (
        '<vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
        '    android:width="24dp"\n'
        '    android:height="24dp"\n'
        '    android:viewportWidth="24"\n'
        '    android:viewportHeight="24">\n'
        '    <path\n'
        '        android:fillColor="#FFFFFFFF"\n'
        '        android:pathData="M8,5.14v14l11,-7 -11,-7z" />\n'
        '</vector>\n'
    ),
    "ic_pip_pause.xml": (
        '<vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
        '    android:width="24dp"\n'
        '    android:height="24dp"\n'
        '    android:viewportWidth="24"\n'
        '    android:viewportHeight="24">\n'
        '    <path\n'
        '        android:fillColor="#FFFFFFFF"\n'
        '        android:pathData="M6,19h4V5H6v14zm8,-14v14h4V5h-4z" />\n'
        '</vector>\n'
    ),
}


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


def _find_smali(root: Path, rel_path: str) -> Optional[Path]:
    for entry in sorted(root.iterdir()):
        if entry.is_dir() and (entry.name == "smali" or entry.name.startswith("smali_classes")):
            candidate = entry / rel_path
            if candidate.is_file():
                return candidate
    return None


def _replace_method(smali: str, signature_prefix: str, new_body_with_locals: str) -> tuple[str, int]:
    pattern = re.compile(
        r"(" + re.escape(signature_prefix) + r"\n)(?:.*?)\n(\.end method)",
        re.DOTALL,
    )
    return pattern.subn(lambda m: f"{m.group(1)}{new_body_with_locals}\n{m.group(2)}", smali, count=1)


def _inject_at_method_entry(smali: str, signature_prefix: str, snippet: str) -> tuple[str, int]:
    pattern = re.compile(
        r"(" + re.escape(signature_prefix) + r"\n\s+\.locals \d+\n)",
        re.DOTALL,
    )
    return pattern.subn(lambda m: f"{m.group(1)}\n{snippet}\n", smali, count=1)


def _inject_after_super(smali: str, signature_prefix: str, super_line_regex: str, snippet: str) -> tuple[str, int]:
    pattern = re.compile(
        r"(" + re.escape(signature_prefix) + r".*?" + super_line_regex + r"\n)",
        re.DOTALL,
    )
    return pattern.subn(lambda m: f"{m.group(1)}\n{snippet}\n", smali, count=1)


def _ensure_drawables(root: Path, verbose: bool) -> int:
    drawable_dir = root / "res" / "drawable"
    drawable_dir.mkdir(parents=True, exist_ok=True)
    wrote = 0
    for name, content in _ICON_DRAWABLES.items():
        target = drawable_dir / name
        if not target.is_file() or target.read_text(encoding="utf-8", errors="ignore") != content:
            target.write_text(content, encoding="utf-8")
            wrote += 1
            if verbose:
                print(f"    [OK] PiP vector icon ({name})")
    return wrote


def _patch_player_activities(root: Path, verbose: bool) -> int:
    targets = (
        "com/transsion/moviedetail/activity/MovieDetailActivity.smali",
        "com/transsion/videodetail/StreamDetailActivity.smali",
        "com/transsion/postdetail/ui/activity/LocalVideoDetailActivity.smali",
    )
    changes = 0
    for rel in targets:
        path = _find_smali(root, rel)
        if path is None:
            raise RuntimeError(f"Player Activity not found: {rel}")

        def transform(text: str, *, _rel: str = rel) -> Optional[str]:
            if "JioPipHelper;->onUserLeaveHint" in text:
                return None

            m_super = re.search(r"^\.super (L[^;]+;)", text, re.MULTILINE)
            if not m_super:
                raise RuntimeError(f"Could not find .super in {_rel}")
            super_cls = m_super.group(1)
            updated = text

            # 1. Hook or add onResume()V
            if ".method public onResume()V" in updated:
                updated, n = _inject_after_super(
                    updated,
                    ".method public onResume()V",
                    r"\s+invoke-super \{p0\}, L[^;]+;->onResume\(\)V",
                    "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->onActivityResumed(Landroid/app/Activity;)V",
                )
                if n == 0:
                    raise RuntimeError(f"Failed to hook existing onResume() in {_rel}")
                resume_insert_anchor = ".method public onResume()V"
            else:
                on_resume_block = (
                    ".method public onResume()V\n"
                    "    .locals 0\n\n"
                    f"    invoke-super {{p0}}, {super_cls}->onResume()V\n\n"
                    "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->onActivityResumed(Landroid/app/Activity;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                )
                updated, n = re.subn(
                    r"(\.method (?:public|protected) onPause\(\)V)",
                    on_resume_block + r"\1",
                    updated,
                    count=1,
                )
                if n == 0:
                    raise RuntimeError(f"Could not find onPause anchor to insert onResume in {_rel}")
                resume_insert_anchor = ".method public onResume()V"

            # 2. Insert onStop(), onUserLeaveHint(), onPictureInPictureModeChanged(), and onDestroy() if missing
            has_existing_destroy = (
                ".method protected onDestroy()V" in updated
                or ".method public onDestroy()V" in updated
            )
            extra_methods = ""
            if ".method public onStop()V" not in updated:
                extra_methods += (
                    ".method public onStop()V\n"
                    "    .locals 0\n\n"
                    f"    invoke-super {{p0}}, {super_cls}->onStop()V\n\n"
                    "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->onActivityStopped(Landroid/app/Activity;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                )
            if ".method public onUserLeaveHint()V" not in updated:
                extra_methods += (
                    ".method public onUserLeaveHint()V\n"
                    "    .locals 0\n\n"
                    f"    invoke-super {{p0}}, {super_cls}->onUserLeaveHint()V\n\n"
                    "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->onUserLeaveHint(Landroid/app/Activity;)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                )
            if ".method public onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V" not in updated:
                extra_methods += (
                    ".method public onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V\n"
                    "    .locals 0\n\n"
                    "    if-nez p1, :cond_pip_enter\n\n"
                    "    invoke-static {p0, p1}, Lapp/patches/ui/JioPipHelper;->onPipModeChanged(Landroid/app/Activity;Z)V\n\n"
                    f"    invoke-super {{p0, p1, p2}}, {super_cls}->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V\n\n"
                    "    return-void\n\n"
                    "    :cond_pip_enter\n"
                    f"    invoke-super {{p0, p1, p2}}, {super_cls}->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V\n\n"
                    "    invoke-static {p0, p1}, Lapp/patches/ui/JioPipHelper;->onPipModeChanged(Landroid/app/Activity;Z)V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                )
            if not has_existing_destroy:
                extra_methods += (
                    ".method protected onDestroy()V\n"
                    "    .locals 1\n\n"
                    f"    invoke-super {{p0}}, {super_cls}->onDestroy()V\n\n"
                    "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->onActivityDestroyed(Landroid/app/Activity;)V\n\n"
                    "    sget-object v0, Lcom/transsion/player/mediasession/h;->a:Lcom/transsion/player/mediasession/h;\n\n"
                    "    invoke-virtual {v0}, Lcom/transsion/player/mediasession/h;->p()V\n\n"
                    "    return-void\n"
                    ".end method\n\n"
                )

            if extra_methods:
                updated = updated.replace(resume_insert_anchor, extra_methods + resume_insert_anchor, 1)

            # 3. Hook existing onDestroy()V if present
            if has_existing_destroy:
                destroy_sig = (
                    ".method protected onDestroy()V"
                    if ".method protected onDestroy()V" in updated
                    else ".method public onDestroy()V"
                )
                updated, n = _inject_after_super(
                    updated,
                    destroy_sig,
                    r"\s+invoke-super \{p0\}, L[^;]+;->onDestroy\(\)V",
                    "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->onActivityDestroyed(Landroid/app/Activity;)V",
                )
                if n == 0:
                    raise RuntimeError(f"Failed to hook existing onDestroy() in {_rel}")

            if "JioPipHelper;->onActivityPaused" not in updated:
                updated, n_pause = _inject_at_method_entry(
                    updated,
                    ".method public onPause()V",
                    "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->onActivityPaused(Landroid/app/Activity;)V",
                )
                if n_pause == 0:
                    raise RuntimeError(f"Failed to hook onPause() in {_rel}")

            return updated

        if _patch_file(path, transform, verbose=verbose, tag="Player Activity PiP lifecycle"):
            changes += 1

    return changes


def _patch_video_pip_manager(root: Path, verbose: bool) -> int:
    path = _find_smali(root, "com/transsion/videofloat/manager/VideoPipManagerImp.smali")
    if path is None:
        raise RuntimeError("VideoPipManagerImp.smali not found")

    def transform(text: str) -> Optional[str]:
        if "JioPipHelper;->updatePipParams" in text:
            return None

        updated = text
        replacements = (
            (
                ".method public a(Landroidx/fragment/app/FragmentActivity;ZZLandroid/view/ViewGroup;)Landroid/app/PictureInPictureParams;",
                "    .locals 0\n\n"
                "    invoke-static {p1, p3, p4}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;\n\n"
                "    move-result-object p1\n\n"
                "    return-object p1",
            ),
            (
                ".method public c()Z",
                "    .locals 1\n\n"
                "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z\n\n"
                "    move-result v0\n\n"
                "    return v0",
            ),
            (
                ".method public d(Z)V",
                "    .locals 0\n\n"
                "    invoke-static {p1}, Lapp/patches/ui/JioPipHelper;->onPlaybackStateChanged(Z)V\n\n"
                "    return-void",
            ),
            (
                ".method public f(Lcom/transsion/player/orplayer/g;)Z",
                "    .locals 0\n\n"
                "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActiveActivityInPip()Z\n\n"
                "    move-result p1\n\n"
                "    return p1",
            ),
            (".method public g()Z", "    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0"),
            (".method public h(Landroidx/fragment/app/FragmentActivity;Lpx/a;)V", "    .locals 0\n\n    return-void"),
            (".method public i(Landroidx/fragment/app/FragmentActivity;)V", "    .locals 0\n\n    return-void"),
            (".method public isPlaying()Z", "    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0"),
            (
                ".method public j()Z",
                "    .locals 1\n\n"
                "    invoke-static {}, Lapp/patches/ui/JioPipUiPatchHelper;->shouldSuppressAutoRotation()Z\n\n"
                "    move-result v0\n\n"
                "    return v0",
            ),
            (".method public k(Landroidx/fragment/app/FragmentActivity;Lpx/a;Lcom/transsion/videofloat/bean/FloatActionType;Z)V", "    .locals 0\n\n    return-void"),
            (".method public onPipModeChanged(Z)V", "    .locals 0\n\n    return-void"),
            (".method private final N()V", "    .locals 0\n\n    return-void"),
            (".method private final O()V", "    .locals 0\n\n    return-void"),
        )
        for sig, body in replacements:
            updated, n = _replace_method(updated, sig, body)
            if n == 0:
                raise RuntimeError(f"Method not found in VideoPipManagerImp: {sig}")
        return updated

    return 1 if _patch_file(path, transform, verbose=verbose, tag="VideoPipManagerImp neutralizer") else 0


def _patch_disable_float_back_and_fallback(root: Path, verbose: bool) -> int:
    """Disable legacy Back/Icon/VideoFloat triggers so Back returns straight home cleanly."""
    targets = (
        ("com/transsion/moviedetail/fragment/MovieDetailFragment.smali", ".method private final M1(Lcom/transsion/videofloat/bean/FloatActionType;)Z"),
        ("com/transsion/videodetail/StreamDetailFragment.smali", ".method private final g2(Lcom/transsion/videofloat/bean/FloatActionType;)Z"),
        ("com/transsion/postdetail/layer/local/a0.smali", ".method public e(Lcom/transsion/videofloat/bean/FloatActionType;)Z"),
    )
    changes = 0
    for rel, sig in targets:
        path = _find_smali(root, rel)
        if path is None:
            raise RuntimeError(f"Fragment/Layer not found: {rel}")

        def transform(text: str, *, _sig: str = sig, _rel: str = rel) -> Optional[str]:
            sentinel = f"{_sig}\n    .locals 0\n\n    const/4 p1, 0x0\n\n    return p1\n.end method"
            if sentinel in text:
                return None
            updated, n = _replace_method(text, _sig, "    .locals 0\n\n    const/4 p1, 0x0\n\n    return p1")
            if n == 0:
                raise RuntimeError(f"Method {_sig} not found in {_rel}")
            return updated

        if _patch_file(path, transform, verbose=verbose, tag="Disable Back/VideoFloat miniplayer"):
            changes += 1
    return changes


def _patch_pip_pause_guards(root: Path, verbose: bool) -> int:
    changes = 0

    # 1. LongVodPlayerView (used by MovieDetail & StreamDetail)
    vod_path = _find_smali(root, "com/transsion/player/longvideo/ui/LongVodPlayerView.smali")
    if vod_path is None:
        raise RuntimeError("LongVodPlayerView.smali not found")

    def transform_vod(text: str) -> Optional[str]:
        if "JioPipUiPatchHelper;->enforcePipUiForView" in text:
            return None

        updated = text
        bg_guard = (
            "    if-eqz p1, :cond_pip_bg_ok\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isViewInPip(Landroid/view/View;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_pip_bg_ok\n\n"
            "    return-void\n\n"
            "    :cond_pip_bg_ok"
        )
        if "cond_pip_bg_ok" not in updated:
            updated, n1 = _inject_at_method_entry(updated, ".method public onBackgroundStatusChange(Z)V", bg_guard)
            if n1 == 0:
                raise RuntimeError("onBackgroundStatusChange(Z) not found in LongVodPlayerView.smali")

        pause_guard = (
            "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isViewInPip(Landroid/view/View;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_pip_pause_ok\n\n"
            "    return-void\n\n"
            "    :cond_pip_pause_ok"
        )
        if "cond_pip_pause_ok" not in updated:
            updated, n2 = _inject_at_method_entry(updated, ".method public onViewPause()V", pause_guard)
            if n2 == 0:
                raise RuntimeError("onViewPause() not found in LongVodPlayerView.smali")

        pip_ui_guard_f2 = (
            "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isViewInPip(Landroid/view/View;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_pip_f2_ok\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->enforcePipUiForView(Landroid/view/View;)V\n\n"
            "    return-void\n\n"
            "    :cond_pip_f2_ok"
        )
        updated, n3 = _inject_at_method_entry(updated, ".method private final f2(Z)V", pip_ui_guard_f2)
        if n3 == 0:
            raise RuntimeError("f2(Z) not found in LongVodPlayerView.smali")

        pip_ui_guard_status = (
            "    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isViewInPip(Landroid/view/View;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_pip_status_ok\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->enforcePipUiForView(Landroid/view/View;)V\n\n"
            "    return-void\n\n"
            "    :cond_pip_status_ok"
        )
        updated, n4 = _inject_at_method_entry(updated, ".method private final setPauseViewStatus(Z)V", pip_ui_guard_status)
        if n4 == 0:
            raise RuntimeError("setPauseViewStatus(Z) not found in LongVodPlayerView.smali")

        cfg_target = (
            ".method protected onConfigurationChanged(Landroid/content/res/Configuration;)V\n"
            "    .locals 3\n\n"
            "    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V"
        )
        cfg_repl = (
            cfg_target
            + "\n\n    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isViewInPip(Landroid/view/View;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_pip_cfg_ok\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->enforcePipUiForView(Landroid/view/View;)V\n\n"
            "    return-void\n\n"
            "    :cond_pip_cfg_ok"
        )
        if cfg_target in updated:
            updated = updated.replace(cfg_target, cfg_repl, 1)

        n0_target = (
            "    invoke-direct {p0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->m1()Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_0\n\n"
            "    invoke-direct {p0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->y2()V"
        )
        n0_repl = (
            "    iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->y:Z\n\n"
            "    if-nez v0, :cond_0\n\n"
            + n0_target
        )
        if n0_target in updated:
            updated = updated.replace(n0_target, n0_repl, 1)

        return updated

    if _patch_file(vod_path, transform_vod, verbose=verbose, tag="LongVodPlayerView PiP pause/media guard"):
        changes += 1

    vod_k_path = _find_smali(root, "com/transsion/player/longvideo/ui/LongVodPlayerView$k.smali")
    if vod_k_path is not None:
        def transform_vod_k(text: str) -> Optional[str]:
            target = (
                "    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$isUGCPauseShowing$p(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;)Z\n\n"
                "    move-result p1\n\n"
                "    if-nez p1, :cond_1\n\n"
                "    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$k;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;"
            )
            if "access$isPressedPause$p" in text.split("onPrepare(Lao/e;)")[-1].split(".end method")[0]:
                return None
            if target not in text:
                return None
            repl = (
                "    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$isUGCPauseShowing$p(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;)Z\n\n"
                "    move-result p1\n\n"
                "    if-nez p1, :cond_1\n\n"
                "    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$k;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n"
                "    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$isPressedPause$p(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;)Z\n\n"
                "    move-result p1\n\n"
                "    if-nez p1, :cond_1\n\n"
                "    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$k;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;"
            )
            return text.replace(target, repl, 1)

        if _patch_file(vod_k_path, transform_vod_k, verbose=verbose, tag="LongVodPlayerView$k preserve user pause on prepare"):
            changes += 1

    # 2. LocalVideoDetail Layer (a0.smali)
    a0_path = _find_smali(root, "com/transsion/postdetail/layer/local/a0.smali")
    if a0_path is None:
        raise RuntimeError("a0.smali not found")

    def transform_a0(text: str) -> Optional[str]:
        if "JioPipHelper;->isActivityInPip" in text and "JioPipHelper;->onPlaybackStateChanged" in text:
            return None

        updated = text
        if "JioPipHelper;->isActivityInPip" not in updated:
            n_guard = (
                "    iget-object v0, p0, Lcom/transsion/postdetail/layer/local/a0;->k:Landroidx/fragment/app/Fragment;\n\n"
                "    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_pip_chk\n\n"
                "    return-void\n\n"
                "    :cond_pip_chk"
            )
            updated, n = _inject_at_method_entry(updated, ".method public n()V", n_guard)
            if n == 0:
                raise RuntimeError("n()V not found in a0.smali")

        if "JioPipHelper;->onPlaybackStateChanged" not in updated:
            for sig, state in (
                (".method public onCompletion(Lao/e;)V", "0x0"),
                (".method public onVideoPause(Lao/e;)V", "0x0"),
                (".method public onVideoStart(Lao/e;)V", "0x1"),
            ):
                hook_line = (
                    f"    const/4 v0, {state}\n\n"
                    "    invoke-static {v0}, Lapp/patches/ui/JioPipHelper;->onPlaybackStateChanged(Z)V"
                )
                updated, n = _inject_at_method_entry(updated, sig, hook_line)
                if n == 0:
                    raise RuntimeError(f"{sig} not found in a0.smali")

        return updated

    if _patch_file(a0_path, transform_a0, verbose=verbose, tag="LocalVideo Layer PiP pause & playback state"):
        changes += 1

    u0_path = _find_smali(root, "com/transsion/postdetail/layer/local/u0.smali")
    if u0_path is not None:
        def transform_u0(text: str) -> Optional[str]:
            if "cond_pip_u0_u2_ok" in text:
                return None
            guard = (
                "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActiveActivityInPip()Z\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :cond_pip_u0_u2_ok\n\n"
                "    return-void\n\n"
                "    :cond_pip_u0_u2_ok"
            )
            updated, n = _inject_at_method_entry(text, ".method public u2(Z)V", guard)
            return updated if n > 0 else None

        if _patch_file(u0_path, transform_u0, verbose=verbose, tag="LocalVideoLandLayer PiP controls guard"):
            changes += 1

    # 3. ko/a.smali (LongVodPlayerView listener)
    ko_path = _find_smali(root, "ko/a.smali")
    if ko_path is None:
        raise RuntimeError("ko/a.smali not found")

    def transform_ko(text: str) -> Optional[str]:
        if "JioPipHelper;->onPlaybackStateChanged" in text:
            return None
        updated = text
        for sig, state in (
            (".method public onCompletion(Lao/e;)V", "0x0"),
            (".method public onVideoPause(Lao/e;)V", "0x0"),
            (".method public onVideoStart(Lao/e;)V", "0x1"),
        ):
            hook_line = (
                f"    const/4 v0, {state}\n\n"
                "    invoke-static {v0}, Lapp/patches/ui/JioPipHelper;->onPlaybackStateChanged(Z)V"
            )
            updated, n = _inject_at_method_entry(updated, sig, hook_line)
            if n == 0:
                raise RuntimeError(f"{sig} not found in ko/a.smali")
        return updated

    if _patch_file(ko_path, transform_ko, verbose=verbose, tag="ko/a.smali PiP playback state"):
        changes += 1

    return changes


def _patch_media_session_no_thumb(root: Path, verbose: bool) -> int:
    changes = 0

    h_path = _find_smali(root, "com/transsion/player/mediasession/h.smali")
    if h_path is None:
        raise RuntimeError("mediasession/h.smali not found")

    def transform_h(text: str) -> Optional[str]:
        if "JioPipHelper;->syncMediaMetadata" in text:
            return None
        updated = text

        # 1. Disable cover URL download/decode in n()V
        updated, n1 = _replace_method(updated, ".method private final n()V", "    .locals 0\n\n    return-void")
        if n1 == 0:
            raise RuntimeError("n()V not found in mediasession/h.smali")

        # 2. Sync artwork-free MediaMetadataCompat at entry of m(...)
        updated, n2 = _inject_at_method_entry(
            updated,
            ".method private final m(Lcom/transsion/player/mediasession/MediaService;Lcom/transsion/player/mediasession/MediaItem;Ljava/lang/Integer;Landroid/support/v4/media/session/MediaSessionCompat;)V",
            "    invoke-static {p4, p2}, Lapp/patches/ui/JioPipHelper;->syncMediaMetadata(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/transsion/player/mediasession/MediaItem;)V",
        )
        if n2 == 0:
            raise RuntimeError("m(...) not found in mediasession/h.smali")

        # 3. Strip NotificationCompat$Builder setLargeIcon(Bitmap) calls
        updated = re.sub(
            r"\n\s+invoke-virtual \{v\d+, v\d+\}, Landroidx/core/app/NotificationCompat\$m;->A\(Landroid/graphics/Bitmap;\)Landroidx/core/app/NotificationCompat\$m;\n",
            "\n",
            updated,
        )
        return updated

    if _patch_file(h_path, transform_h, verbose=verbose, tag="Control Center strip thumbnail & sync metadata (h.smali)"):
        changes += 1

    f_path = _find_smali(root, "com/transsion/player/mediasession/f.smali")
    if f_path is None:
        raise RuntimeError("mediasession/f.smali not found")

    def transform_f(text: str) -> Optional[str]:
        if "JioPipHelper;->syncMediaMetadata" in text:
            return None
        anchor = "    return-void\n.end method\n\n.method public f("
        if "->setMetadata(" in text and anchor in text:
            pass
        pattern = re.compile(
            r"(\.method public e\(Ljava/lang/String;Landroid/os/Bundle;\)V.*?)(\n    return-void\n\.end method)",
            re.DOTALL,
        )
        sync_snippet = (
            "\n    iget-object v0, p0, Lcom/transsion/player/mediasession/f;->f:Landroid/support/v4/media/session/MediaSessionCompat;\n\n"
            "    iget-object v1, p0, Lcom/transsion/player/mediasession/f;->h:Lcom/transsion/player/mediasession/MediaItem;\n\n"
            "    invoke-static {v0, v1}, Lapp/patches/ui/JioPipHelper;->syncMediaMetadata(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/transsion/player/mediasession/MediaItem;)V"
        )
        updated, n = pattern.subn(lambda m: f"{m.group(1)}{sync_snippet}{m.group(2)}", text, count=1)
        if n == 0:
            raise RuntimeError("e(String, Bundle) not found in mediasession/f.smali")
        return updated

    if _patch_file(f_path, transform_f, verbose=verbose, tag="MediaSession metadata sync on play (f.smali)"):
        changes += 1

    return changes


def _patch_setting_switch_adapter(root: Path, verbose: bool) -> int:
    provider = _find_smali(root, "com/transsion/usercenter/setting/adapter/g.smali")
    if provider is None:
        return 0

    def transform(text: str) -> Optional[str]:
        if "Lvw/b;->g()Ljava/lang/String;" in text:
            return None
        anchor = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V"
        )
        if anchor not in text:
            raise RuntimeError("Switch title binding anchor not found in setting/adapter/g.smali")
        replacement = (
            "    invoke-virtual {p2}, Lvw/b;->i()I\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :cond_miku_pip_title\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextById(I)V\n\n"
            "    goto :cond_miku_pip_title_done\n\n"
            "    :cond_miku_pip_title\n"
            "    invoke-virtual {p2}, Lvw/b;->g()Ljava/lang/String;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {v0, v1}, Lcom/tn/lib/widget/TnTextView;->setTextWithString(Ljava/lang/CharSequence;)V\n\n"
            "    :cond_miku_pip_title_done"
        )
        return text.replace(anchor, replacement, 1)

    return 1 if _patch_file(provider, transform, verbose=verbose, tag="Setting switch custom string title support") else 0


def _patch_setting_activity(root: Path, verbose: bool) -> int:
    setting_act = _find_smali(root, "com/transsion/usercenter/setting/SettingActivity.smali")
    if setting_act is None:
        return 0

    def transform(text: str) -> Optional[str]:
        if "pipModeItem:Lvw/b;" in text:
            return None

        updated = text

        # A. Add pipModeItem field
        field_anchor = ".field private final s:Lkotlin/Lazy;"
        if field_anchor not in updated:
            raise RuntimeError("Field anchor not found in SettingActivity.smali")
        updated = updated.replace(
            field_anchor,
            field_anchor + "\n\n.field private pipModeItem:Lvw/b;",
            1,
        )

        # B. Insert Picture-in-Picture switch row at the bottom of App Settings card
        pip_item_injection = (
            "\n    # Convert preceding bottom row background to middle row (white_6)\n"
            "    iget-object v1, v0, Lcom/transsion/usercenter/setting/SettingActivity;->c:Ljava/util/List;\n\n"
            "    invoke-interface {v1}, Ljava/util/List;->size()I\n\n"
            "    move-result v2\n\n"
            "    add-int/lit8 v2, v2, -0x1\n\n"
            "    if-ltz v2, :cond_miku_pip_no_prev\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    check-cast v2, Lvw/b;\n\n"
            "    sget v3, Lcom/tn/lib/widget/R$color;->white_6:I\n\n"
            "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-virtual {v2, v3}, Lvw/b;->l(Ljava/lang/Integer;)V\n\n"
            "    :cond_miku_pip_no_prev\n"
            "    # Add Picture-in-Picture switch row (rounded bottom card, ON by default)\n"
            "    new-instance v15, Lvw/b;\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    const/4 v5, 0x0\n\n"
            "    sget v13, Lcom/transsion/baseui/R$drawable;->bg_radius_bottom_6_color_white_6p:I\n\n"
            "    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v6\n\n"
            "    const/4 v7, 0x3\n\n"
            '    const-string v8, "Picture-in-Picture"\n\n'
            "    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;\n\n"
            "    move-result-object v9\n\n"
            "    invoke-virtual {v9}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;\n\n"
            "    move-result-object v9\n\n"
            '    const-string v10, "hi"\n\n'
            "    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v9\n\n"
            "    if-eqz v9, :cond_miku_pip_en\n\n"
            '    const-string v8, "\\u092a\\u093f\\u0915\\u094d\\u091a\\u0930-\\u0907\\u0928-\\u092a\\u093f\\u0915\\u094d\\u091a\\u0930"\n\n'
            "    :cond_miku_pip_en\n"
            "    const/4 v9, 0x0\n\n"
            "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z\n\n"
            "    move-result v10\n\n"
            "    const/4 v11, 0x1\n\n"
            "    const/4 v12, 0x0\n\n"
            "    move-object v2, v15\n\n"
            "    invoke-direct/range {v2 .. v12}, Lvw/b;-><init>(ILcom/transsion/usercenter/setting/bean/UserSettingType;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/String;ZZZZ)V\n\n"
            "    iput-object v15, v0, Lcom/transsion/usercenter/setting/SettingActivity;->pipModeItem:Lvw/b;\n\n"
            "    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        cache_block_anchor = "\n    # Miku Clear cache block"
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
            "    iget-object v2, v0, Lcom/transsion/usercenter/setting/SettingActivity;->p:Lvw/b;\n\n"
            "    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z"
        )

        if cache_block_anchor in updated:
            updated = updated.replace(
                cache_block_anchor,
                pip_item_injection + "\n" + cache_block_anchor,
                1,
            )
        elif nsfw_anchor in updated:
            updated = updated.replace(nsfw_anchor, nsfw_anchor + "\n" + pip_item_injection, 1)
        elif oled_anchor in updated:
            updated = updated.replace(oled_anchor, oled_anchor + "\n" + pip_item_injection, 1)
        elif clean_anchor in updated:
            prefix = clean_anchor.replace("\n\n    # Hide login button", "")
            updated = updated.replace(
                clean_anchor,
                prefix + "\n" + pip_item_injection + "\n\n    # Hide login button",
                1,
            )
        elif stock_anchor in updated:
            updated = updated.replace(stock_anchor, stock_anchor + "\n" + pip_item_injection, 1)
        else:
            raise RuntimeError("App settings card tail anchor not found in SettingActivity.initData()")

        # C. Keep pipModeItem synced on onResume()
        resume_re = re.compile(
            r"(\.method public onResume\(\)V\n\s+\.locals )(\d+)(.*?)(    return-void\n\.end method)",
            re.DOTALL,
        )
        m_res = resume_re.search(updated)
        if not m_res:
            raise RuntimeError("onResume method not found in SettingActivity.smali")
        new_locals = max(int(m_res.group(2)), 2)
        sync_code = (
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->pipModeItem:Lvw/b;\n\n"
            "    if-eqz v0, :cond_miku_pip_resume_done\n\n"
            "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z\n\n"
            "    move-result v1\n\n"
            "    invoke-virtual {v0, v1}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, v0}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    :cond_miku_pip_resume_done\n"
        )
        updated = (
            updated[: m_res.start()]
            + f"{m_res.group(1)}{new_locals}{m_res.group(3)}{sync_code}{m_res.group(4)}"
            + updated[m_res.end() :]
        )

        # D. Handle Picture-in-Picture row clicks in g1()
        click_anchor = "    :cond_0\n    check-cast p1, Lvw/b;"
        if click_anchor not in updated:
            raise RuntimeError("Click handler anchor not found in SettingActivity.g1")

        click_injection = (
            "    :cond_0\n"
            "    check-cast p1, Lvw/b;\n\n"
            "    iget-object v0, p0, Lcom/transsion/usercenter/setting/SettingActivity;->pipModeItem:Lvw/b;\n\n"
            "    if-ne p1, v0, :cond_miku_pip_skip\n\n"
            "    invoke-static {}, Lapp/patches/ui/JioPipHelper;->togglePipEnabled()Z\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1, v0}, Lvw/b;->p(Z)V\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/usercenter/setting/SettingActivity;->t1(Lvw/b;)V\n\n"
            "    return-void\n\n"
            "    :cond_miku_pip_skip"
        )
        updated = updated.replace(click_anchor, click_injection, 1)

        return updated

    return 1 if _patch_file(setting_act, transform, verbose=verbose, tag="SettingActivity Picture-in-Picture switch") else 0


def apply_hook(decompiled_dir: str | Path, app_profile, verbose: bool = False) -> bool:
    """Apply JioHotstar-style PiP, thumbnail-free Control Center controls, and Settings toggle."""
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying jiohotstar_pip_mode hook...")

    changes = 0
    changes += _ensure_drawables(root, verbose)
    changes += _patch_player_activities(root, verbose)
    changes += _patch_video_pip_manager(root, verbose)
    changes += _patch_disable_float_back_and_fallback(root, verbose)
    changes += _patch_pip_pause_guards(root, verbose)
    changes += _patch_media_session_no_thumb(root, verbose)
    changes += _patch_setting_switch_adapter(root, verbose)
    changes += _patch_setting_activity(root, verbose)

    if verbose:
        print(f"  [OK] jiohotstar_pip_mode applied across {changes} file edits")
    return changes > 0
