#!/usr/bin/env python3
"""
Custom video player & detail screen UI redesign hook (modern_video_player_redesign).

Rebuilds BOTH portrait and landscape player overlays (inspired by JioHotstar using
MovieBox's native controls, animations, double-tap, and scrub preview), title/metadata
block, 4-column Watchlist/Download/All/Language bar, collapsible scrolling header +
episode strip, and single-column bordered ForYou cards without disturbing upstream
patches when disabled.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Callable, Optional


# --- Shared File & Smali Helpers ---------------------------------------------


def _read(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="ignore")


def _write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def _sub_regex(
    text: str,
    pattern: str,
    replacement: str,
    *,
    count: int = 1,
    flags: int = 0,
    label: str = "",
) -> str:
    new_text, n = re.subn(pattern, replacement, text, count=count, flags=flags)
    if n == 0 and label:
        raise RuntimeError(f"Pattern not matched: {label}")
    return new_text


def _patch_file(
    root: Path,
    rel_path: str,
    transform: Callable[[str], Optional[str]],
    *,
    verbose: bool = False,
    tag: str = "",
) -> bool:
    path = root / rel_path
    if not path.exists():
        if verbose:
            print(f"    [WARN] Missing file for {tag}: {rel_path}")
        return False
    original = _read(path)
    updated = transform(original)
    if updated is None or updated == original:
        return False
    _write(path, updated)
    if verbose and tag:
        print(f"    [OK] {tag} ({rel_path})")
    return True


def _replace_method(smali: str, signature_prefix: str, new_body: str) -> str:
    """Replace an entire `.method ... .end method` block matching `signature_prefix`."""
    pattern = re.compile(
        rf"^{re.escape(signature_prefix)}.*?^\.end method",
        re.MULTILINE | re.DOTALL,
    )
    return _sub_regex(
        smali,
        pattern.pattern,
        new_body.strip(),
        count=1,
        flags=re.MULTILINE | re.DOTALL,
        label=signature_prefix,
    )


# --- Layout XML Templates ----------------------------------------------------

LONG_VOD_TOP_TOOL_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:layout_width="match_parent" android:layout_height="wrap_content" app:layout_constraintTop_toTopOf="@id/guideline"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <View android:id="@id/v_space_start" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <View android:id="@id/v_space_end" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_back" android:padding="8.0dp" android:visibility="gone" android:layout_width="44.0dp" android:layout_height="44.0dp" android:layout_marginTop="10.0dp" android:src="@mipmap/icon_white_back" android:scaleType="centerInside" android:layout_marginStart="8.0dp" app:layout_constraintStart_toEndOf="@id/v_space_start" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:textSize="16.5sp" android:textColor="@color/white" android:ellipsize="end" android:id="@id/vd_title" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="wrap_content" android:maxLines="1" android:layout_marginStart="8.0dp" android:layout_marginEnd="68.0dp" app:layout_constraintBottom_toBottomOf="@id/iv_back" app:layout_constraintEnd_toStartOf="@id/tvSubtitleSetting" app:layout_constraintStart_toEndOf="@id/iv_back" app:layout_constraintTop_toTopOf="@id/iv_back" style="@style/style_medium_text" />
    <TextView android:id="@id/tvUnlockHD" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:id="@id/tvDownloadView" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <com.transsion.baseui.widget.GradientTextView android:id="@id/tvPro" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:id="@id/tvSubtitleSetting" android:gravity="center" android:paddingStart="10.0dp" android:visibility="visible" android:layout_width="44.0dp" android:layout_height="44.0dp" android:layout_marginTop="10.0dp" android:layout_marginEnd="8.0dp" android:text="" app:drawableStartCompat="@drawable/ic_player_settings_gear" app:layout_constraintEnd_toStartOf="@id/tvFeedback" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:id="@id/tvFeedback" android:gravity="center" android:paddingStart="10.0dp" android:visibility="visible" android:layout_width="44.0dp" android:layout_height="44.0dp" android:layout_marginTop="10.0dp" android:layout_marginEnd="12.0dp" android:text="" app:drawableStartCompat="@drawable/ic_player_fullscreen_top" app:layout_constraintEnd_toStartOf="@id/v_space_end" app:layout_constraintTop_toTopOf="parent" />
</androidx.constraintlayout.widget.ConstraintLayout>
"""

LONG_VOD_PLAYER_MIDDLE_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:clipChildren="false" android:clipToPadding="false" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/guideline" app:layout_constraintEnd_toEndOf="@id/guideline" app:layout_constraintStart_toStartOf="@id/guideline" app:layout_constraintTop_toTopOf="@id/guideline"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <View android:id="@id/middle_guideline" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintDimensionRatio="h,16:9" app:layout_constraintLeft_toLeftOf="parent" app:layout_constraintRight_toRightOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <ViewStub android:id="@id/vs_forward_guide_middle" android:layout="@layout/layout_local_video_land_double_click_guide" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintEnd_toEndOf="@id/middle_guideline" app:layout_constraintStart_toStartOf="@id/middle_guideline" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
    <ViewStub android:id="@id/vs_forward_middle" android:visibility="gone" android:layout="@layout/long_vod_land_double_click" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="@id/middle_guideline" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
    <View android:id="@id/middle_gradient_top" android:background="@drawable/long_vod_shape_player_top_bg" android:layout_width="match_parent" android:layout_height="68.0dp" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
    <View android:id="@id/middle_gradient_bottom" android:background="@drawable/long_vod_shape_player_bottom_bg" android:layout_width="match_parent" android:layout_height="56.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" />
    <androidx.appcompat.widget.AppCompatImageView android:layout_gravity="start|center" android:id="@id/iv_back" android:visibility="gone" android:layout_width="24.0dp" android:layout_height="24.0dp" android:layout_marginTop="12.0dp" android:src="@mipmap/icon_white_back" android:scaleType="center" android:layout_marginStart="16.0dp" app:layout_constraintStart_toStartOf="@id/middle_guideline" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
    <include android:id="@id/layout_loading" layout="@layout/long_vod_layout_loading" />
    <FrameLayout android:id="@id/flUGCAutoPlayGroup" android:background="@color/black_60" android:focusable="true" android:visibility="gone" android:clickable="true" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintEnd_toEndOf="@id/middle_guideline" app:layout_constraintStart_toStartOf="@id/middle_guideline" app:layout_constraintTop_toTopOf="@id/middle_guideline">
        <ImageView android:layout_gravity="center" android:id="@id/ivUGCAutoPlayBtn" android:layout_width="wrap_content" android:layout_height="wrap_content" android:src="@mipmap/movie_detail_player" />
    </FrameLayout>
    <androidx.appcompat.widget.AppCompatTextView android:tag="tv_skip_backward_badge" android:textSize="13.0sp" android:textColor="@color/white" android:gravity="center" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginEnd="6.0dp" android:shadowColor="@color/black_50" android:shadowDy="1.0" android:shadowRadius="2.0" app:layout_constraintBottom_toBottomOf="@id/iv_float" app:layout_constraintEnd_toStartOf="@id/iv_float" app:layout_constraintTop_toTopOf="@id/iv_float" style="@style/style_regular_text" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_float" android:padding="4.0dp" android:layout_width="46.0dp" android:layout_height="46.0dp" android:src="@drawable/ic_player_rewind_10" android:scaleType="centerInside" android:layout_marginEnd="46.0dp" app:layout_goneMarginEnd="78.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintEnd_toStartOf="@id/iv_middle_pause" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_middle_pause" android:visibility="invisible" android:layout_width="64.0dp" android:layout_height="64.0dp" android:src="@drawable/ic_player_pause" android:scaleType="centerInside" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintEnd_toEndOf="@id/middle_guideline" app:layout_constraintStart_toStartOf="@id/middle_guideline" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_middle_screen_change" android:padding="4.0dp" android:layout_width="46.0dp" android:layout_height="46.0dp" android:src="@drawable/ic_player_forward_10" android:scaleType="centerInside" android:layout_marginStart="46.0dp" app:layout_goneMarginStart="78.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintStart_toEndOf="@id/iv_middle_pause" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
    <androidx.appcompat.widget.AppCompatTextView android:tag="tv_skip_forward_badge" android:textSize="13.0sp" android:textColor="@color/white" android:gravity="center" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginStart="6.0dp" android:shadowColor="@color/black_50" android:shadowDy="1.0" android:shadowRadius="2.0" app:layout_constraintBottom_toBottomOf="@id/iv_middle_screen_change" app:layout_constraintStart_toEndOf="@id/iv_middle_screen_change" app:layout_constraintTop_toTopOf="@id/iv_middle_screen_change" style="@style/style_regular_text" />
    <LinearLayout android:orientation="horizontal" android:gravity="center_vertical" android:id="@id/ll_middle_bottom_controller" android:clipChildren="false" android:clipToPadding="false" android:layout_width="0.0dp" android:layout_height="20.0dp" android:layout_marginBottom="-2.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintEnd_toEndOf="@id/middle_guideline" app:layout_constraintStart_toStartOf="@id/middle_guideline">
        <com.tn.lib.view.SecondariesSeekBar android:id="@id/seek_bar_middle" android:layout_gravity="center_vertical" android:background="@color/transparent" android:layout_width="0.0dp" android:layout_height="20.0dp" android:layout_weight="1.0" android:maxHeight="2.5dp" android:minHeight="2.5dp" android:paddingStart="0.0dp" android:paddingEnd="0.0dp" android:layout_marginStart="14.0dp" android:layout_marginEnd="8.0dp" app:ssb_bar_center_color="#FFE50914" app:ssb_bar_end_color="#FFE50914" app:ssb_bar_start_color="#FFE50914" app:ssb_bg_color="#4DFFFFFF" app:ssb_secondaries_color="#FFFACC15" app:ssb_thumb_color="@color/white" app:ssb_thumb_size="12.0dp" />
        <TextView android:textSize="12.0sp" android:textColor="@color/white" android:layout_gravity="center_vertical" android:gravity="end|center_vertical" android:id="@id/tv_middle_time" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="-00:00" android:includeFontPadding="false" android:shadowColor="@color/cl31_50_p" android:shadowDy="1.0" android:shadowRadius="2.0" android:layout_marginEnd="10.0dp" style="@style/style_regular_text" />
    </LinearLayout>
    <include android:id="@id/operatorLayout" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginBottom="8.0dp" android:layout_marginStart="12.0dp" app:layout_constraintBottom_toTopOf="@id/ll_middle_bottom_controller" app:layout_constraintStart_toStartOf="@id/middle_guideline" app:layout_goneMarginBottom="20.0dp" layout="@layout/long_vod_layout_operator" />
</androidx.constraintlayout.widget.ConstraintLayout>
"""

LAYOUT_PLAY_CENTER_CONTROL_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:id="@id/centerControlLayout" android:clipChildren="false" android:clipToPadding="false" android:layout_width="match_parent" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/ivCenterPause" android:layout_width="70.0dp" android:layout_height="70.0dp" android:src="@drawable/ic_player_pause" android:scaleType="centerInside" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:tag="tv_skip_backward_badge" android:textSize="14.0sp" android:textColor="@color/white" android:gravity="center" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginEnd="8.0dp" android:shadowColor="@color/black_50" android:shadowDy="1.0" android:shadowRadius="2.0" app:layout_constraintBottom_toBottomOf="@id/ivBackward" app:layout_constraintEnd_toStartOf="@id/ivBackward" app:layout_constraintTop_toTopOf="@id/ivBackward" style="@style/style_regular_text" />
    <com.mymovie.widget.MyImgVFF android:id="@id/ivForward" android:padding="4.0dp" android:layout_width="52.0dp" android:layout_height="52.0dp" android:src="@drawable/ic_player_forward_10" android:scaleType="centerInside" android:layout_marginStart="68.0dp" app:layout_goneMarginStart="103.0dp" app:layout_constraintBottom_toBottomOf="@id/ivCenterPause" app:layout_constraintStart_toEndOf="@id/ivCenterPause" app:layout_constraintTop_toTopOf="@id/ivCenterPause" />
    <androidx.appcompat.widget.AppCompatTextView android:tag="tv_skip_forward_badge" android:textSize="14.0sp" android:textColor="@color/white" android:gravity="center" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginStart="8.0dp" android:shadowColor="@color/black_50" android:shadowDy="1.0" android:shadowRadius="2.0" app:layout_constraintBottom_toBottomOf="@id/ivForward" app:layout_constraintStart_toEndOf="@id/ivForward" app:layout_constraintTop_toTopOf="@id/ivForward" style="@style/style_regular_text" />
    <ProgressBar android:id="@id/progressBar" android:visibility="gone" android:clickable="false" android:focusable="false" android:layout_width="48.0dp" android:layout_height="48.0dp" android:indeterminate="true" android:indeterminateTint="@null" android:indeterminateDrawable="@drawable/player_loading_spinner" app:layout_constraintBottom_toBottomOf="@id/ivCenterPause" app:layout_constraintEnd_toEndOf="@id/ivCenterPause" app:layout_constraintStart_toStartOf="@id/ivCenterPause" app:layout_constraintTop_toTopOf="@id/ivCenterPause" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/ivBackward" android:padding="4.0dp" android:layout_width="52.0dp" android:layout_height="52.0dp" android:src="@drawable/ic_player_rewind_10" android:scaleType="centerInside" android:layout_marginEnd="68.0dp" app:layout_goneMarginEnd="103.0dp" app:layout_constraintBottom_toBottomOf="@id/ivCenterPause" app:layout_constraintEnd_toStartOf="@id/ivCenterPause" app:layout_constraintTop_toTopOf="@id/ivCenterPause" />
</androidx.constraintlayout.widget.ConstraintLayout>
"""

LONG_VOD_PLAYER_LAND_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:layout_width="match_parent" android:layout_height="match_parent" app:layout_constraintBottom_toBottomOf="@id/guideline" app:layout_constraintEnd_toEndOf="@id/guideline" app:layout_constraintStart_toStartOf="@id/guideline" app:layout_constraintTop_toTopOf="@id/guideline"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <View android:id="@id/v_land_space_start" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <View android:id="@id/v_land_space_end" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <ViewStub android:id="@id/vs_forward" android:visibility="gone" android:layout="@layout/long_vod_land_double_click" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <com.google.android.material.imageview.ShapeableImageView android:id="@id/iv_brand_ad_logo" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <FrameLayout android:id="@id/fl_native_ad" android:background="@color/white" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintTop_toTopOf="parent">
        <FrameLayout android:layout_gravity="center" android:id="@id/v_native_ad" android:layout_width="match_parent" android:layout_height="match_parent" />
        <TextView android:textSize="10.0sp" android:textColor="@color/white" android:gravity="center" android:id="@id/v_native_ad_countdown" android:background="@drawable/ad_shape_dp_2_black_trans_50" android:paddingTop="2.0dp" android:paddingBottom="2.0dp" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginTop="10.0dp" android:minWidth="26.0dp" android:layout_marginStart="12.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    </FrameLayout>
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/ad_close_view" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" app:layout_constraintStart_toStartOf="@id/fl_native_ad" app:layout_constraintTop_toTopOf="@id/fl_native_ad" app:srcCompat="@mipmap/ad_close" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_play" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <FrameLayout android:id="@id/game_container" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_game_close" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintEnd_toEndOf="@id/game_container" app:layout_constraintTop_toTopOf="@id/game_container" />
    <View android:id="@id/land_gradient_top" android:background="@drawable/long_vod_shape_player_top_bg" android:layout_width="match_parent" android:layout_height="96.0dp" app:layout_constraintTop_toTopOf="parent" />
    <View android:id="@id/land_gradient_bottom" android:background="@drawable/long_vod_shape_player_bottom_bg" android:layout_width="match_parent" android:layout_height="120.0dp" app:layout_constraintBottom_toBottomOf="parent" />
    <androidx.constraintlayout.widget.ConstraintLayout android:id="@id/cl_bottom_control" android:layout_width="0.0dp" android:layout_height="wrap_content" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toStartOf="@id/v_land_space_end" app:layout_constraintStart_toEndOf="@id/v_land_space_start">
        <TextView android:id="@id/tv_land_cur_time" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" />
        <com.tn.lib.view.SecondariesSeekBar android:id="@id/seek_bar_land" android:background="@color/transparent" android:layout_width="0.0dp" android:layout_height="24.0dp" android:maxHeight="3.0dp" android:minHeight="3.0dp" android:layout_marginStart="18.0dp" android:layout_marginEnd="12.0dp" app:layout_constraintBottom_toBottomOf="@id/tv_land_total_time" app:layout_constraintEnd_toStartOf="@id/tv_land_total_time" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="@id/tv_land_total_time" app:ssb_bar_center_color="#FFE50914" app:ssb_bar_end_color="#FFE50914" app:ssb_bar_start_color="#FFE50914" app:ssb_bg_color="#4DFFFFFF" app:ssb_secondaries_color="#FFFACC15" app:ssb_thumb_color="@color/white" app:ssb_thumb_size="14.0dp" />
        <TextView android:textSize="13.5sp" android:textColor="@color/white" android:gravity="end|center_vertical" android:id="@id/tv_land_total_time" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="-00:00" android:includeFontPadding="false" android:layout_marginBottom="8.0dp" android:shadowColor="@color/black_50" android:shadowDy="1.0" android:shadowRadius="2.0" android:layout_marginEnd="18.0dp" app:layout_constraintBottom_toTopOf="@id/ll_play_scale" app:layout_constraintEnd_toEndOf="parent" style="@style/style_regular_text" />
        <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_land_pause" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" />
        <LinearLayout android:orientation="horizontal" android:gravity="center_vertical" android:layout_width="wrap_content" android:layout_height="36.0dp" android:layout_marginBottom="12.0dp" android:layout_marginStart="18.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent">
            <androidx.appcompat.widget.AppCompatTextView android:tag="btn_prev_episode" android:textSize="13.5sp" android:textColor="@color/white" android:gravity="center_vertical" android:visibility="visible" android:layout_width="wrap_content" android:layout_height="36.0dp" android:text="Prev Ep" android:includeFontPadding="false" android:drawablePadding="6.0dp" android:paddingEnd="14.0dp" app:drawableStartCompat="@drawable/ic_player_prev_ep" style="@style/style_regular_text" />
            <androidx.appcompat.widget.AppCompatTextView android:textSize="13.5sp" android:textColor="@color/white" android:ellipsize="end" android:gravity="center_vertical" android:id="@id/tvPlayNext" android:visibility="visible" android:layout_width="wrap_content" android:layout_height="36.0dp" android:text="Next Ep" android:maxLines="1" android:includeFontPadding="false" android:drawablePadding="6.0dp" android:paddingEnd="8.0dp" app:drawableEndCompat="@drawable/ic_player_next_ep" style="@style/style_regular_text" />
        </LinearLayout>
        <TextView android:id="@id/tv_land_bitrate" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" />
        <com.transsion.player.longvideo.member.LongVodResolutionMemberTipView android:id="@id/memberTip" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" />
        <LinearLayout android:orientation="horizontal" android:id="@id/ll_play_scale" android:gravity="center_vertical" android:layout_width="wrap_content" android:layout_height="36.0dp" android:layout_marginBottom="12.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="@id/tv_land_total_time">
            <com.transsion.postdetail.ui.view.ImmScaleView android:id="@id/iv_play_scale" android:padding="0.0dp" android:layout_width="24.0dp" android:layout_height="24.0dp" android:src="@drawable/ic_player_fit_v2" android:tint="@color/white" />
            <TextView android:textSize="13.5sp" android:textColor="@color/white" android:ellipsize="end" android:layout_gravity="center_vertical" android:id="@id/tv_play_scale" android:layout_width="wrap_content" android:layout_height="wrap_content" android:maxWidth="76.0dp" android:text="@string/fit" android:maxLines="1" android:layout_marginStart="6.0dp" style="@style/style_regular_text" />
        </LinearLayout>
        <com.transsion.postdetail.ui.view.ImmSpeedView android:textSize="13.5sp" android:textColor="@color/white" android:gravity="center_vertical" android:id="@id/tv_play_speed" android:layout_width="wrap_content" android:layout_height="36.0dp" android:drawablePadding="6.0dp" android:drawableStart="@drawable/ic_player_speed_v2" android:layout_marginEnd="20.0dp" app:layout_constraintBottom_toBottomOf="@id/ll_play_scale" app:layout_constraintEnd_toStartOf="@id/ll_play_scale" app:layout_constraintTop_toTopOf="@id/ll_play_scale" style="@style/style_regular_text" />
        <androidx.appcompat.widget.AppCompatTextView android:textSize="13.5sp" android:textColor="@color/white" android:ellipsize="end" android:gravity="center_vertical" android:id="@id/tv_language" android:layout_width="wrap_content" android:layout_height="36.0dp" android:maxWidth="128.0dp" android:text="@string/language" android:maxLines="1" android:includeFontPadding="false" android:drawablePadding="6.0dp" android:drawableStart="@drawable/ic_player_language_v2" android:layout_marginEnd="20.0dp" app:layout_constraintBottom_toBottomOf="@id/ll_play_scale" app:layout_constraintEnd_toStartOf="@id/tv_play_speed" app:layout_constraintTop_toTopOf="@id/ll_play_scale" style="@style/style_regular_text" />
        <androidx.constraintlayout.widget.Group android:id="@id/group_control_pk" android:layout_width="wrap_content" android:layout_height="wrap_content" app:constraint_referenced_ids="tv_language" />
    </androidx.constraintlayout.widget.ConstraintLayout>
    <com.mymovie.widget.MyTxtVLock android:id="@id/iv_lock" android:gravity="center" android:paddingStart="10.0dp" android:paddingEnd="10.0dp" android:layout_width="44.0dp" android:layout_height="44.0dp" android:layout_marginTop="10.0dp" android:layout_marginEnd="116.0dp" android:text="" android:textSize="0.0sp" android:drawablePadding="0.0dp" android:drawableStart="@drawable/player_selector_lock" app:layout_constraintEnd_toStartOf="@id/v_land_space_end" app:layout_constraintTop_toTopOf="parent" />
    <include android:id="@id/centerControlLayout" android:layout_width="0.0dp" android:layout_height="wrap_content" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" layout="@layout/layout_play_center_control" />
    <FrameLayout android:id="@id/fl_playing_10_ad_group" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toStartOf="@id/v_land_space_end" />
    <ViewStub android:id="@id/vs_forward_guide" android:layout="@layout/layout_local_video_land_double_click_guide" android:layout_width="match_parent" android:layout_height="match_parent" />
    <include android:id="@id/operatorLayout" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginBottom="16.0dp" app:layout_constraintBottom_toTopOf="@id/cl_bottom_control" app:layout_constraintStart_toEndOf="@id/v_land_space_start" app:layout_goneMarginBottom="28.0dp" layout="@layout/long_vod_layout_operator" />
</androidx.constraintlayout.widget.ConstraintLayout>
"""

SUBJECT_HEADER_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <com.google.android.material.imageview.ShapeableImageView android:id="@id/ivMovieCover" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_preview" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:textSize="17.5sp" android:textColor="#FFF2F2F7" android:ellipsize="end" android:gravity="start" android:id="@id/tvMovieTitle" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_marginTop="10.0dp" android:maxLines="2" android:textAlignment="viewStart" android:layout_marginStart="14.0dp" android:layout_marginEnd="34.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" style="@style/style_medium_text" />
    <androidx.appcompat.widget.AppCompatImageView android:tag="iv_title_chevron" android:layout_width="18.0dp" android:layout_height="18.0dp" android:layout_marginEnd="12.0dp" android:src="@drawable/ic_header_chevron_right" android:scaleType="centerInside" app:layout_constraintBottom_toBottomOf="@id/tvMovieTitle" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintTop_toTopOf="@id/tvMovieTitle" />
    <androidx.appcompat.widget.AppCompatTextView android:id="@id/tvMovieInfo" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <LinearLayout android:gravity="start" android:orientation="vertical" android:id="@id/ll_score" android:visibility="visible" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_marginTop="4.0dp" android:layout_marginEnd="14.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="@id/tvMovieTitle" app:layout_constraintTop_toBottomOf="@id/tvMovieTitle">
        <LinearLayout android:gravity="center_vertical" android:orientation="horizontal" android:layout_width="match_parent" android:layout_height="wrap_content">
            <androidx.appcompat.widget.AppCompatImageView android:id="@id/ivMovieContent" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <View android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_score" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <androidx.appcompat.widget.AppCompatTextView android:textSize="13.0sp" android:textColor="#99FFFFFF" android:ellipsize="end" android:id="@id/tv_score" android:visibility="visible" android:layout_width="wrap_content" android:layout_height="wrap_content" android:maxLines="1" android:includeFontPadding="false" style="@style/style_regular_text" />
            <com.transsion.moviedetail.view.CustomTextViewGroup android:id="@id/tv_restrict" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <com.transsion.moviedetail.view.CustomTextViewGroup android:id="@id/tv_time" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <com.transsion.moviedetail.view.CustomTextViewGroup android:id="@id/tv_country" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <com.transsion.moviedetail.view.CustomTextViewGroup android:id="@id/tv_type" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <com.transsion.moviedetail.view.CustomTextViewGroup android:id="@id/tv_seasons" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
            <View android:id="@id/v_seasons_line_2" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
        </LinearLayout>
        <androidx.appcompat.widget.AppCompatTextView android:tag="tv_subject_description" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
    </LinearLayout>
    <androidx.appcompat.widget.AppCompatTextView android:id="@id/tv_seasons_2" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <View android:id="@id/v_detail_hot_zone" android:background="?android:attr/selectableItemBackground" android:clickable="true" android:focusable="true" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/ll_score" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="@id/tvMovieTitle" />
    <FrameLayout android:id="@id/extension_container" android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="4.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/ll_score" />
</androidx.constraintlayout.widget.ConstraintLayout>
"""

HEADER_EXTENSION_XML = """<?xml version="1.0" encoding="utf-8"?>
<HorizontalScrollView android:background="@color/bg_01" android:scrollbars="none" android:layout_width="match_parent" android:layout_height="wrap_content" android:fillViewport="true"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <LinearLayout android:background="@color/bg_01" android:orientation="horizontal" android:gravity="center_vertical" android:paddingTop="2.0dp" android:paddingBottom="4.0dp" android:layout_width="match_parent" android:layout_height="wrap_content">
        <androidx.constraintlayout.widget.ConstraintLayout android:id="@id/tv_music_avatar" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp">
            <com.google.android.material.imageview.ShapeableImageView android:id="@id/ivAvatar" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
            <androidx.appcompat.widget.AppCompatTextView android:id="@id/tvDes" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
        </androidx.constraintlayout.widget.ConstraintLayout>
        <androidx.appcompat.widget.AppCompatTextView android:id="@id/tv_add" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
        <androidx.appcompat.widget.AppCompatTextView android:textSize="11.5sp" android:textColor="#B3FFFFFF" android:gravity="center" android:id="@id/tv_remind" android:background="@null" android:paddingTop="2.0dp" android:paddingBottom="2.0dp" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_weight="1.0" android:text="Watchlist" android:maxLines="1" android:drawablePadding="4.0dp" app:drawableTopCompat="@drawable/selector_action_watchlist" style="@style/style_regular_text" />
        <androidx.appcompat.widget.AppCompatTextView android:textSize="11.5sp" android:textColor="#B3FFFFFF" android:gravity="center" android:id="@id/tv_download" android:background="@null" android:paddingTop="2.0dp" android:paddingBottom="2.0dp" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_weight="1.0" android:text="Download" android:maxLines="1" android:drawablePadding="4.0dp" app:drawableTopCompat="@drawable/ic_action_download" style="@style/style_regular_text" />
        <androidx.appcompat.widget.AppCompatTextView android:textSize="11.5sp" android:textColor="#B3FFFFFF" android:gravity="center" android:id="@id/tv_share" android:background="@null" android:paddingTop="2.0dp" android:paddingBottom="2.0dp" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_weight="1.0" android:text="All" android:maxLines="1" android:drawablePadding="4.0dp" app:drawableTopCompat="@drawable/ic_action_episodes" style="@style/style_regular_text" />
        <androidx.appcompat.widget.AppCompatTextView android:textSize="11.5sp" android:textColor="#B3FFFFFF" android:gravity="center" android:id="@id/tv_download_page" android:background="@null" android:paddingTop="2.0dp" android:paddingBottom="2.0dp" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_weight="1.0" android:text="Language" android:maxLines="1" android:drawablePadding="4.0dp" app:drawableTopCompat="@drawable/ic_action_language" style="@style/style_regular_text" />
    </LinearLayout>
</HorizontalScrollView>
"""

FRAGMENT_EPISODE_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:paddingBottom="10.0dp" android:layout_width="match_parent" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvTitle" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvInfo" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvName" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:visibility="gone" android:id="@id/innerIcon" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <com.noober.background.view.BLTextView android:id="@id/tv_more" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.recyclerview.widget.RecyclerView android:id="@id/resourceRv" android:layout_width="0.0dp" android:layout_height="44.0dp" android:layout_marginTop="8.0dp" android:layout_marginStart="12.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <LinearLayout android:orientation="horizontal" android:id="@id/llLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/resourceRv">
        <com.noober.background.view.BLTextView android:id="@id/tvLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
        <com.noober.background.view.BLTextView android:id="@id/iv_seasons" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
    </LinearLayout>
</androidx.constraintlayout.widget.ConstraintLayout>
"""

FRAGMENT_RESOURCE_DETECTOR_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:paddingBottom="10.0dp" android:layout_width="match_parent" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvTitle" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvInfo" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvName" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:visibility="gone" android:id="@id/innerIcon" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <com.noober.background.view.BLTextView android:id="@id/tv_more" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.recyclerview.widget.RecyclerView android:id="@id/resourceRv" android:layout_width="0.0dp" android:layout_height="44.0dp" android:layout_marginTop="8.0dp" android:layout_marginStart="12.0dp" android:layout_marginEnd="12.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <LinearLayout android:orientation="horizontal" android:id="@id/llLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/resourceRv">
        <com.noober.background.view.BLTextView android:id="@id/tvLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
        <com.noober.background.view.BLTextView android:id="@id/iv_seasons" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
    </LinearLayout>
    <com.transsion.moviedetail.view.WatchModeTipsView android:id="@id/modeTipsLayout" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/llLanguage" />
    <FrameLayout android:id="@id/lf_loading" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/resourceRv" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="@id/resourceRv">
        <ProgressBar android:layout_gravity="center" android:id="@id/load_view" android:layout_width="24.0dp" android:layout_height="24.0dp" android:indeterminateTint="@color/brand" />
    </FrameLayout>
</androidx.constraintlayout.widget.ConstraintLayout>
"""

ITEM_VIDEO_DETAIL_EPISODE_XML = """<?xml version="1.0" encoding="utf-8"?>
<FrameLayout android:id="@id/flContainer" android:background="@drawable/bg_episode_pill_selector" android:clipToOutline="true" android:layout_width="50.0dp" android:layout_height="44.0dp"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <androidx.appcompat.widget.AppCompatTextView android:textSize="14.0sp" android:textColor="#B3FFFFFF" android:ellipsize="middle" android:gravity="center" android:layout_gravity="center" android:id="@id/tvName" android:paddingLeft="6.0dp" android:paddingRight="6.0dp" android:singleLine="true" android:paddingHorizontal="6.0dp" style="@style/style_medium_small_text" />
    <com.transsion.baseui.widget.GradientTextView android:textSize="14.0sp" android:textStyle="bold" android:ellipsize="end" android:gravity="center" android:layout_gravity="center" android:id="@id/tvNameSelected" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginLeft="6.0dp" android:layout_marginRight="6.0dp" android:maxLines="1" android:includeFontPadding="false" android:layout_marginHorizontal="6.0dp" app:gradientTvCenterColor="@color/brand" app:gradientTvEndColor="@color/brand" app:gradientTvStartColor="@color/brand" style="@style/style_import_text" />
    <LinearLayout android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp">
        <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_download_status" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
        <androidx.appcompat.widget.AppCompatImageView android:id="@id/ivPremium" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
    </LinearLayout>
</FrameLayout>
"""

ADAPTER_RESOURCE_COLLECTION_XML = """<?xml version="1.0" encoding="utf-8"?>
<com.noober.background.view.BLConstraintLayout android:id="@id/itemRoot" android:layout_width="50.0dp" android:layout_height="44.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="#FF1C1C24"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <com.transsnet.downloader.widget.DownloadView android:id="@id/innerIvDownload" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:textSize="14.0sp" android:textColor="#B3FFFFFF" android:gravity="center" android:ellipsize="middle" android:id="@id/tvTitle" android:visibility="visible" android:layout_width="0.0dp" android:layout_height="0.0dp" android:maxLines="1" android:paddingHorizontal="6.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" style="@style/style_medium_small_text" />
    <androidx.appcompat.widget.AppCompatTextView android:id="@id/tvSize" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.constraintlayout.widget.Group android:id="@id/group" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" app:constraint_referenced_ids="innerIvDownload,tvSize" />
    <androidx.appcompat.widget.AppCompatTextView android:id="@id/tvAll" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/vipIcon" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
</com.noober.background.view.BLConstraintLayout>
"""

MOVIE_DETAIL_FOR_YOU_ITEM_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.cardview.widget.CardView android:id="@id/item" android:layout_width="match_parent" android:layout_height="wrap_content" android:foreground="@drawable/bg_home_feed_card_border" android:layout_marginStart="2.0dp" android:layout_marginEnd="2.0dp" app:cardBackgroundColor="#FF16161D" app:cardCornerRadius="10.0dp" app:cardElevation="0.0dp"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <androidx.constraintlayout.widget.ConstraintLayout android:paddingBottom="10.0dp" android:layout_width="match_parent" android:layout_height="wrap_content">
        <com.google.android.material.imageview.ShapeableImageView android:id="@id/iv_stills" android:layout_width="0.0dp" android:layout_height="0.0dp" android:scaleType="centerCrop" app:layout_constraintDimensionRatio="h,16:9" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
        <androidx.appcompat.widget.AppCompatImageView android:id="@id/ic_player" android:visibility="visible" android:layout_width="46.0dp" android:layout_height="46.0dp" android:src="@mipmap/movie_detail_player" app:layout_constraintBottom_toBottomOf="@id/iv_stills" app:layout_constraintEnd_toEndOf="@id/iv_stills" app:layout_constraintStart_toStartOf="@id/iv_stills" app:layout_constraintTop_toTopOf="@id/iv_stills" />
        <com.google.android.material.imageview.ShapeableImageView android:id="@id/iv_cover" android:layout_width="44.0dp" android:layout_height="60.0dp" android:layout_marginTop="10.0dp" android:layout_marginStart="10.0dp" android:scaleType="centerCrop" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/iv_stills" app:shapeAppearanceOverlay="@style/roundStyle_8" />
        <com.noober.background.view.BLTextView android:id="@id/tv_for_you_corner" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintEnd_toEndOf="@id/iv_cover" app:layout_constraintTop_toTopOf="@id/iv_cover" />
        <androidx.appcompat.widget.LinearLayoutCompat android:orientation="vertical" android:id="@id/ll_subject" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_marginStart="10.0dp" android:layout_marginEnd="8.0dp" app:layout_constraintBottom_toBottomOf="@id/iv_cover" app:layout_constraintEnd_toStartOf="@id/tv_watch" app:layout_constraintStart_toEndOf="@id/iv_cover" app:layout_constraintTop_toTopOf="@id/iv_cover">
            <androidx.appcompat.widget.AppCompatTextView android:textSize="15.5sp" android:textColor="#FFF2F2F7" android:ellipsize="end" android:id="@id/tv_title" android:layout_width="match_parent" android:layout_height="wrap_content" android:maxLines="2" android:includeFontPadding="false" android:textAlignment="viewStart" style="@style/style_medium_text" />
            <androidx.appcompat.widget.AppCompatTextView android:textSize="12.0sp" android:textColor="#99FFFFFF" android:ellipsize="end" android:gravity="center_vertical" android:id="@id/tv_subject_year" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="4.0dp" android:maxLines="1" android:drawablePadding="5.0dp" app:drawableStartCompat="@drawable/ic_tag_movie" app:drawableTint="@color/gray_40" style="@style/style_regula_bigger_text" />
        </androidx.appcompat.widget.LinearLayoutCompat>
        <androidx.appcompat.widget.AppCompatTextView android:textSize="13.0sp" android:textColor="@color/white" android:gravity="center" android:id="@id/tv_watch" android:background="@drawable/bg_home_watch_pill" android:paddingLeft="14.0dp" android:paddingRight="14.0dp" android:layout_width="wrap_content" android:layout_height="34.0dp" android:layout_marginEnd="10.0dp" android:text="Play" android:drawablePadding="6.0dp" android:paddingHorizontal="14.0dp" app:drawableStartCompat="@drawable/ic_home_watch_play" app:layout_constraintBottom_toBottomOf="@id/iv_cover" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintTop_toTopOf="@id/iv_cover" style="@style/style_medium_text" />
        <androidx.appcompat.widget.AppCompatTextView android:textSize="13.0sp" android:textColor="#B3FFFFFF" android:ellipsize="end" android:id="@id/tv_sub_title" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_marginStart="10.0dp" android:layout_marginTop="7.0dp" android:layout_marginEnd="10.0dp" android:maxLines="1" android:textAlignment="viewStart" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/iv_cover" style="@style/style_regular_text" />
    </androidx.constraintlayout.widget.ConstraintLayout>
</androidx.cardview.widget.CardView>
"""


# --- Restored / Rewritten Smali Method Blocks --------------------------------

MOVIE_DETAIL_VIEWMODEL_T_SMALI = """.method public final t(Ljava/lang/String;Ljava/lang/Integer;IZ)V
    .locals 10

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroidx/lifecycle/u0;->a(Landroidx/lifecycle/t0;)Lkotlinx/coroutines/n0;

    move-result-object v1

    invoke-static {}, Lkotlinx/coroutines/y0;->b()Lkotlinx/coroutines/i0;

    move-result-object v2

    new-instance v0, Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel$fetchRec$1;

    const/4 v9, 0x0

    move-object v3, v0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    move-object v8, p0

    invoke-direct/range {v3 .. v9}, Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel$fetchRec$1;-><init>(Ljava/lang/String;Ljava/lang/Integer;IZLcom/transsion/moviedetail/viewmodel/MovieDetailViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v4, v0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/i;->d(Lkotlinx/coroutines/n0;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/t1;

    :cond_1
    :goto_0
    return-void
.end method"""

FOR_YOU_LAZY_LOAD_SMALI = """.method private final lazyLoadData()V
    .locals 8

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->w0()Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel;->A()Landroidx/lifecycle/LiveData;

    move-result-object v0

    new-instance v1, Lcom/transsion/moviedetail/fragment/b;

    invoke-direct {v1, p0}, Lcom/transsion/moviedetail/fragment/b;-><init>(Lcom/transsion/moviedetail/fragment/ForYouFragment;)V

    new-instance v2, Lcom/transsion/moviedetail/fragment/ForYouFragment$e;

    invoke-direct {v2, v1}, Lcom/transsion/moviedetail/fragment/ForYouFragment$e;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v0, p0, v2}, Landroidx/lifecycle/LiveData;->j(Landroidx/lifecycle/u;Landroidx/lifecycle/c0;)V

    iget-boolean v0, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->n:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    sget-object v0, Lnh/m;->a:Lnh/m;

    invoke-virtual {v0}, Lnh/m;->e()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->h:Lcom/chad/library/adapter/base/BaseQuickAdapter;

    if-eqz v0, :cond_7

    invoke-virtual {p0, v1}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->getLocalNoNetworkView(Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->Y0(Landroid/view/View;)V

    goto :goto_2

    :cond_0
    invoke-direct {p0}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->w0()Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel;

    move-result-object v2

    iget-boolean v3, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->o:Z

    iget-object v4, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->l:Ljava/lang/String;

    iget-object v5, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->m:Ljava/lang/Integer;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/transsion/baseui/util/b;->a(Landroid/content/Context;)Z

    move-result v0

    const/4 v6, 0x1

    if-ne v0, v6, :cond_1

    move v7, v6

    goto :goto_0

    :cond_1
    move v7, v1

    :goto_0
    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel;->s(ZLjava/lang/String;Ljava/lang/Integer;IZ)V

    goto :goto_2

    :cond_2
    invoke-direct {p0}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->w0()Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel;

    move-result-object v0

    iget-object v3, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->l:Ljava/lang/String;

    iget-object v4, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->m:Ljava/lang/Integer;

    iget v5, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->e:I

    const/4 v2, 0x1

    add-int/2addr v5, v2

    iput v5, p0, Lcom/transsion/moviedetail/fragment/ForYouFragment;->e:I

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-static {v6}, Lcom/transsion/baseui/util/b;->a(Landroid/content/Context;)Z

    move-result v6

    if-ne v6, v2, :cond_3

    goto :goto_1

    :cond_3
    move v2, v1

    :goto_1
    invoke-virtual {v0, v3, v4, v5, v2}, Lcom/transsion/moviedetail/viewmodel/MovieDetailViewModel;->t(Ljava/lang/String;Ljava/lang/Integer;IZ)V

    :cond_7
    :goto_2
    return-void
.end method"""

FOR_YOU_Z0_SMALI = """.method private final z0()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method"""

MOVIE_DETAIL_F1_SMALI = """.method private final f1()V
    .locals 12

    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object v0

    check-cast v0, Lcn/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v3, v0, Lcn/h;->o:Lnet/lucode/hackware/magicindicator/MagicIndicator;

    if-eqz v3, :cond_0

    const/16 v2, 0x8

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    move-object v3, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-object v4, v0, Lcn/h;->p:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v4, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v2}, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V

    goto :goto_1

    :cond_1
    move-object v4, v1

    :goto_1
    new-instance v11, Ltn/e;

    iget-object v2, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;

    new-instance v8, Lcom/transsion/moviedetail/fragment/p;

    invoke-direct {v8, p0}, Lcom/transsion/moviedetail/fragment/p;-><init>(Lcom/transsion/moviedetail/fragment/MovieDetailFragment;)V

    const/16 v9, 0x60

    const/4 v10, 0x0

    const-string v5, "subjectdetail"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, v11

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Ltn/e;-><init>(Landroidx/fragment/app/Fragment;Lcom/transsion/moviedetailapi/bean/Subject;Lnet/lucode/hackware/magicindicator/MagicIndicator;Landroidx/viewpager2/widget/ViewPager2;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v11, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->b:Ltn/e;

    return-void
.end method"""

STREAM_DETAIL_U1_SMALI = """.method private final u1()V
    .locals 12

    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object v0

    check-cast v0, Ljx/i;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v3, v0, Ljx/i;->o:Lnet/lucode/hackware/magicindicator/MagicIndicator;

    if-eqz v3, :cond_0

    const/16 v2, 0x8

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    move-object v3, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-object v4, v0, Ljx/i;->q:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v4, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v2}, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V

    goto :goto_1

    :cond_1
    move-object v4, v1

    :goto_1
    new-instance v11, Ltn/e;

    iget-object v2, p0, Lcom/transsion/videodetail/StreamDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;

    new-instance v8, Lcom/transsion/videodetail/q;

    invoke-direct {v8, p0}, Lcom/transsion/videodetail/q;-><init>(Lcom/transsion/videodetail/StreamDetailFragment;)V

    const/16 v9, 0x60

    const/4 v10, 0x0

    const-string v5, "stream_detail"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, v11

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Ltn/e;-><init>(Landroidx/fragment/app/Fragment;Lcom/transsion/moviedetailapi/bean/Subject;Lnet/lucode/hackware/magicindicator/MagicIndicator;Landroidx/viewpager2/widget/ViewPager2;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v11, p0, Lcom/transsion/videodetail/StreamDetailFragment;->b:Ltn/e;

    return-void
.end method"""


# --- Component Patchers ------------------------------------------------------


IC_PLAYER_PLAY_XML = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="44.0dp"
    android:height="44.0dp"
    android:viewportWidth="24.0"
    android:viewportHeight="24.0">
    <path
        android:fillColor="#FFFFFFFF"
        android:pathData="M7.5,4.8 C7.5,4.1 8.28,3.68 8.88,4.06 L20.1,11.26 C20.66,11.62 20.66,12.38 20.1,12.74 L8.88,19.94 C8.28,20.32 7.5,19.9 7.5,19.2 Z" />
</vector>
"""

IC_PLAYER_PAUSE_XML = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="44.0dp"
    android:height="44.0dp"
    android:viewportWidth="24.0"
    android:viewportHeight="24.0">
    <path
        android:fillColor="#FFFFFFFF"
        android:pathData="M6.5,4.5 C5.67,4.5 5.0,5.17 5.0,6.0 L5.0,18.0 C5.0,18.83 5.67,19.5 6.5,19.5 L8.5,19.5 C9.33,19.5 10.0,18.83 10.0,18.0 L10.0,6.0 C10.0,5.17 9.33,4.5 8.5,4.5 Z M15.5,4.5 C14.67,4.5 14.0,5.17 14.0,6.0 L14.0,18.0 C14.0,18.83 14.67,19.5 15.5,19.5 L17.5,19.5 C18.33,19.5 19.0,18.83 19.0,18.0 L19.0,6.0 C19.0,5.17 18.33,4.5 17.5,4.5 Z" />
</vector>
"""

PLAYER_SELECTOR_LOCK_XML = """<?xml version="1.0" encoding="utf-8"?>
<selector xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:state_selected="true" android:drawable="@drawable/ic_player_lock_closed" />
    <item android:drawable="@drawable/ic_player_lock_open" />
</selector>
"""

IC_PLAYER_LANGUAGE_XML = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="20.0dp"
    android:height="20.0dp"
    android:viewportWidth="24.0"
    android:viewportHeight="24.0">
    <path
        android:fillColor="@android:color/transparent"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.1"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:pathData="M4,5.5H20C20.83,5.5 21.5,6.17 21.5,7V17C21.5,17.83 20.83,18.5 20,18.5H13.5L9.5,21.5V18.5H4C3.17,18.5 2.5,17.83 2.5,17V7C2.5,6.17 3.17,5.5 4,5.5Z" />
    <path
        android:fillColor="@android:color/transparent"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.1"
        android:strokeLineCap="round"
        android:pathData="M7,10.5H17 M7,14H13.5" />
</vector>
"""

IC_PLAYER_SPEED_XML = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="20.0dp"
    android:height="20.0dp"
    android:viewportWidth="24.0"
    android:viewportHeight="24.0">
    <path
        android:fillColor="@android:color/transparent"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.1"
        android:strokeLineCap="round"
        android:pathData="M12,3.5A8.5,8.5 0 1,1 5.1,7.0 M3.5,12A8.5,8.5 0 0,1 4.1,8.8" />
    <path
        android:fillColor="#FFFFFFFF"
        android:pathData="M10.2,8.7 L16.2,12.0 L10.2,15.3 Z" />
</vector>
"""


def _patch_player_overlay(root: Path, verbose: bool) -> int:
    count = 0
    for rel, xml_text in (
        ("res/layout/long_vod_layout_top_tool.xml", LONG_VOD_TOP_TOOL_XML),
        ("res/layout/long_vod_view_player_middle.xml", LONG_VOD_PLAYER_MIDDLE_XML),
        ("res/layout/long_vod_view_player_land.xml", LONG_VOD_PLAYER_LAND_XML),
        ("res/layout/layout_play_center_control.xml", LAYOUT_PLAY_CENTER_CONTROL_XML),
        ("res/drawable/ic_player_play.xml", IC_PLAYER_PLAY_XML),
        ("res/drawable/ic_player_pause.xml", IC_PLAYER_PAUSE_XML),
        ("res/drawable/player_selector_lock.xml", PLAYER_SELECTOR_LOCK_XML),
        ("res/drawable/ic_player_language.xml", IC_PLAYER_LANGUAGE_XML),
        ("res/drawable/ic_player_speed.xml", IC_PLAYER_SPEED_XML),
    ):
        if _patch_file(root, rel, lambda _s, content=xml_text: content, verbose=verbose, tag="Player layout/icon"):
            count += 1

    # Style tv_center_progress as a floating timeline scrub preview pill above seekbar & keep clPlayer unclipped
    def _transform_player_root_xml(s: str) -> str:
        s = _sub_regex(
            s,
            r'(<androidx\.constraintlayout\.widget\.ConstraintLayout android:id="@id/clPlayer")',
            r'\1 android:clipChildren="false" android:clipToPadding="false"',
            label="clPlayer clipChildren false",
        )
        return _sub_regex(
            s,
            r'<androidx\.appcompat\.widget\.AppCompatTextView[^>]*android:id="@id/tv_center_progress"[^>]*/>',
            '<androidx.appcompat.widget.AppCompatTextView android:textSize="14.0sp" android:textStyle="bold" android:textColor="@color/white" android:id="@id/tv_center_progress" android:background="@drawable/bg_timeline_preview_pill" android:paddingLeft="14.0dp" android:paddingTop="7.0dp" android:paddingRight="14.0dp" android:paddingBottom="7.0dp" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginBottom="32.0dp" android:includeFontPadding="false" android:elevation="6.0dp" app:layout_constraintBottom_toBottomOf="@id/guideline" app:layout_constraintEnd_toEndOf="@id/guideline" app:layout_constraintStart_toStartOf="@id/guideline" />',
            label="tv_center_progress pill styling",
        )

    if _patch_file(root, "res/layout/long_vod_view_player.xml", _transform_player_root_xml, verbose=verbose, tag="Timeline preview pill"):
        count += 1

    # Ensure top toolbar ViewBinding (ho/i) does not hide tvFeedback or tvSubtitleSetting
    def _transform_ho_i(s: str) -> str:
        if "invoke-virtual {v7, v0}, Landroid/view/View;->setVisibility(I)V\n\n    const/4 v0, 0x0" in s:
            return s
        return _sub_regex(
            s,
            r"const/16 v0, 0x8\s+invoke-virtual \{v6, v0\}, Landroid/view/View;->setVisibility\(I\)V\s+invoke-virtual \{v7, v0\}, Landroid/view/View;->setVisibility\(I\)V\s+invoke-virtual \{v8, v0\}, Landroid/view/View;->setVisibility\(I\)V",
            "const/16 v0, 0x8\n\n    invoke-virtual {v7, v0}, Landroid/view/View;->setVisibility(I)V\n\n    const/4 v0, 0x0\n\n    invoke-virtual {v6, v0}, Landroid/view/View;->setVisibility(I)V\n\n    invoke-virtual {v8, v0}, Landroid/view/View;->setVisibility(I)V",
            label="ho/i keep fullscreen and settings visible",
        )

    if _patch_file(root, "smali_classes7/ho/i.smali", _transform_ho_i, verbose=verbose, tag="Toolbar ViewBinding visibility"):
        count += 1

    # Keep equal << >> distance during loading by using INVISIBLE (0x4) instead of GONE (0x8)
    def _transform_anim_helper(s: str) -> str:
        s = _sub_regex(
            s,
            r"(:cond_5\s+if-eqz p1, :cond_6[\s\S]*?)invoke-virtual \{p1, v1\}, Landroid/view/View;->setVisibility\(I\)V([\s\S]*?:cond_6\s+if-eqz p2, :cond_7)",
            r"\g<1>const/4 v1, 0x4\n\n    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V\n\n    const/16 v1, 0x8\g<2>",
            label="onLoadingChanged cond_5 INVISIBLE",
        )
        s = _sub_regex(
            s,
            r"(if-eqz p3, :cond_2[\s\S]*?)invoke-virtual \{p1, v1\}, Landroid/view/View;->setVisibility\(I\)V([\s\S]*?:cond_2\s+if-eqz p2, :cond_7)",
            r"\g<1>const/4 v1, 0x4\n\n    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V\n\n    const/16 v1, 0x8\g<2>",
            label="onLoadingChanged cond_2 INVISIBLE",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/PlayerAnimationHelper.smali",
        _transform_anim_helper,
        verbose=verbose,
        tag="Loading spacing equal lock",
    ):
        count += 1

    # Keep portrait back button visible & ALWAYS hide duplicate fragment back arrow in landscape
    for frag_rel, owner_type, frag_type, bind_cls in (
        (
            "smali_classes6/com/transsion/moviedetail/fragment/MovieDetailFragment$g.smali",
            "Lcom/transsion/moviedetail/fragment/MovieDetailFragment$g;",
            "Lcom/transsion/moviedetail/fragment/MovieDetailFragment;",
            "Lcn/h;",
        ),
        (
            "smali_classes7/com/transsion/videodetail/StreamDetailFragment$h.smali",
            "Lcom/transsion/videodetail/StreamDetailFragment$h;",
            "Lcom/transsion/videodetail/StreamDetailFragment;",
            "Ljx/i;",
        ),
    ):
        def _transform_frag_cb(s: str, rel=frag_rel, ot=owner_type, ft=frag_type, bc=bind_cls) -> str:
            s = _sub_regex(
                s,
                r"(\.method public g\(Z\)V[\s\S]*?)if-eqz p1, :cond_0[\s\S]*?:goto_0\s+invoke-virtual \{v0, p1\}, Landroid/view/View;->setVisibility\(I\)V",
                r"\g<1>invoke-static {v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBack(Landroid/view/View;Z)V",
                label=f"{rel} g(Z)",
            )
            s = _sub_regex(
                s,
                r"(\.method public d\(Lcom/transsion/player/longvideo/ui/LongVodUiType;\)V\s+\.locals \d+\s+const-string v0, \"uiType\"\s+invoke-static \{p1, v0\}, Lkotlin/jvm/internal/Intrinsics;->h\(Ljava/lang/Object;Ljava/lang/String;\)V\s+)",
                rf"\g<1>iget-object v0, p0, {ot}->a:{ft}\n\n    invoke-virtual {{v0}}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n    move-result-object v0\n\n    check-cast v0, {bc}\n\n    if-eqz v0, :cond_skip_d_back\n\n    iget-object v0, v0, {bc}->l:Landroidx/appcompat/widget/AppCompatImageView;\n\n    if-eqz v0, :cond_skip_d_back\n\n    sget-object v1, Lcom/transsion/player/longvideo/ui/LongVodUiType;->MIDDLE:Lcom/transsion/player/longvideo/ui/LongVodUiType;\n\n    if-ne p1, v1, :cond_d_land_back\n\n    const/4 v1, 0x0\n\n    goto :goto_d_back_vis\n\n    :cond_d_land_back\n    const/16 v1, 0x8\n\n    :goto_d_back_vis\n    invoke-virtual {{v0, v1}}, Landroid/view/View;->setVisibility(I)V\n\n    :cond_skip_d_back\n",
                label=f"{rel} d(LongVodUiType)",
            )
            return s

        _patch_file(
            root,
            frag_rel,
            _transform_frag_cb,
            verbose=verbose,
            tag="Portrait/Landscape single back visibility",
        )

    # Touch-and-hold on seekbar immediately shows the floating timeline scrub preview
    def _transform_seek_listener(s: str) -> str:
        return _sub_regex(
            s,
            r"(\.method public c\(Lcom/tn/lib/view/SecondariesSeekBar;\)V[\s\S]*?)(return-void\s+\.end method)",
            r"\g<1>iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$f;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n    invoke-virtual {p1}, Lcom/tn/lib/view/SecondariesSeekBar;->getProgress()J\n\n    move-result-wide v1\n\n    const/4 p1, 0x1\n\n    invoke-static {v0, p1, v1, v2}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$updateSeekbar(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;ZJ)V\n\n    \g<2>",
            label="SeekBar onStartTrackingTouch preview",
        )

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$f.smali",
        _transform_seek_listener,
        verbose=verbose,
        tag="Seekbar hold preview",
    ):
        count += 1

    # YouTube-style left/right double-tap rewind/forward + center play/pause (JioHotstar V2 integrated)
    def _transform_gesture_listener(s: str) -> str:
        return _sub_regex(
            s,
            r"(iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView\$e;->e:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\s+const/4 v1, 0x1\s+invoke-static \{v0, p1, v1\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$videoPauseOrPlayClick\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/MotionEvent;Z\)V)",
            "iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$e;->e:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->handleDoubleTapGestureV2(Landroid/view/View;Landroid/view/MotionEvent;)Z\n\n    move-result v1\n\n    if-nez v1, :cond_handled_dt\n\n    const/4 v1, 0x1\n\n    invoke-static {v0, p1, v1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$videoPauseOrPlayClick(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/MotionEvent;Z)V\n\n    :cond_handled_dt",
            label="onDoubleTap handleDoubleTapGestureV2",
        )

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$e.smali",
        _transform_gesture_listener,
        verbose=verbose,
        tag="Double-tap gesture skip",
    ):
        count += 1

    def _transform_player_view(s: str) -> str:
        # 1. Portrait skip buttons: >> (Lho/l;->f -> o) and << (Lho/l;->d -> p!)
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lho/l;->f:Landroidx/appcompat/widget/AppCompatImageView;\s+new-instance v1, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;\s+invoke-direct \{v1, p0\}, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;-><init>\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)V)",
            r"\g<1>o\g<2>o\g<3>",
            label="Lho/l;->f click",
        )
        s = _sub_regex(
            s,
            r"iget-object v0, v0, Lho/l;->d:Landroidx/appcompat/widget/AppCompatImageView;\s+const-string v1, \"ivFloat\"[\s\S]*?invoke-virtual \{v0, v1\}, Landroid/view/View;->setVisibility\(I\)V",
            "iget-object v0, v0, Lho/l;->d:Landroidx/appcompat/widget/AppCompatImageView;\n\n    const-string v1, \"ivFloat\"\n\n    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->g(Ljava/lang/Object;Ljava/lang/String;)V\n\n    const/4 v1, 0x0\n\n    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V",
            label="Lho/l;->d visibility",
        )
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lho/l;->d:Landroidx/appcompat/widget/AppCompatImageView;\s+new-instance v1, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;\s+invoke-direct \{v1, p0\}, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;-><init>\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)V)",
            r"\g<1>p\g<2>p\g<3>",
            label="Lho/l;->d rewind click",
        )

        # 2. Top-right buttons: [ ] / exit fullscreen (Lho/i;->d -> n) & Settings gear (Lho/i;->f -> c0)
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lho/i;->d:Landroidx/appcompat/widget/AppCompatTextView;\s+new-instance v1, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;\s+invoke-direct \{v1, p0\}, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;-><init>\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)V)",
            r"\g<1>n\g<2>n\g<3>",
            label="Lho/i;->d click",
        )
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lho/i;->f:Landroidx/appcompat/widget/AppCompatTextView;\s+new-instance v1, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;\s+invoke-direct \{v1, p0\}, Lcom/transsion/player/longvideo/ui/)[a-z0-9]+(;-><init>\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)V)",
            r"\g<1>c0\g<2>c0\g<3>",
            label="Lho/i;->f click",
        )

        # 3. Ensure Lho/i;->f and Lho/i;->d NEVER get forced GONE in a2(), d1(), setFeedBackVisible()
        s = _sub_regex(
            s,
            r"(\.method private final a2\(ZLcom/transsion/player/longvideo/ui/LongVodUiType;\)V[\s\S]*?invoke-direct \{p0\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->k1\(\)Z[\s\S]*?)invoke-virtual \{v0, v1\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V",
            label="a2 k1 keep tvSubtitleSetting visible",
        )
        s = re.sub(
            r"(iget-object v0, v0, Lho/i;->f:Landroidx/appcompat/widget/AppCompatTextView;\s+)(?:const/16 v1, 0x8\s+)?invoke-virtual \{v0, v1\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>const/4 v1, 0x0\n\n    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V\n\n    const/16 v1, 0x8",
            s,
        )
        s = _sub_regex(
            s,
            r"(\.method public final setFeedBackVisible\(Z\)V[\s\S]*?iget-object v1, v0, Lho/i;->d:Landroidx/appcompat/widget/AppCompatTextView;\s+if-eqz v1, :cond_0\s+)const/16 p1, 0x8\s+invoke-virtual \{v1, p1\}, Landroid/view/View;->setVisibility\(I\)V(\s+iget-object v0, v0, Lho/i;->e:Lcom/transsion/baseui/widget/GradientTextView;\s+if-eqz v0, :cond_0\s+)invoke-virtual \{v0, p1\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>const/4 p1, 0x0\n\n    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V\n\n    const/16 p1, 0x8\g<2>invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V",
            label="setFeedBackVisible keep tvFeedback visible",
        )

        # 4. Keep toolbar icons synced & attach unified V2 Settings/Episode/Lock/Skip hooks in a2() + D0()
        s = _sub_regex(
            s,
            r"(\.method private final a2\(ZLcom/transsion/player/longvideo/ui/LongVodUiType;\)V[\s\S]*?invoke-direct \{p0\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->d2\(\)V)",
            r"\g<1>\n\n    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\n\n    iget-object v0, v0, Lho/j;->j:Lho/i;\n\n    invoke-virtual {v0}, Lho/i;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n    move-result-object v0\n\n    invoke-static {v0, p1}, Lapp/patches/ui/VideoPlayerUiHelper;->updateTopToolbarIcons(Landroid/view/View;Z)V\n\n    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachControls(Landroid/view/View;)V\n\n    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->setupPlayerV2(Landroid/view/View;)V",
            label="a2 updateTopToolbarIcons + attachControls + setupPlayerV2",
        )
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lho/i;->f:Landroidx/appcompat/widget/AppCompatTextView;\s+new-instance v1, Lcom/transsion/player/longvideo/ui/c0;[\s\S]*?invoke-virtual \{v0, v1\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V)",
            r"\g<1>\n\n    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\n\n    iget-object v0, v0, Lho/j;->j:Lho/i;\n\n    invoke-virtual {v0}, Lho/i;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n    move-result-object v0\n\n    const/4 v1, 0x0\n\n    invoke-static {v0, v1}, Lapp/patches/ui/VideoPlayerUiHelper;->updateTopToolbarIcons(Landroid/view/View;Z)V\n\n    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachControls(Landroid/view/View;)V\n\n    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->setupPlayerV2(Landroid/view/View;)V",
            label="D0 updateTopToolbarIcons + attachControls + setupPlayerV2",
        )
        # Prevent duplicate fragment ivBack from showing in LAND f2()
        s = _sub_regex(
            s,
            r"(\.method private final f2\(Z\)V[\s\S]*?iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->c0:Lfo/a\$b;\s+if-eqz p1, :cond_6\s+)invoke-interface \{p1, v1\}, Lfo/a\$b;->g\(Z\)V",
            r"\g<1>const/4 v1, 0x0\n\n    invoke-interface {p1, v1}, Lfo/a$b;->g(Z)V",
            label="f2 hide duplicate fragment ivBack in LAND",
        )

        # 4b. Fix top-right exit-fullscreen button E0() to toggle LAND <-> MIDDLE seamlessly
        s = _replace_method(
            s,
            ".method private static final E0(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/View;)V",
            ".method private static final E0(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/View;)V\n"
            "    .locals 1\n\n"
            "    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->n:Lcom/transsion/player/longvideo/ui/LongVodUiType;\n\n"
            "    sget-object v0, Lcom/transsion/player/longvideo/ui/LongVodUiType;->LAND:Lcom/transsion/player/longvideo/ui/LongVodUiType;\n\n"
            "    if-ne p1, v0, :cond_enter\n\n"
            "    const/4 p1, 0x0\n\n"
            "    const/4 v0, 0x1\n\n"
            "    invoke-virtual {p0, p1, v0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->backClick(ZZ)V\n\n"
            "    return-void\n\n"
            "    :cond_enter\n"
            "    invoke-direct {p0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->n0()V\n\n"
            "    return-void\n"
            ".end method",
        )

        # 4c. Route U1() settings gear to unified JioPlayerSettingsHelper + dismiss overlay on backClick
        s = _replace_method(
            s,
            ".method private final U1()V",
            ".method private final U1()V\n"
            "    .locals 1\n\n"
            "    const/4 v0, 0x0\n\n"
            "    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->openSettings(Landroid/view/View;I)V\n\n"
            "    return-void\n"
            ".end method",
        )
        s = _sub_regex(
            s,
            r"(\.method public final backClick\(ZZ\)V\s+\.locals \d+\s+)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->dismissOverlay(Landroid/view/View;)Z\n\n    move-result v0\n\n    if-eqz v0, :cond_jio_overlay_clear\n\n    return-void\n\n    :cond_jio_overlay_clear\n",
            label="backClick dismiss JioHotstar overlay",
        )

        # 5. Show ONLY remaining time ("-22:59") on BOTH portrait tv_middle_time & landscape tv_land_total_time + feed auto-stall watchdog
        s = _sub_regex(
            s,
            r"(iget-wide v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->r:J\s+cmp-long v0, v0, v2\s+if-ltz v0, :cond_3\s+)invoke-static \{p1, p2\}, Lcom/transsion/postdetail/util/n;->d\(J\)Ljava/lang/String;[\s\S]*?invoke-virtual \{v0, p1\}, Landroid/widget/TextView;->setText\(Ljava/lang/CharSequence;\)V(?=\s+:cond_3)",
            r"\g<1>invoke-static {p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->onPlayerProgressTick(Landroid/view/View;J)V\n\n    iget-wide v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->r:J\n\n    invoke-static {p1, p2, v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->formatElapsedRemaining(JJ)Ljava/lang/String;\n\n    move-result-object p1\n\n    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\n\n    iget-object v0, v0, Lho/j;->h:Lho/k;\n\n    iget-object v0, v0, Lho/k;->w:Landroid/widget/TextView;\n\n    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V\n\n    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\n\n    iget-object v0, v0, Lho/j;->i:Lho/l;\n\n    iget-object v0, v0, Lho/l;->o:Landroid/widget/TextView;\n\n    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V",
            label="elapsed / -remaining timer format",
        )
        # Notify stall watchdog on play/pause status transitions in setPauseViewStatus(Z)
        s = _sub_regex(
            s,
            r"(if-eqz p1, :cond_0\s+)(iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->onPlayerResumed(Landroid/view/View;)V\n\n    \g<2>",
            label="setPauseViewStatus resumed watchdog",
        )
        s = _sub_regex(
            s,
            r"(:cond_0\s+)(iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\s+iget-object p1, p1, Lho/j;->h:Lho/k;\s+iget-object p1, p1, Lho/k;->k:)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->onPlayerPausedOrStopped(Landroid/view/View;)V\n\n    \g<2>",
            label="setPauseViewStatus paused watchdog",
        )

        # 6. Style timeline scrub preview pill + keep clear gap above seekbar thumb in landscape & portrait
        s = _sub_regex(
            s,
            r"(iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\s+iget-object p1, p1, Lho/j;->q:Landroidx/appcompat/widget/AppCompatTextView;\s+invoke-virtual \{p1, v0\}, Landroid/view/View;->setVisibility\(I\)V)",
            "iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\n\n    iget-object p1, p1, Lho/j;->q:Landroidx/appcompat/widget/AppCompatTextView;\n\n    const/4 v1, 0x1\n\n    invoke-static {p1, v1}, Lapp/patches/ui/VideoPlayerUiHelper;->styleTimelinePreview(Landroid/view/View;Z)V",
            label="updateSeekbar styleTimelinePreview",
        )
        s = _sub_regex(
            s,
            r"(if-eqz p1, :cond_8\s+iput v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout\$b;->l:I[\s\S]*?)const/16 v0, 0x50(\s+invoke-static \{v0\}, Ldk/a;->b\(I\)I)",
            r"\g<1>const/16 v0, 0x70\g<2>",
            label="a2 landscape tv_center_progress marginBottom",
        )
        s = _sub_regex(
            s,
            r"(:cond_8\s+const-string v6, \"h,16:9\"[\s\S]*?)iput v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout\$b;->i:I\s+iput v2, v4, Landroid/view/ViewGroup\$MarginLayoutParams;->bottomMargin:I",
            r"\g<1>iput v3, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->i:I\n\n    const/16 v0, 0x2a\n\n    invoke-static {v0}, Ldk/a;->b(I)I\n\n    move-result v0\n\n    iput v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I",
            label="a2 portrait tv_center_progress marginBottom",
        )

        # 6b. Isolate portrait vs landscape loading spinners (no red ring behind/below Play/Pause)
        s = _replace_method(
            s,
            ".method private final q1(Z)V",
            ".method private final q1(Z)V\n"
            "    .locals 0\n\n"
            "    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->onLoadingStateChanged(Landroid/view/View;Z)V\n\n"
            "    return-void\n"
            ".end method",
        )

        # 7. Use INVISIBLE (0x4) instead of GONE (0x8) during loading on pause buttons so << / >> never shift
        s = re.sub(
            r"(const-string v0, \"ivMiddlePause\"[\s\S]*?:cond_fade_in_mid_pause[\s\S]*?const/16 v0, )0x8(\s+invoke-virtual \{p1, v0\}, Landroid/view/View;->setVisibility\(I\)V)",
            r"\g<1>0x4\g<2>",
            s,
        )
        s = re.sub(
            r"(iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->w:Z\s+if-eqz v0, :(?:cond_center_play_anim|cond_mid_play_anim|cond_center_pause_anim|cond_mid_pause_anim)\s+)const/16 v0, 0x8",
            r"\g<1>const/4 v0, 0x4",
            s,
        )

        # 8. Equal-sized Play/Pause morphing in BOTH portrait and landscape (zero scale-jump clash)
        s = _sub_regex(
            s,
            r"sget v0, Lcom/transsion/baseui/R\$drawable;->ic_player_pause:I\s+invoke-virtual \{p1, v0\}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource\(I\)V",
            "const/4 v0, 0x1\n\n    invoke-static {p1, v0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V",
            count=0,
            label="setPauseViewStatus -> PlayPauseMorphDrawable pause",
        )
        s = _sub_regex(
            s,
            r"sget v0, Lcom/transsion/baseui/R\$drawable;->ic_player_play:I\s+invoke-virtual \{p1, v0\}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource\(I\)V",
            "const/4 v0, 0x0\n\n    const/4 v1, 0x1\n\n    invoke-static {p1, v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V",
            count=0,
            label="setPauseViewStatus -> PlayPauseMorphDrawable play",
        )
        s = s.replace(
            "invoke-static {p1, v0}, Lcom/transsion/player/longvideo/ui/LandscapeAnimationHelper;->animatePlayPause(Landroid/widget/ImageView;Z)V",
            "nop",
        )
        s = s.replace(
            "invoke-static {p1, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->animatePlayPause(Landroid/view/View;Z)V",
            "nop",
        )
        s = s.replace(
            "invoke-static {p1, v1}, Lcom/transsion/player/longvideo/ui/LandscapeAnimationHelper;->animateLock(Landroid/view/View;Z)V",
            "invoke-static {p1, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->onLockToggleV2(Landroid/view/View;Z)V",
        )

        # 9. JioHotstar-style integrated skip feedback without DoubleTapHelper collision for >> (O0) and << (P0)
        s = _replace_method(
            s,
            ".method private static final O0(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/View;)V",
            ".method private static final O0(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/View;)V\n"
            "    .locals 1\n\n"
            "    const/4 v0, 0x1\n\n"
            "    invoke-static {p0, p1, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->onSkipButtonClickV2(Landroid/view/View;Landroid/view/View;Z)V\n\n"
            "    const-string p1, \"forward\"\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->O1(Ljava/lang/String;)V\n\n"
            "    const/4 p1, 0x1\n\n"
            "    const/4 v0, 0x0\n\n"
            "    invoke-direct {p0, p1, v0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->l0(ZZ)V\n\n"
            "    invoke-virtual {p0, v0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->hideBottomController(Z)V\n\n"
            "    return-void\n"
            ".end method",
        )
        s = _replace_method(
            s,
            ".method private static final P0(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/View;)V",
            ".method private static final P0(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Landroid/view/View;)V\n"
            "    .locals 1\n\n"
            "    const/4 v0, 0x0\n\n"
            "    invoke-static {p0, p1, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->onSkipButtonClickV2(Landroid/view/View;Landroid/view/View;Z)V\n\n"
            "    const-string p1, \"backward\"\n\n"
            "    invoke-direct {p0, p1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->O1(Ljava/lang/String;)V\n\n"
            "    const/4 p1, 0x0\n\n"
            "    invoke-virtual {p0, p1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->hideBottomController(Z)V\n\n"
            "    invoke-direct {p0, p1, p1}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->l0(ZZ)V\n\n"
            "    return-void\n"
            ".end method",
        )

        # 10. Fade << and >> smoothly with iv_middle_pause in f2() and x0()
        show_anchor = (
            "    :cond_fade_in_mid_pause\n"
            "    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn(Landroid/view/View;)V\n\n"
            "    :cond_skip_mid_pause"
        )
        show_inject = (
            "    :cond_fade_in_mid_pause\n"
            "    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn(Landroid/view/View;)V\n\n"
            "    :cond_skip_mid_pause\n\n"
            "    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\n\n"
            "    iget-object p1, p1, Lho/j;->i:Lho/l;\n\n"
            "    iget-object v0, p1, Lho/l;->d:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    invoke-static {v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn(Landroid/view/View;)V\n\n"
            "    iget-object p1, p1, Lho/l;->f:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn(Landroid/view/View;)V"
        )
        if show_anchor in s:
            s = s.replace(show_anchor, show_inject, 1)

        hide_anchor = (
            "    iget-object v0, v0, Lho/l;->e:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    const-string v1, \"ivMiddlePause\"\n\n"
            "    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->g(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    invoke-static {v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOut(Landroid/view/View;)V"
        )
        hide_inject = (
            hide_anchor
            + "\n\n    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\n\n"
            "    iget-object v0, v0, Lho/j;->i:Lho/l;\n\n"
            "    iget-object v1, v0, Lho/l;->d:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    invoke-static {v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOut(Landroid/view/View;)V\n\n"
            "    iget-object v0, v0, Lho/l;->f:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    invoke-static {v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOut(Landroid/view/View;)V"
        )
        if hide_anchor in s:
            s = s.replace(hide_anchor, hide_inject, 1)

        # 11. In f2(): never force tvPlayNext GONE, enforce landscape pause/fit/ep visibility & hide duplicate ivBack even when locked
        s = _sub_regex(
            s,
            r"(const-string v0, \"tvPlayNext\"\s+invoke-static \{p1, v0\}, Lkotlin/jvm/internal/Intrinsics;->g\(Ljava/lang/Object;Ljava/lang/String;\)V\s+)iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->D:Z[\s\S]*?:goto_2\s+invoke-static \{p1, v0\}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeVisibility\(Landroid/view/View;I\)V",
            r"\g<1>move v0, v4\n\n    invoke-static {p1, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeVisibility(Landroid/view/View;I)V",
            label="f2 keep tvPlayNext always visible",
        )
        s = _sub_regex(
            s,
            r"(invoke-static \{p1, v2\}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeVisibility\(Landroid/view/View;I\)V\s+)(return-void)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot(Landroid/view/View;)V\n\n    \g<2>",
            label="f2 locked hide duplicate ivBack",
        )
        s = _sub_regex(
            s,
            r"(invoke-direct \{p0\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->R1\(\)V)",
            r"\g<1>\n\n    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLandscapeControlsOnShow(Landroid/view/View;)V",
            label="f2 syncLandscapeControlsOnShow",
        )
        # Keep layout_top_tool iv_back GONE in MIDDLE (even if B0 is true) & sync fragment ivBack in d2() and x0()
        s = _sub_regex(
            s,
            r"(const-string v1, \"ivBack\"\s+if-ne v0, v2, :cond_3\s+)iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->B0:Z\s+if-eqz v0, :cond_2\s+goto :goto_2\s+:cond_2\s+(iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\s+iget-object v0, v0, Lho/j;->j:Lho/i;\s+iget-object v0, v0, Lho/i;->b:Landroidx/appcompat/widget/AppCompatImageView;\s+invoke-static \{v0, v1\}, Lkotlin/jvm/internal/Intrinsics;->g\(Ljava/lang/Object;Ljava/lang/String;\)V\s+)invoke-static \{v0\}, Ljg/c;->h\(Landroid/view/View;\)V(\s+goto :goto_3\s+:cond_3[\s\S]*?:goto_3\s+)(return-void)",
            r"\g<1>\g<2>invoke-static {v0}, Ljg/c;->g(Landroid/view/View;)V\g<3>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot(Landroid/view/View;)V\n\n    \g<4>",
            label="d2 GONE top_tool iv_back in MIDDLE + syncFragmentBackForRoot",
        )
        s = _sub_regex(
            s,
            r"(const-string v1, \"ivMiddlePause\"\s+invoke-static \{v0, v1\}, Lkotlin/jvm/internal/Intrinsics;->g\(Ljava/lang/Object;Ljava/lang/String;\)V\s+invoke-static \{v0\}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOut\(Landroid/view/View;\)V[\s\S]*?fadeOut\(Landroid/view/View;\)V\s+)(return-void)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot(Landroid/view/View;)V\n\n    \g<2>",
            label="x0 syncFragmentBackForRoot",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali",
        _transform_player_view,
        verbose=verbose,
        tag="LongVodPlayerView controls & animations",
    ):
        count += 1

    # Sync Play/Pause icon reliably when native playback state flips (pause <-> play)
    def _transform_player_callback(s: str) -> str:
        return _sub_regex(
            s,
            r"(\.method public onIsPlayingChanged\(Z\)V\s+\.locals \d+\s+)",
            r"\g<1>iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$k;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n    invoke-static {v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->onNativeIsPlayingChanged(Landroid/view/View;Z)V\n\n    ",
            label="onIsPlayingChanged sync Play/Pause icon",
        )

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$k.smali",
        _transform_player_callback,
        verbose=verbose,
        tag="LongVodPlayerView$k Play/Pause state sync",
    ):
        count += 1

    # Route DoubleTapHelper overlay updates to integrated JioPlayerUiV2Helper (skip-only when UI hidden, no collision)
    def _transform_double_tap_helper(s: str) -> str:
        s = _replace_method(
            s,
            ".method private static updateOverlayViews(Ljava/lang/Object;ZI)V",
            ".method private static updateOverlayViews(Ljava/lang/Object;ZI)V\n"
            "    .locals 0\n\n"
            "    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPlayerUiV2Helper;->onDoubleTapSkipV2(Ljava/lang/Object;ZI)V\n\n"
            "    return-void\n"
            ".end method",
        )
        s = _sub_regex(
            s,
            r'(const-string v7, "e"\s+if-eqz p2, :cond_8\s+)[\s\S]*?(:cond_8\s+:goto_6)',
            r"\g<1>invoke-static {v1, v2, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->onDoubleTapSkipV2(Ljava/lang/Object;ZI)V\n\n    \g<2>",
            label="DoubleTapHelper.applySkipOnline -> JioPlayerUiV2Helper",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/DoubleTapHelper.smali",
        _transform_double_tap_helper,
        verbose=verbose,
        tag="DoubleTapHelper integrated skip",
    ):
        count += 1

    # Route PlayerAnimationHelper fadeIn / fadeOut / fadeVisibility -> directional slide-up/slide-down
    def _transform_player_anim_helper(s: str) -> str:
        s = _replace_method(
            s,
            ".method public static fadeIn(Landroid/view/View;)V",
            ".method public static fadeIn(Landroid/view/View;)V\n"
            "    .locals 0\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->animateControlShow(Landroid/view/View;)V\n\n"
            "    return-void\n"
            ".end method",
        )
        s = _replace_method(
            s,
            ".method public static fadeOut(Landroid/view/View;)V",
            ".method public static fadeOut(Landroid/view/View;)V\n"
            "    .locals 0\n\n"
            "    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->animateControlHide(Landroid/view/View;)V\n\n"
            "    return-void\n"
            ".end method",
        )
        s = _replace_method(
            s,
            ".method public static fadeVisibility(Landroid/view/View;I)V",
            ".method public static fadeVisibility(Landroid/view/View;I)V\n"
            "    .locals 0\n\n"
            "    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->animateControlVisibility(Landroid/view/View;I)V\n\n"
            "    return-void\n"
            ".end method",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/PlayerAnimationHelper.smali",
        _transform_player_anim_helper,
        verbose=verbose,
        tag="Directional player control animations",
    ):
        count += 1

    # Route Brightness & Volume swipe sliders (eo/m.smali) to JioHotstar slim vertical side sliders
    def _transform_brightness_volume(s: str) -> str:
        s = _sub_regex(
            s,
            r"(\.method private final E\(ZI\)V\s+\.locals \d+\s+if-gez p2, :cond_0\s+return-void\s+:cond_0\s+)(invoke-direct \{p0\}, Leo/m;->x\(\)Landroid/widget/ImageView;)",
            r"\g<1>iget-object v0, p0, Leo/m;->f:Landroid/view/View;\n\n    iget-object v1, p0, Leo/m;->c:Landroid/view/ViewGroup;\n\n    invoke-static {v0, v1, p1, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->updateBrightnessVolume(Landroid/view/View;Landroid/view/ViewGroup;ZI)V\n\n    const/4 v0, 0x1\n\n    invoke-virtual {p0, v0}, Leo/m;->f(Z)V\n\n    return-void\n\n    \g<2>",
            label="eo/m.E -> vertical brightness/volume slider",
        )
        s = _sub_regex(
            s,
            r"(\.method public (?:final )?f\(Z\)V[\s\S]*?)iget-boolean p1, p0, Leo/m;->o:Z(\s+if-eqz p1, :cond_4)",
            r"\g<1>const/4 p1, 0x0\g<2>",
            label="eo/m.f preserve vertical centering in fullscreen",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/eo/m.smali",
        _transform_brightness_volume,
        verbose=verbose,
        tag="Brightness & Volume vertical edge sliders",
    ):
        count += 1

    return count


def _patch_header_metadata(root: Path, verbose: bool) -> int:
    count = 0
    if _patch_file(
        root,
        "res/layout/fragment_subject_header.xml",
        lambda _s: SUBJECT_HEADER_XML,
        verbose=verbose,
        tag="Subject header XML",
    ):
        count += 1

    def _transform_header_fragment(s: str, cls_name: str, field_name: str, tail_label: str) -> str:
        s = _sub_regex(
            s,
            r"invoke-virtual \{p1\}, Lcom/transsion/moviedetailapi/bean/Subject;->getImdbRate\(\)Ljava/lang/String;",
            "invoke-static {p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->formatYearLanguageOnly(Ljava/lang/Object;)Ljava/lang/String;",
            count=0,
            label="getImdbRate -> formatYearLanguageOnly",
        )
        s = _sub_regex(
            s,
            rf"(iput-object v0, p0, {re.escape(cls_name)};->[^\n]+\n\s+invoke-virtual \{{p1\}}, Landroidx/fragment/app/w;->j\(\)I[\s\S]*?{re.escape(tail_label)}\s+)(?:return-void)",
            rf"\g<1>invoke-virtual {{p0}}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n    move-result-object v0\n\n    iget-object v1, p0, {cls_name};->{field_name}:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    invoke-static {{v0, v1}}, Lapp/patches/ui/JioPlayerSettingsHelper;->bindHeaderSubject(Landroid/view/View;Ljava/lang/Object;)V\n\n    invoke-static {{v0, v1}}, Lapp/patches/ui/JioPlayerUiV2Helper;->bindHeaderV2(Landroid/view/View;Ljava/lang/Object;)V\n\n    const/4 v2, 0x0\n\n    invoke-static {{v0, v1, v2}}, Lapp/patches/ui/JioPlayerSettingsHelper;->syncEpisodeStripVisibility(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;)V\n\n    return-void",
            label=f"bindHeaderV2 {cls_name.rsplit('/', 1)[-1]}",
        )
        return s

    for rel, cls_name, field_name, tail_label in (
        (
            "smali_classes7/com/transsion/videodetail/SubjectDetailHeaderFragment.smali",
            "Lcom/transsion/videodetail/SubjectDetailHeaderFragment",
            "c",
            ":goto_8",
        ),
        (
            "smali_classes6/com/transsion/moviedetail/fragment/SubjectMovieHeaderFragment.smali",
            "Lcom/transsion/moviedetail/fragment/SubjectMovieHeaderFragment",
            "b",
            ":cond_16",
        ),
    ):
        if _patch_file(
            root,
            rel,
            lambda s, c=cls_name, f=field_name, t=tail_label: _transform_header_fragment(s, c, f, t),
            verbose=verbose,
            tag="Header metadata & description",
        ):
            count += 1
    return count


def _patch_action_bar(root: Path, verbose: bool) -> int:
    count = 0
    if _patch_file(
        root,
        "res/layout/header_extension_layout.xml",
        lambda _s: HEADER_EXTENSION_XML,
        verbose=verbose,
        tag="Action bar XML",
    ):
        count += 1

    if _patch_file(
        root,
        "smali_classes5/cn/w.smali",
        lambda s: s.replace(
            "check-cast v11, Landroidx/appcompat/widget/AppCompatTextView;\n\n    if-eqz v11, :cond_0\n\n    const/16 v0, 0x8",
            "check-cast v11, Landroidx/appcompat/widget/AppCompatTextView;\n\n    if-eqz v11, :cond_0\n\n    const/4 v0, 0x0",
        ),
        verbose=verbose,
        tag="Enable Col 3 in cn/w",
    ):
        count += 1

    def _transform_header_ext(s: str) -> str:
        # 1. Replace Share (tv_share, Lcn/w;->i) -> All episodes button + auto-hide for Movies
        s = _sub_regex(
            s,
            r"iget-object v0, v0, Lcn/w;->i:Landroidx/appcompat/widget/AppCompatTextView;\s+if-eqz v0, :cond_0\s+(?:const/16 v1, 0x8\s+invoke-virtual \{v0, v1\}, Landroid/view/View;->setVisibility\(I\)V|new-instance v1, Lcom/transsion/moviedetail/view/b;[\s\S]*?setOnClickListener\(Landroid/view/View\$OnClickListener;\)V)",
            "iget-object v0, v0, Lcn/w;->i:Landroidx/appcompat/widget/AppCompatTextView;\n\n    if-eqz v0, :cond_0\n\n    invoke-static {v0}, Lapp/patches/ui/VideoPlayerUiHelper;->bindAllEpisodesButton(Landroid/view/View;)V\n\n    iget-object v1, p0, Lcom/transsion/moviedetail/view/HeaderExtensionFragment;->a:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    const/4 v2, 0x0\n\n    invoke-static {v0, v1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->syncEpisodeStripVisibility(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;)V",
            label="tv_share -> All episodes button",
        )
        # 2. Restyle tv_download right after its listener in x0()
        s = _sub_regex(
            s,
            r"(new-instance v3, Lcom/transsion/moviedetail/view/g;\s+invoke-direct \{v3, p0\}, Lcom/transsion/moviedetail/view/g;-><init>\(Lcom/transsion/moviedetail/view/HeaderExtensionFragment;\)V\s+invoke-virtual \{v0, v3\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V)",
            r"\g<1>\n\n    invoke-static {v0}, Lapp/patches/ui/VideoPlayerUiHelper;->styleDownloadColumn(Landroid/widget/TextView;)V",
            label="tv_download column style",
        )
        # 3. Replace Rate / tv_download_page (Lcn/w;->f) -> Language / Dubs button
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lcn/w;->f:Landroidx/appcompat/widget/AppCompatTextView;\s+if-eqz v0, :cond_12\s+)new-instance v3, Lcom/transsion/moviedetail/view/h;[\s\S]*?invoke-virtual \{v0, v3\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V",
            r"\g<1>invoke-static {v0}, Lapp/patches/ui/VideoPlayerUiHelper;->bindLanguageButton(Landroid/view/View;)V",
            label="tv_download_page -> Language button",
        )
        # 4. Keep tv_remind Watchlist text, per-episode tracking & top drawable synced
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lcn/w;->h:Landroidx/appcompat/widget/AppCompatTextView;\s+if-eqz v0, :cond_9\s+new-instance v3, Lcom/transsion/moviedetail/view/f;\s+invoke-direct \{v3, p0\}, Lcom/transsion/moviedetail/view/f;-><init>\(Lcom/transsion/moviedetail/view/HeaderExtensionFragment;\)V\s+)invoke-virtual \{v0, v3\}, Landroid/view/View;->setOnClickListener\(Landroid/view/View\$OnClickListener;\)V",
            r"\g<1>invoke-static {v0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->hookWatchlistClick(Landroid/widget/TextView;Landroid/view/View$OnClickListener;)V",
            label="tv_remind -> per-episode Watchlist hook",
        )
        s = _sub_regex(
            s,
            r"(iput-object v0, p0, Lcom/transsion/moviedetail/view/HeaderExtensionFragment;->a:Lcom/transsion/moviedetailapi/bean/Subject;)",
            r"\g<1>\n\n    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->onHeaderSubjectUpdated(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V",
            label="HeaderExtensionFragment z0 subject watchlist sync",
        )
        s = _sub_regex(
            s,
            r"(\.method private final S0\(Ljava/lang/Integer;\)V[\s\S]*?:goto_1\s+)(return-void\s+\.end method)",
            r"\g<1>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n    move-result-object p1\n\n    check-cast p1, Lcn/w;\n\n    if-eqz p1, :cond_skip_wl_style\n\n    iget-object p1, p1, Lcn/w;->h:Landroidx/appcompat/widget/AppCompatTextView;\n\n    invoke-static {p1}, Lapp/patches/ui/VideoPlayerUiHelper;->styleWatchlistColumn(Landroid/widget/TextView;)V\n\n    invoke-static {p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncWatchlistButton(Landroid/view/View;)V\n\n    :cond_skip_wl_style\n    \g<2>",
            label="S0 styleWatchlistColumn + syncWatchlistButton",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/view/HeaderExtensionFragment.smali",
        _transform_header_ext,
        verbose=verbose,
        tag="HeaderExtensionFragment actions",
    ):
        count += 1
    return count


def _patch_episode_strip(root: Path, verbose: bool) -> int:
    count = 0
    for rel, xml_text in (
        ("res/layout/fragment_episode.xml", FRAGMENT_EPISODE_XML),
        ("res/layout/fragment_resource_detector_layout.xml", FRAGMENT_RESOURCE_DETECTOR_XML),
        ("res/layout/item_video_detail_episode.xml", ITEM_VIDEO_DETAIL_EPISODE_XML),
        ("res/layout/adapter_resource_detector_collection_layout.xml", ADAPTER_RESOURCE_COLLECTION_XML),
    ):
        if _patch_file(root, rel, lambda _s, content=xml_text: content, verbose=verbose, tag="Episode XML"):
            count += 1

    # Hide tv_more & tvLanguage from episode bar in VideoEpisodeFragment (triggered from All & Language bar icons)
    def _transform_video_ep(s: str) -> str:
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Ljx/d;->j:Lcom/noober/background/view/BLTextView;\s+if-eqz v0, :cond_6\s+)invoke-interface \{p1\}, Ljava/util/List;->size\(\)I[\s\S]*?invoke-virtual \{v0, v2\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>const/16 v2, 0x8\n\n    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V",
            label="VideoEpisodeFragment hide tv_more",
        )
        s = _sub_regex(
            s,
            r"(iget-object p1, p1, Ljx/d;->i:Lcom/noober/background/view/BLTextView;\s+if-eqz p1, :cond_7\s+)iget-boolean v0, p0, Lcom/transsion/videodetail/VideoEpisodeFragment;->h:Z[\s\S]*?invoke-virtual \{p1, p2\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>const/16 p2, 0x8\n\n    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V",
            label="VideoEpisodeFragment hide tvLanguage strip",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/VideoEpisodeFragment.smali",
        _transform_video_ep,
        verbose=verbose,
        tag="VideoEpisodeFragment strip",
    ):
        count += 1

    # Show tvTitle centered on ResourceDetectorCollectionAdapter items
    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/adapter/n.smali",
        lambda s: _sub_regex(
            s,
            r"(sget v0, Lcom/transsion/moviedetail/R\$id;->tvTitle:I[\s\S]*?invoke-virtual \{p1, v0, v2\}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText\(ILjava/lang/CharSequence;\)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)",
            r"\g<1>\n\n    const/4 v2, 0x0\n\n    invoke-virtual {p1, v0, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setGone(IZ)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
            label="n.smali tvTitle visible",
        ),
        verbose=verbose,
        tag="ResourceDetector adapter pill",
    ):
        count += 1

    # ResourceDetectorFragment: horizontal strip + keep tv_more & tvLanguage hidden in strip
    def _transform_rd_fragment(s: str) -> str:
        s = re.sub(
            r"new-instance v3, Landroidx/recyclerview/widget/GridLayoutManager;\s+invoke-virtual \{p0\}, Landroidx/fragment/app/Fragment;->requireContext\(\)Landroid/content/Context;\s+move-result-object v4\s+invoke-direct \{v3, v4, v1\}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>\(Landroid/content/Context;I\)V",
            "new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;\n\n    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;\n\n    move-result-object v4\n\n    const/4 v5, 0x0\n\n    invoke-direct {v3, v4, v5, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V",
            s,
        )
        s = _sub_regex(
            s,
            r"(iget-object p1, p1, Lcn/m;->m:Lcom/noober/background/view/BLTextView;\s+if-eqz p1, :cond_2\s+)invoke-static \{p1\}, Ljg/c;->k\(Landroid/view/View;\)V",
            r"\g<1>invoke-static {p1}, Ljg/c;->g(Landroid/view/View;)V",
            label="ResourceDetectorFragment hide tv_more",
        )
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Lcn/m;->l:Lcom/noober/background/view/BLTextView;\s+if-eqz v0, :cond_3\s+)iget-boolean v1, p0, Lcom/transsion/moviedetail/fragment/ResourceDetectorFragment;->n:Z[\s\S]*?invoke-virtual \{v0, v1\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>const/16 v1, 0x8\n\n    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V",
            label="ResourceDetectorFragment hide tvLanguage strip",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/fragment/ResourceDetectorFragment.smali",
        _transform_rd_fragment,
        verbose=verbose,
        tag="ResourceDetectorFragment layout",
    ):
        count += 1

    # Hide episode selector bar (and All button) for movies, track episode switches for Watchlist, and close child dialogs on Back first
    def _transform_stream_detail_v2(s: str) -> str:
        s = _sub_regex(
            s,
            r"(\.method [^\n]+\n[\s\S]*?invoke-static \{p0, v0, v1, v8\}, Lcom/transsion/videodetail/StreamDetailFragment;->t2\(Lcom/transsion/videodetail/StreamDetailFragment;IILjava/lang/Object;\)V\s+:goto_0\s+)(invoke-virtual \{v2\}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->isNoSource\(\)Z)",
            r"\g<1>invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n    move-result-object v0\n\n    iget-object v1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    invoke-static {v0, v1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->syncEpisodeStripVisibility(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;)V\n\n    \g<2>",
            label="StreamDetailFragment syncEpisodeStripVisibility",
        )
        s = _sub_regex(
            s,
            r"(\.method public static final synthetic M0\(Lcom/transsion/videodetail/StreamDetailFragment;Lcom/transsion/videodetail/bean/VideoDetailMediaSource;\)V\s+\.locals \d+\s+)",
            r"\g<1>invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->onEpisodeChanged(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V\n\n    ",
            label="StreamDetailFragment M0 onEpisodeChanged",
        )
        s = _sub_regex(
            s,
            r"(\.method public R\(Lkotlin/jvm/functions/Function0;\)V\s+\.locals \d+\s+iput-object p1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->A:Lkotlin/jvm/functions/Function0;\s+)(return-void)",
            r"\g<1>invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncBackForChildCallback(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V\n\n    \g<2>",
            label="StreamDetailFragment R syncBackForChildCallback",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
        _transform_stream_detail_v2,
        verbose=verbose,
        tag="StreamDetailFragment episode/watchlist/back",
    ):
        count += 1

    def _transform_movie_detail_v2(s: str) -> str:
        s = _sub_regex(
            s,
            r"(sget v2, Lcom/transsion/moviedetail/R\$id;->resourceDetectorGroup:I\s+invoke-virtual \{v1, v2, v0\}, Landroidx/fragment/app/w;->s\(ILandroidx/fragment/app/Fragment;\)Landroidx/fragment/app/w;\s+:goto_0\s+invoke-virtual \{v1\}, Landroidx/fragment/app/w;->j\(\)I\s+)(return-void)",
            r"\g<1>invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n    move-result-object v0\n\n    iget-object v1, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    const/4 v2, 0x0\n\n    invoke-static {v0, v1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->syncEpisodeStripVisibility(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;)V\n\n    \g<2>",
            label="MovieDetailFragment syncEpisodeStripVisibility",
        )
        s = _sub_regex(
            s,
            r"(\.method public R\(Lkotlin/jvm/functions/Function0;\)V\s+\.locals \d+\s+iput-object p1, p0, Lcom/transsion/moviedetail/fragment/MovieDetailFragment;->A:Lkotlin/jvm/functions/Function0;\s+)(return-void)",
            r"\g<1>invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncBackForChildCallback(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V\n\n    \g<2>",
            label="MovieDetailFragment R syncBackForChildCallback",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/fragment/MovieDetailFragment.smali",
        _transform_movie_detail_v2,
        verbose=verbose,
        tag="MovieDetailFragment episode/back",
    ):
        count += 1

    for cb_rel, cb_cls in (
        (
            "smali_classes7/com/transsion/videodetail/StreamDetailFragment$c.smali",
            "Lcom/transsion/videodetail/StreamDetailFragment$c;",
        ),
        (
            "smali_classes6/com/transsion/moviedetail/fragment/MovieDetailFragment$c.smali",
            "Lcom/transsion/moviedetail/fragment/MovieDetailFragment$c;",
        ),
    ):
        frag_t = "Lcom/transsion/videodetail/StreamDetailFragment;" if "StreamDetail" in cb_rel else "Lcom/transsion/moviedetail/fragment/MovieDetailFragment;"
        if _patch_file(
            root,
            cb_rel,
            lambda s, c=cb_cls, f=frag_t: _sub_regex(
                s,
                r"(\.method public handleOnBackPressed\(\)V\s+\.locals 2\s+)",
                rf"\g<1>iget-object v0, p0, {c}->a:{f}\n\n    invoke-static {{v0}}, Lapp/patches/ui/JioPlayerUiV2Helper;->dismissOpenChildDialogOrOverlay(Landroidx/fragment/app/Fragment;)Z\n\n    move-result v1\n\n    if-eqz v1, :cond_no_v2_dlg\n\n    return-void\n\n    :cond_no_v2_dlg\n",
                label=f"{c} dismiss dialog/overlay first",
            ),
            verbose=verbose,
            tag="Back closes Language/Season/Settings first",
        ):
            count += 1

    return count


def _patch_for_you_feed(root: Path, verbose: bool) -> int:
    count = 0

    # 1. Detail fragment root XMLs: lock fl_player 16:9 ratio, pin subjectDetailLayout, collapse ONLY episode bar
    def _transform_detail_root(s: str) -> str:
        # Prevent vertical expansion when controls fadeIn + allow boundary seekbar thumb to overlap border cleanly
        s = _sub_regex(
            s,
            r'(<androidx\.constraintlayout\.widget\.ConstraintLayout(?: android:background="@color/bg_01")? android:layout_width="match_parent" android:layout_height="match_parent")',
            r'\1 android:clipChildren="false" android:clipToPadding="false"',
            label="detail root clipChildren false",
        )
        s = re.sub(
            r'<FrameLayout android:id="@id/fl_player"[^>]*/>',
            '<FrameLayout android:id="@id/fl_player" android:clipChildren="false" android:clipToPadding="false" android:elevation="2.0dp" android:layout_width="match_parent" android:layout_height="0.0dp" app:layout_constraintDimensionRatio="h,16:9" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/v_top_space" />',
            s,
        )
        s = _sub_regex(
            s,
            r'(<View android:id="@id/v_top_space")',
            r'\1 android:elevation="3.0dp"',
            label="v_top_space elevation above scrolled content",
        )
        s = _sub_regex(
            s,
            r'(<androidx\.appcompat\.widget\.AppCompatImageView android:id="@id/ivBack")',
            r'\1 android:elevation="4.0dp"',
            label="ivBack elevation above player",
        )
        # Pin flPremiumGroup + subjectDetailLayout + resourceDetectorGroup (Episode Switcher) directly below fl_player
        # so Title + Watchlist/Download/All/Language AND Episode Switcher NEVER scroll away, while ONLY
        # Watchlist/Download/All/Language collapses smoothly when scrolling ForYou (and add a dock-style bottom divider).
        s = _sub_regex(
            s,
            r'<androidx\.coordinatorlayout\.widget\.CoordinatorLayout[^>]*android:id="@id/cdl"[^>]*>\s*'
            r'<com\.google\.android\.material\.appbar\.AppBarLayout[^>]*android:id="@id/appBar"[^>]*>\s*'
            r'<com\.google\.android\.material\.appbar\.CollapsingToolbarLayout[^>]*android:id="@id/toolbar_layout"[^>]*>\s*'
            r'<androidx\.constraintlayout\.widget\.ConstraintLayout[^>]*>\s*'
            r'<com\.tn\.lib\.view\.MemberGuideBannerView[^>]*android:id="@id/flPremiumGroup"[^>]*/>\s*'
            r'<FrameLayout[^>]*android:id="@id/subjectDetailLayout"[^>]*/>\s*'
            r'<FrameLayout[^>]*android:id="@id/resourceDetectorGroup"[^>]*/>',
            '<com.tn.lib.view.MemberGuideBannerView android:id="@id/flPremiumGroup" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="wrap_content" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/fl_player" />\n'
            '    <FrameLayout android:id="@id/subjectDetailLayout" android:background="@color/bg_01" android:elevation="2.0dp" android:layout_width="match_parent" android:layout_height="wrap_content" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/flPremiumGroup" />\n'
            '    <FrameLayout android:id="@id/resourceDetectorGroup" android:background="@color/bg_01" android:elevation="2.0dp" android:layout_width="match_parent" android:layout_height="wrap_content" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/subjectDetailLayout" />\n'
            '    <View android:background="@drawable/bg_header_bottom_divider" android:elevation="3.0dp" android:layout_width="match_parent" android:layout_height="1.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/resourceDetectorGroup" />\n'
            '    <androidx.coordinatorlayout.widget.CoordinatorLayout android:id="@id/cdl" android:background="@color/bg_01" android:clipChildren="true" android:clipToPadding="true" android:layout_width="match_parent" android:layout_height="0.0dp" android:layout_marginTop="1.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintTop_toBottomOf="@id/resourceDetectorGroup">\n'
            '        <com.google.android.material.appbar.AppBarLayout android:orientation="vertical" android:id="@id/appBar" android:background="@color/bg_01" android:clipChildren="true" android:clipToPadding="true" android:layout_width="match_parent" android:layout_height="wrap_content" app:elevation="0.0dp" app:liftOnScroll="false">\n'
            '            <com.google.android.material.appbar.CollapsingToolbarLayout android:id="@id/toolbar_layout" android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content" app:contentScrim="@color/transparent">\n'
            '                <androidx.constraintlayout.widget.ConstraintLayout android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content">\n'
            '                    <View android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />',
            label="pin header and episode strip with bottom divider",
        )
        s = s.replace(
            'app:layout_constraintTop_toBottomOf="@id/resourceDetectorGroup" />\n    <androidx.coordinatorlayout.widget.CoordinatorLayout',
            'app:layout_constraintTop_toBottomOf="@id/resourceDetectorGroup" />\n    <androidx.coordinatorlayout.widget.CoordinatorLayout',
        )
        s = _sub_regex(
            s,
            r'(<FrameLayout android:id="@id/game_container"[^>]*?)app:layout_constraintTop_toBottomOf="@id/resourceDetectorGroup"',
            r'\1app:layout_constraintTop_toTopOf="parent"',
            label="game_container top constraint after moving resourceDetectorGroup",
        )
        s = _sub_regex(
            s,
            r'(<FrameLayout android:id="@id/fl_full_player_container")',
            r'\1 android:elevation="10.0dp"',
            label="fl_full_player_container elevation above all portrait views",
        )
        s = _sub_regex(
            s,
            r'(<FrameLayout android:id="@id/fl_bottom_dialog_container")',
            r'\1 android:elevation="8.0dp"',
            label="fl_bottom_dialog_container above pinned header",
        )
        # Hide bottom-left corner gradient decoration
        s = re.sub(
            r'<View android:background="@mipmap/img_bottom_angle_gradient_bg"[^>]*/>',
            '<View android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintLeft_toLeftOf="parent" />',
            s,
        )
        # Hide MagicIndicator + tv_post + divider bar
        s = _sub_regex(
            s,
            r'<LinearLayout android:orientation="horizontal" android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="38\.0dp">\s*<net\.lucode\.hackware\.magicindicator\.MagicIndicator[\s\S]*?/>\s*<com\.transsion\.baseui\.widget\.GradientTextView[\s\S]*?/>\s*</LinearLayout>\s*<View android:background="@color/line_01" android:layout_width="match_parent" android:layout_height="1\.0dp" />',
            '<LinearLayout android:orientation="horizontal" android:visibility="gone" android:layout_width="match_parent" android:layout_height="0.0dp">\n                <net.lucode.hackware.magicindicator.MagicIndicator android:id="@id/magic_indicator" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" android:layout_weight="1.0" />\n                <com.transsion.baseui.widget.GradientTextView android:id="@id/tv_post" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />\n            </LinearLayout>',
            label="hide tab header",
        )
        # Permanently collapse floating golden DownloadView & activity_tip bubble
        s = re.sub(
            r'<com\.tn\.lib\.view\.bubbleview\.BubbleTextView[^>]*android:id="@id/activity_tip"[^>]*/>',
            '<com.tn.lib.view.bubbleview.BubbleTextView android:id="@id/activity_tip" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toTopOf="@id/btn_download" app:layout_constraintStart_toStartOf="parent" />',
            s,
        )
        s = re.sub(
            r'<com\.transsnet\.downloader\.widget\.DownloadView[^>]*android:id="@id/btn_download"[^>]*/>',
            '<com.transsnet.downloader.widget.DownloadView android:id="@id/btn_download" android:visibility="gone" android:clickable="false" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" />',
            s,
        )
        return s

    for rel in (
        "res/layout/fragment_video_detail.xml",
        "res/layout/fragment_movie_detail_v2_layout.xml",
    ):
        if _patch_file(
            root,
            rel,
            _transform_detail_root,
            verbose=verbose,
            tag="Detail root scroll & download removal",
        ):
            count += 1

    # Ensure StreamDetailFragment never unhides btn_download programmatically
    def _hide_stream_btn_download(s: str) -> str:
        s = _sub_regex(
            s,
            r"(iget-object v0, v0, Ljx/i;->d:Lcom/transsnet/downloader/widget/DownloadView;\s+if-eqz v0, :cond_0\s+)invoke-virtual \{v0, p1\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>const/16 p1, 0x8\n\n    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V",
            label="StreamDetail btn_download GONE 1",
        )
        s = re.sub(
            r"(iget-object v0, v0, Ljx/i;->d:Lcom/transsnet/downloader/widget/DownloadView;[\s\S]*?)invoke-virtual \{v0, v4\}, Landroid/view/View;->setVisibility\(I\)V",
            r"\g<1>const/16 v4, 0x8\n\n    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V",
            s,
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
        _hide_stream_btn_download,
        verbose=verbose,
        tag="Hide StreamDetail btn_download",
    ):
        count += 1

    # 2. Restyle movie_detail_item_for_you.xml into single-column bordered card
    if _patch_file(
        root,
        "res/layout/movie_detail_item_for_you.xml",
        lambda _s: MOVIE_DETAIL_FOR_YOU_ITEM_XML,
        verbose=verbose,
        tag="ForYou card XML",
    ):
        count += 1

    # 3. Always use single-column card layout and populate stills/meta/subtitle/Play button
    def _transform_for_you_provider(s: str) -> str:
        s = _sub_regex(
            s,
            r"(\.method public m\(\)I\s+\.locals \d+\s+)[\s\S]*?(return v0\s+\.end method)",
            r"\g<1>sget v0, Lcom/transsion/moviedetail/R$layout;->movie_detail_item_for_you:I\n\n    \g<2>",
            label="ForYouSubjectProvider.m()",
        )
        s = _sub_regex(
            s,
            r"(sget v0, Lcom/transsion/moviedetail/R\$id;->tv_for_you_corner:I)",
            "iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n    invoke-static {v0, p2}, Lapp/patches/ui/VideoPlayerUiHelper;->bindForYouCard(Landroid/view/View;Lcom/transsion/moviedetailapi/bean/Subject;)V\n\n    \\1",
            label="ForYouSubjectProvider.bindForYouCard",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/adapter/ForYouSubjectProvider.smali",
        _transform_for_you_provider,
        verbose=verbose,
        tag="ForYouSubjectProvider",
    ):
        count += 1

    # 4. Lock ViewPager2 to 1 tab (ForYou only, no Comments)
    if _patch_file(
        root,
        "smali_classes7/tn/e$d.smali",
        lambda s: _replace_method(
            s,
            ".method public getItemCount()I",
            ".method public getItemCount()I\n    .locals 1\n\n    const/4 v0, 0x1\n\n    return v0\n.end method",
        ),
        verbose=verbose,
        tag="ViewPager2 1 tab",
    ):
        count += 1

    # 5. Restore MovieDetailViewModel.fetchRec (t)
    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/viewmodel/MovieDetailViewModel.smali",
        lambda s: _replace_method(
            s,
            ".method public final t(Ljava/lang/String;Ljava/lang/Integer;IZ)V",
            MOVIE_DETAIL_VIEWMODEL_T_SMALI,
        ),
        verbose=verbose,
        tag="Restore MovieDetailViewModel.t",
    ):
        count += 1

    # 6. Restore ForYouFragment.lazyLoadData(), lock span count (z0) to 1, and attach 2-stage action bar scroll collapse
    def _transform_for_you_frag(s: str) -> str:
        s = _replace_method(s, ".method private final lazyLoadData()V", FOR_YOU_LAZY_LOAD_SMALI)
        s = _replace_method(s, ".method private final z0()I", FOR_YOU_Z0_SMALI)
        s = _sub_regex(
            s,
            r"(\.method public initListener\(\)V\s+\.locals \d+\s+invoke-direct \{p0\}, Lcom/transsion/moviedetail/fragment/ForYouFragment;->initExposureHelper\(\)V\s+)(return-void)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->attachFeedScroll(Ljava/lang/Object;)V\n\n    \g<2>",
            label="ForYouFragment initListener attachFeedScroll",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/fragment/ForYouFragment.smali",
        _transform_for_you_frag,
        verbose=verbose,
        tag="Restore ForYouFragment 1-column",
    ):
        count += 1

    # Remove horizontal ItemDecoration spacing on ForYou feed so cards span full screen width
    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/fragment/ForYouFragment$d.smali",
        lambda s: _sub_regex(
            s,
            r"const/4 p2, 0x4(\s+invoke-static \{p2\}, Ldk/a;->b\(I\)I\s+move-result p3)",
            r"const/4 p2, 0x0\g<1>",
            label="ForYouFragment$d zero horizontal inset",
        ),
        verbose=verbose,
        tag="ForYouFragment$d full-width cards",
    ):
        count += 1

    # 7. Restore Ltn/e setup in MovieDetailFragment & StreamDetailFragment (ViewPager2 visible, indicator GONE)
    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/fragment/MovieDetailFragment.smali",
        lambda s: _replace_method(s, ".method private final f1()V", MOVIE_DETAIL_F1_SMALI),
        verbose=verbose,
        tag="MovieDetailFragment ForYou setup",
    ):
        count += 1

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
        lambda s: _replace_method(s, ".method private final u1()V", STREAM_DETAIL_U1_SMALI),
        verbose=verbose,
        tag="StreamDetailFragment ForYou setup",
    ):
        count += 1

    return count


def apply_hook(decompiled_dir: str | Path, app_profile, verbose: bool = False) -> bool:
    """Apply the complete custom video player & detail screen redesign."""
    root = Path(decompiled_dir)
    if verbose:
        print("  [*] Applying modern_video_player_redesign hook...")

    total_changes = 0
    total_changes += _patch_player_overlay(root, verbose)
    total_changes += _patch_header_metadata(root, verbose)
    total_changes += _patch_action_bar(root, verbose)
    total_changes += _patch_episode_strip(root, verbose)
    total_changes += _patch_for_you_feed(root, verbose)

    if verbose:
        print(f"  [OK] modern_video_player_redesign applied across {total_changes} file edits")
    return total_changes > 0
