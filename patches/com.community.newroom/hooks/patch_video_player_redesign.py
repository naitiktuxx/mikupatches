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
    <androidx.appcompat.widget.AppCompatImageView android:id="@id/iv_back" android:padding="10.0dp" android:visibility="visible" android:layout_width="44.0dp" android:layout_height="44.0dp" android:layout_marginTop="10.0dp" android:src="@mipmap/icon_white_back" android:scaleType="centerInside" android:layout_marginStart="12.0dp" app:layout_constraintStart_toEndOf="@id/v_space_start" app:layout_constraintTop_toTopOf="parent" />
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
    <View android:tag="v_player_controls_dim" android:background="#4A000000" android:visibility="visible" android:clickable="false" android:focusable="false" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintEnd_toEndOf="@id/middle_guideline" app:layout_constraintStart_toStartOf="@id/middle_guideline" app:layout_constraintTop_toTopOf="@id/middle_guideline" />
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
    <LinearLayout android:orientation="horizontal" android:gravity="center_vertical" android:id="@id/ll_middle_bottom_controller" android:clipChildren="false" android:clipToPadding="false" android:layout_width="0.0dp" android:layout_height="20.0dp" android:layout_marginBottom="4.0dp" app:layout_constraintBottom_toBottomOf="@id/middle_guideline" app:layout_constraintEnd_toEndOf="@id/middle_guideline" app:layout_constraintStart_toStartOf="@id/middle_guideline">
        <com.tn.lib.view.SecondariesSeekBar android:id="@id/seek_bar_middle" android:layout_gravity="center_vertical" android:background="@color/transparent" android:layout_width="0.0dp" android:layout_height="20.0dp" android:layout_weight="1.0" android:maxHeight="2.5dp" android:minHeight="2.5dp" android:paddingStart="0.0dp" android:paddingEnd="0.0dp" android:layout_marginStart="14.0dp" android:layout_marginEnd="8.0dp" app:ssb_bar_center_color="#FFE50914" app:ssb_bar_end_color="#FFE50914" app:ssb_bar_start_color="#FFE50914" app:ssb_bg_color="#4DFFFFFF" app:ssb_secondaries_color="#FFFACC15" app:ssb_thumb_color="@color/white" app:ssb_thumb_size="12.0dp" />
        <TextView android:textSize="12.0sp" android:textColor="@color/white" android:layout_gravity="center_vertical" android:gravity="end|center_vertical" android:id="@id/tv_middle_time" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="00:00" android:includeFontPadding="false" android:shadowColor="@color/cl31_50_p" android:shadowDy="1.0" android:shadowRadius="2.0" android:layout_marginEnd="10.0dp" style="@style/style_regular_text" />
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
    <View android:tag="v_player_controls_dim" android:background="#4A000000" android:visibility="gone" android:clickable="false" android:focusable="false" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <View android:id="@id/land_gradient_top" android:background="@drawable/long_vod_shape_player_top_bg" android:layout_width="match_parent" android:layout_height="96.0dp" app:layout_constraintTop_toTopOf="parent" />
    <View android:id="@id/land_gradient_bottom" android:background="@drawable/long_vod_shape_player_bottom_bg" android:layout_width="match_parent" android:layout_height="120.0dp" app:layout_constraintBottom_toBottomOf="parent" />
    <androidx.constraintlayout.widget.ConstraintLayout android:id="@id/cl_bottom_control" android:layout_width="0.0dp" android:layout_height="wrap_content" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toStartOf="@id/v_land_space_end" app:layout_constraintStart_toEndOf="@id/v_land_space_start">
        <TextView android:id="@id/tv_land_cur_time" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" />
        <com.tn.lib.view.SecondariesSeekBar android:id="@id/seek_bar_land" android:background="@color/transparent" android:layout_width="0.0dp" android:layout_height="24.0dp" android:maxHeight="3.0dp" android:minHeight="3.0dp" android:layout_marginStart="18.0dp" android:layout_marginEnd="12.0dp" app:layout_constraintBottom_toBottomOf="@id/tv_land_total_time" app:layout_constraintEnd_toStartOf="@id/tv_land_total_time" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="@id/tv_land_total_time" app:ssb_bar_center_color="#FFE50914" app:ssb_bar_end_color="#FFE50914" app:ssb_bar_start_color="#FFE50914" app:ssb_bg_color="#4DFFFFFF" app:ssb_secondaries_color="#FFFACC15" app:ssb_thumb_color="@color/white" app:ssb_thumb_size="14.0dp" />
        <TextView android:textSize="13.5sp" android:textColor="@color/white" android:gravity="end|center_vertical" android:id="@id/tv_land_total_time" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="00:00" android:includeFontPadding="false" android:layout_marginBottom="8.0dp" android:shadowColor="@color/black_50" android:shadowDy="1.0" android:shadowRadius="2.0" android:layout_marginEnd="18.0dp" app:layout_constraintBottom_toTopOf="@id/ll_play_scale" app:layout_constraintEnd_toEndOf="parent" style="@style/style_regular_text" />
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
<androidx.constraintlayout.widget.ConstraintLayout android:background="@color/bg_01" android:paddingBottom="12.0dp" android:layout_width="match_parent" android:layout_height="wrap_content"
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
    <View android:id="@id/v_detail_hot_zone" android:background="@null" android:clickable="true" android:focusable="true" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/ll_score" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="@id/tvMovieTitle" />
    <FrameLayout android:id="@id/extension_container" android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="12.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/ll_score" />
</androidx.constraintlayout.widget.ConstraintLayout>
"""

HEADER_EXTENSION_XML = """<?xml version="1.0" encoding="utf-8"?>
<HorizontalScrollView android:background="@color/bg_01" android:scrollbars="none" android:overScrollMode="never" android:layout_width="match_parent" android:layout_height="wrap_content" android:fillViewport="true"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <LinearLayout android:background="@color/bg_01" android:orientation="horizontal" android:gravity="center_vertical" android:paddingTop="0.0dp" android:paddingBottom="0.0dp" android:layout_width="match_parent" android:layout_height="wrap_content">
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
<androidx.constraintlayout.widget.ConstraintLayout android:paddingBottom="12.0dp" android:layout_width="match_parent" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvTitle" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvInfo" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvName" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:visibility="gone" android:id="@id/innerIcon" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <com.noober.background.view.BLTextView android:id="@id/tv_more" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.recyclerview.widget.RecyclerView android:id="@id/resourceRv" android:layout_width="0.0dp" android:layout_height="44.0dp" android:layout_marginTop="0.0dp" android:layout_marginStart="12.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <com.transsion.baseui.widget.shimmer.ShimmerLinearLayout android:tag="miku_episode_skeleton" android:background="@color/bg_01" android:orientation="horizontal" android:visibility="visible" android:layout_width="0.0dp" android:layout_height="44.0dp" android:layout_marginStart="12.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="@id/resourceRv" app:shimmer_auto_start="true" app:shimmer_base_alpha="1.0" app:shimmer_duration="950" app:shimmer_highlight_alpha="0.52" app:shimmer_highlight_color="@color/bg_01" app:shimmer_repeat_count="-1" app:shimmer_repeat_delay="220" app:shimmer_width_ratio="0.38">
        <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
        <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
        <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
        <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
        <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
        <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
    </com.transsion.baseui.widget.shimmer.ShimmerLinearLayout>
    <LinearLayout android:orientation="horizontal" android:id="@id/llLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/resourceRv">
        <com.noober.background.view.BLTextView android:id="@id/tvLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
        <com.noober.background.view.BLTextView android:id="@id/iv_seasons" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
    </LinearLayout>
</androidx.constraintlayout.widget.ConstraintLayout>
"""

FRAGMENT_RESOURCE_DETECTOR_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout android:paddingBottom="12.0dp" android:layout_width="match_parent" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvTitle" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvInfo" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatTextView android:visibility="gone" android:id="@id/innerTvName" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.appcompat.widget.AppCompatImageView android:visibility="gone" android:id="@id/innerIcon" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <com.noober.background.view.BLTextView android:id="@id/tv_more" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <androidx.recyclerview.widget.RecyclerView android:id="@id/resourceRv" android:layout_width="0.0dp" android:layout_height="44.0dp" android:layout_marginTop="0.0dp" android:layout_marginStart="12.0dp" android:layout_marginEnd="12.0dp" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />
    <LinearLayout android:orientation="horizontal" android:id="@id/llLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/resourceRv">
        <com.noober.background.view.BLTextView android:id="@id/tvLanguage" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
        <com.noober.background.view.BLTextView android:id="@id/iv_seasons" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" />
    </LinearLayout>
    <com.transsion.moviedetail.view.WatchModeTipsView android:id="@id/modeTipsLayout" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toBottomOf="@id/llLanguage" />
    <FrameLayout android:id="@id/lf_loading" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="@id/resourceRv" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="@id/resourceRv">
        <ProgressBar android:layout_gravity="center" android:id="@id/load_view" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" android:indeterminateTint="@color/brand" />
        <com.transsion.baseui.widget.shimmer.ShimmerLinearLayout android:tag="miku_episode_skeleton" android:background="@color/bg_01" android:orientation="horizontal" android:layout_width="match_parent" android:layout_height="44.0dp" android:layout_marginStart="12.0dp" app:shimmer_auto_start="true" app:shimmer_base_alpha="1.0" app:shimmer_duration="950" app:shimmer_highlight_alpha="0.52" app:shimmer_highlight_color="@color/bg_01" app:shimmer_repeat_count="-1" app:shimmer_repeat_delay="220" app:shimmer_width_ratio="0.38">
            <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
            <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
            <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
            <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
            <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
            <com.noober.background.view.BLView android:tag="miku_skel_episode|10" android:layout_width="50.0dp" android:layout_height="44.0dp" android:layout_marginEnd="8.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04" />
        </com.transsion.baseui.widget.shimmer.ShimmerLinearLayout>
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
<com.noober.background.view.BLConstraintLayout android:id="@id/itemRoot" android:layout_width="50.0dp" android:layout_height="44.0dp" app:bl_corners_radius="10.0dp" app:bl_solid_color="@color/module_04"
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
<androidx.cardview.widget.CardView android:id="@id/item" android:layout_width="match_parent" android:layout_height="wrap_content" android:foreground="@drawable/bg_home_feed_card_border" android:layout_marginStart="2.0dp" android:layout_marginEnd="2.0dp" app:cardBackgroundColor="@color/miku_card_bg" app:cardCornerRadius="10.0dp" app:cardElevation="0.0dp"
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
        android:pathData="M9.0,3.4 V5.8 M3.8,5.8 H14.2 M11.5,5.8 C10.6,10.2 8.3,14.0 4.4,17.0 M6.7,9.4 L11.3,14.3 M11.8,20.6 L16.0,10.4 L20.2,20.6 M13.2,17.2 H18.8" />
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

    # Style tv_center_progress & tvPressSpeed (2x badge) as floating pills matching the new app UI; keep clPlayer unclipped
    def _transform_player_root_xml(s: str) -> str:
        s = _sub_regex(
            s,
            r'(<androidx\.constraintlayout\.widget\.ConstraintLayout android:id="@id/clPlayer")',
            r'\1 android:clipChildren="false" android:clipToPadding="false"',
            label="clPlayer clipChildren false",
        )
        s = _sub_regex(
            s,
            r'<androidx\.appcompat\.widget\.AppCompatTextView[^>]*android:id="@id/tv_center_progress"[^>]*/>',
            '<androidx.appcompat.widget.AppCompatTextView android:textSize="14.0sp" android:textStyle="bold" android:textColor="@color/white" android:id="@id/tv_center_progress" android:background="@drawable/bg_timeline_preview_pill" android:paddingLeft="14.0dp" android:paddingTop="7.0dp" android:paddingRight="14.0dp" android:paddingBottom="7.0dp" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginBottom="32.0dp" android:includeFontPadding="false" android:elevation="6.0dp" app:layout_constraintBottom_toBottomOf="@id/guideline" app:layout_constraintEnd_toEndOf="@id/guideline" app:layout_constraintStart_toStartOf="@id/guideline" />',
            label="tv_center_progress pill styling",
        )
        return _sub_regex(
            s,
            r'<androidx\.appcompat\.widget\.AppCompatTextView[^>]*android:id="@id/tvPressSpeed"[^>]*/>',
            '<androidx.appcompat.widget.AppCompatTextView android:textSize="@dimen/sp_14" android:textStyle="bold" android:textColor="@color/text_01" android:gravity="center" android:id="@id/tvPressSpeed" android:background="@drawable/bg_timeline_preview_pill" android:paddingLeft="@dimen/dp_12" android:paddingRight="@dimen/dp_12" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="28.0dp" android:layout_marginTop="32.0dp" android:text="2x" android:includeFontPadding="false" android:drawablePadding="@dimen/dp_4" android:drawableEnd="@drawable/ic_quick_speed" android:paddingHorizontal="@dimen/dp_12" android:elevation="6.0dp" app:drawableTint="@color/text_01" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />',
            label="tvPressSpeed bordered pill styling",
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
        s = re.sub(
            r"(:cond_5\s+if-eqz p1, :cond_6[\s\S]*?)invoke-virtual \{p1, v1\}, Landroid/view/View;->setVisibility\(I\)V([\s\S]*?:cond_6\s+if-eqz p2, :cond_7)",
            r"\g<1>const/4 v1, 0x4\n\n    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V\n\n    const/16 v1, 0x8\g<2>",
            s,
        )
        s = re.sub(
            r"(if-eqz p3, :cond_2[\s\S]*?)invoke-virtual \{p1, v1\}, Landroid/view/View;->setVisibility\(I\)V([\s\S]*?:cond_2\s+if-eqz p2, :cond_7)",
            r"\g<1>const/4 v1, 0x4\n\n    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V\n\n    const/16 v1, 0x8\g<2>",
            s,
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
                rf"\g<1>iget-object v0, p0, {ot}->a:{ft}\n\n    invoke-virtual {{v0}}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n    move-result-object v0\n\n    check-cast v0, {bc}\n\n    if-eqz v0, :cond_skip_d_back\n\n    iget-object v0, v0, {bc}->l:Landroidx/appcompat/widget/AppCompatImageView;\n\n    if-eqz v0, :cond_skip_d_back\n\n    const/16 v1, 0x8\n\n    invoke-virtual {{v0, v1}}, Landroid/view/View;->setVisibility(I)V\n\n    :cond_skip_d_back\n",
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

    # Touch-and-hold on seekbar shows scrub preview; releasing seekbar triggers red loading & clean Play/Pause restore
    def _transform_seek_listener(s: str) -> str:
        s = _sub_regex(
            s,
            r"(\.method public a\(Lcom/tn/lib/view/SecondariesSeekBar;\)V[\s\S]*?invoke-static \{p1, v0, v1, v2\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$updateSeekbar\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;ZJ\)V)",
            r"\g<1>\n\n    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$f;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n    iget-object v1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$f;->b:Lkotlin/jvm/internal/Ref$LongRef;\n\n    iget-wide v1, v1, Lkotlin/jvm/internal/Ref$LongRef;->element:J\n\n    invoke-static {p1, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->onSeekReleased(Landroid/view/View;J)V",
            label="SeekBar onStopTrackingTouch loading spinner + Play/Pause restore",
        )
        s = _sub_regex(
            s,
            r"(\.method public b\(Lcom/tn/lib/view/SecondariesSeekBar;JZ\)V[\s\S]*?if-eqz p4, :cond_3\s+)",
            r"\g<1>iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$f;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->onSeekScrubbing(Landroid/view/View;)V\n\n    ",
            label="SeekBar onProgressChanged onSeekScrubbing",
        )
        s = _sub_regex(
            s,
            r"(\.method public c\(Lcom/tn/lib/view/SecondariesSeekBar;\)V[\s\S]*?)(return-void\s+\.end method)",
            r"\g<1>iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$f;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->onSeekScrubbing(Landroid/view/View;)V\n\n    invoke-virtual {p1}, Lcom/tn/lib/view/SecondariesSeekBar;->getProgress()J\n\n    move-result-wide v1\n\n    const/4 p1, 0x1\n\n    invoke-static {v0, p1, v1, v2}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$updateSeekbar(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;ZJ)V\n\n    \g<2>",
            label="SeekBar onStartTrackingTouch preview",
        )
        return s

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
            r"(const-string v0, \"ivMiddlePause\"[\s\S]*?if-eqz v0, :cond_fade_in_mid_pause\s+)const/16 v0, 0x8(\s+invoke-virtual \{p1, v0\}, Landroid/view/View;->setVisibility\(I\)V)",
            r"\g<1>const/4 v0, 0x4\g<2>",
            s,
        )
        s = re.sub(
            r"(iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->w:Z\s+if-eqz v0, :(?:cond_center_play_anim|cond_mid_play_anim|cond_center_pause_anim|cond_mid_pause_anim)\s+)const/16 v0, 0x8",
            r"\g<1>const/4 v0, 0x4",
            s,
        )
        # 7b. Block Play/Pause from EVER becoming visible during any unified/stall/seek/fetch loading state
        s = s.replace(
            "iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->w:Z\n\n    if-eqz v0, :",
            "invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isPlayPauseBlockedByLoading(Landroid/view/View;)Z\n\n    move-result v0\n\n    if-eqz v0, :",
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
            r"\g<1>move v0, v4\n\n    invoke-static {p1, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeVisibility(Landroid/view/View;I)V\n\n    iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->D:Z\n\n    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncOnlineNextEpisodeState(Landroid/view/View;Z)V",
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
        # Keep unified layout_top_tool iv_back ALWAYS VISIBLE (auto-hides with toolbar in BOTH MIDDLE and LAND) & hide fragment ivBack
        s = _sub_regex(
            s,
            r"(const-string v1, \"ivBack\"\s+if-ne v0, v2, :cond_3\s+)iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->B0:Z\s+if-eqz v0, :cond_2\s+goto :goto_2\s+:cond_2\s+(iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->a:Lho/j;\s+iget-object v0, v0, Lho/j;->j:Lho/i;\s+iget-object v0, v0, Lho/i;->b:Landroidx/appcompat/widget/AppCompatImageView;\s+invoke-static \{v0, v1\}, Lkotlin/jvm/internal/Intrinsics;->g\(Ljava/lang/Object;Ljava/lang/String;\)V\s+)invoke-static \{v0\}, Ljg/c;->h\(Landroid/view/View;\)V(\s+goto :goto_3\s+:cond_3[\s\S]*?:goto_3\s+)(return-void)",
            r"\g<1>\g<2>invoke-static {v0}, Ljg/c;->k(Landroid/view/View;)V\g<3>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot(Landroid/view/View;)V\n\n    \g<4>",
            label="d2 VISIBLE top_tool iv_back in MIDDLE + LAND + syncFragmentBackForRoot",
        )
        s = _sub_regex(
            s,
            r"(const-string v1, \"ivMiddlePause\"\s+invoke-static \{v0, v1\}, Lkotlin/jvm/internal/Intrinsics;->g\(Ljava/lang/Object;Ljava/lang/String;\)V\s+invoke-static \{v0\}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOut\(Landroid/view/View;\)V[\s\S]*?fadeOut\(Landroid/view/View;\)V\s+)(return-void)",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot(Landroid/view/View;)V\n\n    \g<2>",
            label="x0 syncFragmentBackForRoot",
        )
        if "PlayerControlsSyncHelper" not in s:
            s = _sub_regex(
                s,
                r"(\.method private final f2\(Z\)V[\s\S]*?fadeVisibility\(Landroid/view/View;I\)V\s+invoke-static \{p0\}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot\(Landroid/view/View;\)V\s+)(return-void)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V\n\n    \g<2>",
                label="f2 locked kickAutoHide",
            )
            s = _sub_regex(
                s,
                r"(\.method private final f2\(Z\)V[\s\S]*?invoke-static \{p0\}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLandscapeControlsOnShow\(Landroid/view/View;\)V)",
                r"\g<1>\n\n    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V",
                label="f2 normal show kickAutoHide",
            )
            s = _sub_regex(
                s,
                r"(\.method private final x0\(\)V[\s\S]*?invoke-static \{p0\}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot\(Landroid/view/View;\)V\s+)(return-void)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->cancelAutoHide(Ljava/lang/Object;)V\n\n    \g<2>",
                label="x0 cancelAutoHide",
            )
        if "# miku_disable_mobile_data_warning" not in s:
            if ".method private final n2()Z" in s:
                s = _replace_method(
                    s,
                    ".method private final n2()Z",
                    ".method private final n2()Z\n"
                    "    .locals 1\n\n"
                    "    # miku_disable_mobile_data_warning\n"
                    "    const/4 v0, 0x0\n\n"
                    "    return v0\n"
                    ".end method",
                )
            if ".method private final r0()V" in s:
                s = _replace_method(
                    s,
                    ".method private final r0()V",
                    ".method private final r0()V\n"
                    "    .locals 0\n\n"
                    "    # miku_disable_mobile_data_warning\n"
                    "    return-void\n"
                    ".end method",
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

    # Sync Play/Pause icon reliably when native playback state flips & preserve auto-hide on loading end
    def _transform_player_callback(s: str) -> str:
        s = _sub_regex(
            s,
            r"(\.method public onIsPlayingChanged\(Z\)V\s+\.locals \d+\s+)",
            r"\g<1>iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$k;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\n\n    invoke-static {v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->onNativeIsPlayingChanged(Landroid/view/View;Z)V\n\n    ",
            label="onIsPlayingChanged sync Play/Pause icon",
        )
        if "onOnlineLoadingEnded" not in s:
            s = _sub_regex(
                s,
                r"(\.method public onLoadingEnd\(Lao/e;\)V[\s\S]*?iget-object p1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView\$k;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\s+)invoke-static \{p1\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$getHandler\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)Landroid/os/Handler;\s+move-result-object p1\s+const/4 v0, 0x0\s+invoke-virtual \{p1, v0\}, Landroid/os/Handler;->removeCallbacksAndMessages\(Ljava/lang/Object;\)V",
                r"\g<1>invoke-static {p1}, Lapp/patches/ui/PlayerControlsSyncHelper;->onOnlineLoadingEnded(Ljava/lang/Object;)V",
                label="onLoadingEnd preserve auto-hide & sync loading UI",
            )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$k.smali",
        _transform_player_callback,
        verbose=verbose,
        tag="LongVodPlayerView$k Play/Pause state sync",
    ):
        count += 1

    # Unify StreamDetailFragment fetch loading into LongVodPlayerView single spinner (no double spinner / pause overlap)
    def _transform_stream_detail_loading(s: str) -> str:
        if "setStreamFetchLoading" in s:
            return s
        s = _sub_regex(
            s,
            r"(\.method private final e1\(\)V\s+\.locals 3\s+)",
            r"\g<1>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n    "
            r"move-result-object v0\n\n    "
            r"check-cast v0, Ljx/i;\n\n    "
            r"if-eqz v0, :cond_miku_e1_nocont\n\n    "
            r"iget-object v0, v0, Ljx/i;->h:Landroid/widget/FrameLayout;\n\n    "
            r"goto :goto_miku_e1_cont\n\n    "
            r":cond_miku_e1_nocont\n    "
            r"const/4 v0, 0x0\n\n    "
            r":goto_miku_e1_cont\n    "
            r"iget-object v1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->a:Lfo/a;\n\n    "
            r"const/4 v2, 0x0\n\n    "
            r"invoke-static {v1, v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->setStreamFetchLoading(Ljava/lang/Object;Landroid/view/ViewGroup;Z)Z\n\n    ",
            label="StreamDetailFragment e1 clear unified loading",
        )
        s = _sub_regex(
            s,
            r"(\.method private final showLoading\(\)V\s+\.locals 4[\s\S]*?:cond_0\s+)",
            r"\g<1>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n    "
            r"move-result-object v1\n\n    "
            r"check-cast v1, Ljx/i;\n\n    "
            r"if-eqz v1, :cond_miku_show_nocont\n\n    "
            r"iget-object v1, v1, Ljx/i;->h:Landroid/widget/FrameLayout;\n\n    "
            r"goto :goto_miku_show_cont\n\n    "
            r":cond_miku_show_nocont\n    "
            r"const/4 v1, 0x0\n\n    "
            r":goto_miku_show_cont\n    "
            r"iget-object v2, p0, Lcom/transsion/videodetail/StreamDetailFragment;->a:Lfo/a;\n\n    "
            r"const/4 v3, 0x1\n\n    "
            r"invoke-static {v2, v1, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->setStreamFetchLoading(Ljava/lang/Object;Landroid/view/ViewGroup;Z)Z\n\n    "
            r"move-result v1\n\n    "
            r"if-eqz v1, :cond_miku_fallback_loading\n\n    "
            r"return-void\n\n    "
            r":cond_miku_fallback_loading\n    ",
            label="StreamDetailFragment showLoading delegate to unified spinner",
        )
        s = _sub_regex(
            s,
            r"(\.method private final showLoading\(\)V[\s\S]*?:cond_3\s+)(invoke-static \{v0\}, Ljg/c;->k\(Landroid/view/View;\)V)",
            r'\g<1>const-string v1, "miku_fetch_loading"\n\n    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V\n\n    \g<2>',
            label="StreamDetailFragment tag fallback fetch loading view",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
        _transform_stream_detail_loading,
        verbose=verbose,
        tag="StreamDetailFragment unified single spinner",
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

    # Route Brightness & Volume swipe sliders (eo/m.smali) to JioHotstar slim vertical side sliders + disable 200% volume boost & vertical-screen B/V gestures
    def _transform_brightness_volume(s: str) -> str:
        s = _sub_regex(
            s,
            r"(\.method private final E\(ZI\)V\s+\.locals \d+\s+if-gez p2, :cond_0\s+return-void\s+:cond_0\s+)(invoke-direct \{p0\}, Leo/m;->x\(\)Landroid/widget/ImageView;)",
            r"\g<1>iget-object v0, p0, Leo/m;->f:Landroid/view/View;\n\n    iget-object v1, p0, Leo/m;->c:Landroid/view/ViewGroup;\n\n    invoke-static {v0, v1, p1, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->updateBrightnessVolume(Landroid/view/View;Landroid/view/ViewGroup;ZI)V\n\n    const/4 v0, 0x1\n\n    invoke-virtual {p0, v0}, Leo/m;->f(Z)V\n\n    return-void\n\n    \g<2>",
            label="eo/m.E -> vertical brightness/volume slider",
        )
        s = _sub_regex(
            s,
            r"(\.method public (?:final )?f\(Z\)V\s+\.locals \d+\s+)",
            r"\g<1>if-eqz p1, :cond_bv_show_skip\n\n    iget-object v0, p0, Leo/m;->c:Landroid/view/ViewGroup;\n\n    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z\n\n    move-result p1\n\n    :cond_bv_show_skip\n    ",
            label="eo/m.f hide overlay in portrait",
        )
        s = _sub_regex(
            s,
            r"(\.method public (?:final )?f\(Z\)V[\s\S]*?)iget-boolean p1, p0, Leo/m;->o:Z(\s+if-eqz p1, :cond_4)",
            r"\g<1>const/4 p1, 0x0\g<2>",
            label="eo/m.f preserve vertical centering in fullscreen",
        )
        s = _sub_regex(
            s,
            r"(\.method private static final o\(Leo/m;Landroid/view/View;ILandroid/view/KeyEvent;\)Z\s+\.locals \d+\s+invoke-virtual \{p3\}, Landroid/view/KeyEvent;->getAction\(\)I\s+move-result p1\s+const/4 p3, 0x0\s+if-nez p1, :cond_3\s+)",
            r"\g<1>iget-object p1, p0, Leo/m;->c:Landroid/view/ViewGroup;\n\n    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z\n\n    move-result p1\n\n    if-nez p1, :cond_bv_key_land\n\n    return p3\n\n    :cond_bv_key_land\n    ",
            label="eo/m.o let system handle volume keys in portrait",
        )
        s = _replace_method(
            s,
            ".method private final s(II)V",
            ".method private final s(II)V\n"
            "    .locals 0\n\n"
            "    return-void\n"
            ".end method",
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

    # Cap AppVolumeManager max volume at 100% (remove 200% boost)
    def _transform_app_volume_manager(s: str) -> str:
        s = _sub_regex(
            s,
            r"(const/16 v2, )0xc8(\s+sput v2, Leo/c;->c:I)",
            r"\g<1>0x64\g<2>",
            label="eo/c cap max volume at 100%",
        )
        s = _sub_regex(
            s,
            r"(sget v1, Leo/c;->e:I\s+)if-ge v0, v1, :cond_0",
            r"\g<1>if-gt v0, v1, :cond_0",
            label="eo/c sync checkCurVolume up to 100%",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/eo/c.smali",
        _transform_app_volume_manager,
        verbose=verbose,
        tag="Cap volume at 100% (no 200% boost)",
    ):
        count += 1

    # Ensure gesture hosts record ACTION_DOWN screen coordinates & dead zones in onTouch()
    def _transform_gesture_host_touch(s: str, cls_name: str) -> str:
        if "PlayerGestureGuardHelper;->onTouch" in s:
            return s
        return _sub_regex(
            s,
            rf"(\.method private static final n\(L{re.escape(cls_name)};Landroid/view/View;Landroid/view/MotionEvent;\)Z\s+\.locals \d+\s+)",
            r"\g<1>invoke-static {p0, p1, p2}, Lapp/patches/ui/PlayerGestureGuardHelper;->onTouch(Ljava/lang/Object;Landroid/view/View;Landroid/view/MotionEvent;)V\n\n    ",
            label=f"Hook PlayerGestureGuardHelper.onTouch ({cls_name})",
        )

    for rel, cls_name in (
        ("smali_classes7/eo/e.smali", "eo/e"),
        ("smali_classes5/com/transsion/baseui/widget/f.smali", "com/transsion/baseui/widget/f"),
    ):
        if _patch_file(
            root,
            rel,
            lambda s, c=cls_name: _transform_gesture_host_touch(s, c),
            verbose=verbose,
            tag=f"Gesture dead-zone touch hook ({cls_name})",
        ):
            count += 1

    # Gate vertical brightness/volume & horizontal seek gestures with landscape check, system/bar dead zones, and ViewConfiguration touch slop
    def _transform_vertical_bv_gesture_gate(s: str, cls_name: str) -> str:
        if "PlayerGestureGuardHelper" not in s:
            s = _sub_regex(
                s,
                rf"(\.method public onLongPress\(Landroid/view/MotionEvent;\)V\s+\.locals \d+\s+const-string v0, \"e\"\s+invoke-static \{{p1, v0\}}, Lkotlin/jvm/internal/Intrinsics;->h\(Ljava/lang/Object;Ljava/lang/String;\)V\s+)",
                rf"\g<1>iget-object v0, p0, L{cls_name}$c;->b:L{cls_name};\n\n    invoke-static {{v0}}, Lapp/patches/ui/PlayerGestureGuardHelper;->isBlocked(Ljava/lang/Object;)Z\n\n    move-result v0\n\n    if-eqz v0, :cond_allow_lp\n\n    return-void\n\n    :cond_allow_lp\n    ",
                label=f"Guard onLongPress against dead zones ({cls_name}$c)",
            )
            s = _sub_regex(
                s,
                r"(\.method public onScroll\(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF\)Z\s+\.locals )\d+",
                r"\g<1>8",
                label=f"Bump onScroll locals to 8 ({cls_name}$c)",
            )
            s = _sub_regex(
                s,
                rf"(\.method public onScroll\(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF\)Z[\s\S]*?\n\s*:cond_0\s+)[\s\S]*?(if-eqz p3, :cond_4)",
                rf"\g<1>iget-object v0, p0, L{cls_name}$c;->b:L{cls_name};\n\n"
                rf"    move-object v1, p1\n\n"
                rf"    move-object v2, p2\n\n"
                rf"    move v3, p3\n\n"
                rf"    move v4, p4\n\n"
                rf"    invoke-static {{v0}}, L{cls_name};->f(L{cls_name};)Z\n\n"
                rf"    move-result v5\n\n"
                rf"    invoke-static {{v0}}, L{cls_name};->g(L{cls_name};)Z\n\n"
                rf"    move-result v6\n\n"
                rf"    invoke-static {{v0}}, L{cls_name};->h(L{cls_name};)Z\n\n"
                rf"    move-result v7\n\n"
                rf"    invoke-static/range {{v0 .. v7}}, Lapp/patches/ui/PlayerGestureGuardHelper;->evaluateScroll(Ljava/lang/Object;Landroid/view/MotionEvent;Landroid/view/MotionEvent;FFZZZ)I\n\n"
                rf"    move-result v0\n\n"
                rf"    if-eqz v0, :goto_2\n\n"
                rf"    const/4 p4, 0x1\n\n"
                rf"    if-ne v0, p4, :cond_4\n\n"
                rf"    iget-object p3, p0, L{cls_name}$c;->b:L{cls_name};\n\n"
                rf"    invoke-static {{p3, p4}}, L{cls_name};->i(L{cls_name};Z)V\n\n"
                rf"    const/4 p3, 0x1\n\n"
                rf"    \g<2>",
                label=f"Guard onScroll with dead zones and touch slop ({cls_name}$c)",
            )
        return s

    for rel, cls_name in (
        ("smali_classes7/eo/e$c.smali", "eo/e"),
        ("smali_classes5/com/transsion/baseui/widget/f$c.smali", "com/transsion/baseui/widget/f"),
    ):
        if _patch_file(
            root,
            rel,
            lambda s, c=cls_name: _transform_vertical_bv_gesture_gate(s, c),
            verbose=verbose,
            tag=f"Gesture dead-zone & slop guard ({cls_name})",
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
        # Keep extension_container (Watchlist | Download | All | Language) visible on local_video_detail too
        if "SubjectDetailHeaderFragment" in cls_name:
            s = _sub_regex(
                s,
                r"(:cond_1\s+:goto_0\s+invoke-virtual \{p0\}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding\(\)Lg4/a;\s+move-result-object v0\s+check-cast v0, Ljx/h;\s+if-eqz v0, :cond_2\s+iget-object v0, v0, Ljx/h;->b:Landroid/widget/FrameLayout;\s+if-eqz v0, :cond_2\s+invoke-static \{v0\}, Ljg/c;->g\(Landroid/view/View;\)V)",
                r'iget-object v1, p0, Lcom/transsion/videodetail/SubjectDetailHeaderFragment;->f:Ljava/lang/String;\n\n    const-string v2, "local_video_detail"\n\n    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n    move-result v1\n\n    if-nez v1, :cond_2\n\n    \g<1>',
                label="SubjectDetailHeaderFragment.p0 keep local extension visible",
            )
            s = _sub_regex(
                s,
                r"(iget-boolean p1, p0, Lcom/transsion/videodetail/SubjectDetailHeaderFragment;->i:Z\s+if-eqz p1, :cond_24\s+invoke-virtual \{p0\}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding\(\)Lg4/a;\s+move-result-object p1\s+check-cast p1, Ljx/h;\s+if-eqz p1, :cond_25\s+iget-object p1, p1, Ljx/h;->b:Landroid/widget/FrameLayout;\s+if-eqz p1, :cond_25\s+invoke-static \{p1\}, Ljg/c;->g\(Landroid/view/View;\)V\s+goto :goto_8)",
                r'iget-object v0, p0, Lcom/transsion/videodetail/SubjectDetailHeaderFragment;->f:Ljava/lang/String;\n\n    const-string v1, "local_video_detail"\n\n    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n    move-result v0\n\n    if-eqz v0, :cond_check_intercept_ext\n\n    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n    move-result-object p1\n\n    check-cast p1, Ljx/h;\n\n    if-eqz p1, :cond_24\n\n    iget-object p1, p1, Ljx/h;->b:Landroid/widget/FrameLayout;\n\n    if-eqz p1, :cond_24\n\n    invoke-static {p1}, Ljg/c;->k(Landroid/view/View;)V\n\n    goto :cond_24\n\n    :cond_check_intercept_ext\n    \g<1>',
                label="SubjectDetailHeaderFragment.v0 attach HeaderExtensionFragment for local_video_detail",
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
        s = _sub_regex(
            s,
            r"(:cond_12\s+)(invoke-direct \{p0\}, Lcom/transsion/moviedetail/view/HeaderExtensionFragment;->J0\(\))",
            r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->styleLocalActionExtension(Ljava/lang/Object;)V\n\n    \g<2>",
            label="HeaderExtensionFragment x0 styleLocalActionExtension",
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
            r"\g<1>\n\n    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->onHeaderSubjectUpdated(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V\n\n    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->styleLocalActionExtension(Ljava/lang/Object;)V",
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
    # and keep episode skeleton pills visible until episodes populate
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
        if "syncEpisodeFragmentSkeleton" not in s:
            s = _sub_regex(
                s,
                r"(\.method public initView\(Landroid/view/View;Landroid/os/Bundle;\)V[\s\S]*?:cond_b\s+:goto_0\s+)(return-void)",
                r"\g<1>invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n    move-result-object v0\n\n    iget-object v1, p0, Lcom/transsion/videodetail/VideoEpisodeFragment;->d:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    invoke-direct {p0}, Lcom/transsion/videodetail/VideoEpisodeFragment;->s0()Lcom/transsion/videodetail/VideoDetailViewModel;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->z()Landroidx/lifecycle/LiveData;\n\n    move-result-object v3\n\n    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n    move-result-object v3\n\n    invoke-virtual {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->s()Landroidx/lifecycle/LiveData;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n    move-result-object v2\n\n    invoke-static {v0, v1, v3, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->syncEpisodeFragmentSkeleton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n\n    \g<2>",
                label="VideoEpisodeFragment initView syncEpisodeFragmentSkeleton",
            )
            s = _sub_regex(
                s,
                r"(\.method private static final v0\(Lcom/transsion/videodetail/VideoEpisodeFragment;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\)Lkotlin/Unit;\s+\.locals )1(\s+[\s\S]*?invoke-direct \{p0, v0\}, Lcom/transsion/videodetail/VideoEpisodeFragment;->C0\(Z\)V\s+)(sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;)",
                r"\g<1>4\g<2>invoke-direct {p0}, Lcom/transsion/videodetail/VideoEpisodeFragment;->s0()Lcom/transsion/videodetail/VideoDetailViewModel;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->s()Landroidx/lifecycle/LiveData;\n\n    move-result-object v0\n\n    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n    move-result-object v0\n\n    check-cast v0, Ljava/util/List;\n\n    if-eqz v0, :cond_ep_skel_sync\n\n    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z\n\n    move-result v1\n\n    if-nez v1, :cond_ep_skel_sync\n\n    iget-object v1, p0, Lcom/transsion/videodetail/VideoEpisodeFragment;->c:Lcom/transsion/videodetail/adapter/b;\n\n    if-eqz v1, :cond_ep_skel_sync\n\n    invoke-virtual {v1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I\n\n    move-result v1\n\n    if-nez v1, :cond_ep_skel_sync\n\n    invoke-direct {p0, v0}, Lcom/transsion/videodetail/VideoEpisodeFragment;->S0(Ljava/util/List;)V\n\n    :cond_ep_skel_sync\n    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n    move-result-object v1\n\n    invoke-virtual {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->z()Landroidx/lifecycle/LiveData;\n\n    move-result-object v3\n\n    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n    move-result-object v3\n\n    iget-object v2, p0, Lcom/transsion/videodetail/VideoEpisodeFragment;->d:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    invoke-static {v1, v2, v3, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncEpisodeFragmentSkeleton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n\n    \g<3>",
                label="VideoEpisodeFragment v0 syncEpisodeFragmentSkeleton",
            )
            s = _sub_regex(
                s,
                r"(\.method private final S0\(Ljava/util/List;\)V[\s\S]*?:goto_6\s+)(return-void)",
                r"\g<1>invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n    move-result-object v0\n\n    iget-object v1, p0, Lcom/transsion/videodetail/VideoEpisodeFragment;->d:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    invoke-direct {p0}, Lcom/transsion/videodetail/VideoEpisodeFragment;->s0()Lcom/transsion/videodetail/VideoDetailViewModel;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->z()Landroidx/lifecycle/LiveData;\n\n    move-result-object v3\n\n    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n    move-result-object v3\n\n    invoke-virtual {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->s()Landroidx/lifecycle/LiveData;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;\n\n    move-result-object v2\n\n    invoke-static {v0, v1, v3, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->syncEpisodeFragmentSkeleton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n\n    \g<2>",
                label="VideoEpisodeFragment S0 syncEpisodeFragmentSkeleton",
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
        if "sizeEpisodeSkeletonPills" not in s:
            s = _sub_regex(
                s,
                r"(\.method private final showLoading\(\)V[\s\S]*?invoke-static \{v0\}, Ljg/c;->k\(Landroid/view/View;\)V\s+)",
                r"\g<1>invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->sizeEpisodeSkeletonPills(Landroid/view/View;)V\n\n    ",
                label="ResourceDetectorFragment showLoading sizeEpisodeSkeletonPills",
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

    # Force uniform Miku styling on all episode pills (strip MovieBox Premium golden override)
    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/adapter/b.smali",
        lambda s: _sub_regex(
            s,
            r"(:goto_13\s+)if-eqz v1, :cond_1d",
            r"\g<1>goto :cond_1d",
            label="b.smali uniform episode pill color",
        ),
        verbose=verbose,
        tag="Uniform episode pill color",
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
        if "syncPendingEpisodeSkeleton" not in s:
            s = _sub_regex(
                s,
                r"(\.method private final u2\(\)V[\s\S]*?check-cast v2, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\s+)if-eqz v2, :cond_5(\s+iget-object v3, p0, Lcom/transsion/videodetail/StreamDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;\s+if-nez v3, :cond_0\s+goto/16 :goto_1\s+:cond_0\s+)",
                r"\g<1>if-eqz v2, :cond_pending_ep_skel\g<2>invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n    move-result-object v4\n\n    invoke-static {v4}, Lapp/patches/ui/PlayerV2FixesHelper;->removePendingEpisodeSkeleton(Landroid/view/View;)V\n\n    ",
                label="StreamDetailFragment u2 pending skeleton remove",
            )
            s = _sub_regex(
                s,
                r"(\.method private final u2\(\)V[\s\S]*?)(:cond_5\s+:goto_1\s+return-void)",
                r"\g<1>:cond_pending_ep_skel\n    iget-object v3, p0, Lcom/transsion/videodetail/StreamDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    if-eqz v3, :cond_5\n\n    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->syncPendingEpisodeSkeleton(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V\n\n    \g<2>",
                label="StreamDetailFragment u2 pending skeleton show",
            )
            s = _sub_regex(
                s,
                r"(\.method private static final I1\(Lcom/transsion/videodetail/StreamDetailFragment;Lcom/transsion/moviedetailapi/bean/DubsInfo;\)Lkotlin/Unit;[\s\S]*?const/4 p1, 0x0\s+)(iput-object p1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;)",
                r"\g<1>iget-object v0, p0, Lcom/transsion/videodetail/StreamDetailFragment;->c:Lcom/transsion/moviedetailapi/bean/Subject;\n\n    if-eqz v0, :cond_no_dub_ep_skel\n\n    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncPendingEpisodeSkeleton(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V\n\n    :cond_no_dub_ep_skel\n    \g<2>",
                label="StreamDetailFragment I1 dub switch episode skeleton",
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

    # Batch Room DB download lookup in VideoDetailViewModel$fetchEpisodeMediaList$1
    # so episodes populate immediately instead of waiting on N sequential SQLite queries.
    def _transform_fetch_episode_media_list(s: str) -> str:
        if "PlayerV2FixesHelper;->buildEpisodeMediaList" in s:
            return s
        return _replace_method(
            s,
            ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;",
            ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;\n"
            "    .locals 5\n\n"
            "    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->f()Ljava/lang/Object;\n\n"
            "    move-result-object v0\n\n"
            "    iget v1, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->label:I\n\n"
            "    const/4 v2, 0x1\n\n"
            "    if-eqz v1, :cond_1\n\n"
            "    if-ne v1, v2, :cond_0\n\n"
            "    invoke-static {p1}, Lkotlin/ResultKt;->b(Ljava/lang/Object;)V\n\n"
            "    goto :goto_0\n\n"
            "    :cond_0\n"
            "    new-instance p1, Ljava/lang/IllegalStateException;\n\n"
            '    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"\n\n'
            "    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V\n\n"
            "    throw p1\n\n"
            "    :cond_1\n"
            "    invoke-static {p1}, Lkotlin/ResultKt;->b(Ljava/lang/Object;)V\n\n"
            "    iget-object p1, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->$seasons:Ljava/util/List;\n\n"
            "    if-eqz p1, :cond_2\n\n"
            "    sget-object p1, Lcom/transsnet/downloader/manager/p;->a:Lcom/transsnet/downloader/manager/p$a;\n\n"
            "    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-virtual {p1, v1}, Lcom/transsnet/downloader/manager/p$a;->a(Landroid/content/Context;)Lcom/transsnet/downloader/manager/g;\n\n"
            "    move-result-object p1\n\n"
            "    iget-object v1, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->$subjectId:Ljava/lang/String;\n\n"
            "    iput v2, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->label:I\n\n"
            "    invoke-interface {p1, v1, p0}, Lcom/transsnet/downloader/manager/g;->f(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;\n\n"
            "    move-result-object p1\n\n"
            "    if-ne p1, v0, :cond_3\n\n"
            "    return-object v0\n\n"
            "    :cond_2\n"
            "    const/4 p1, 0x0\n\n"
            "    :goto_0\n"
            "    :cond_3\n"
            "    check-cast p1, Ljava/util/List;\n\n"
            "    iget-object v0, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->$seasons:Ljava/util/List;\n\n"
            "    const/4 v1, 0x0\n\n"
            "    if-eqz v0, :cond_4\n\n"
            "    iget-object v2, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->$subjectId:Ljava/lang/String;\n\n"
            "    invoke-static {v2, v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->buildEpisodeMediaList(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/util/List;\n\n"
            "    move-result-object v1\n\n"
            "    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->buildEpisodeTabMap(Ljava/util/List;Ljava/util/List;)Ljava/util/Map;\n\n"
            "    move-result-object v2\n\n"
            "    if-eqz v2, :cond_4\n\n"
            "    iget-object v3, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->this$0:Lcom/transsion/videodetail/VideoDetailViewModel;\n\n"
            "    invoke-static {v3}, Lcom/transsion/videodetail/VideoDetailViewModel;->g(Lcom/transsion/videodetail/VideoDetailViewModel;)Landroidx/lifecycle/b0;\n\n"
            "    move-result-object v3\n\n"
            "    invoke-virtual {v3, v2}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V\n\n"
            "    :cond_4\n"
            "    iget-object v2, p0, Lcom/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1;->this$0:Lcom/transsion/videodetail/VideoDetailViewModel;\n\n"
            "    invoke-static {v2}, Lcom/transsion/videodetail/VideoDetailViewModel;->f(Lcom/transsion/videodetail/VideoDetailViewModel;)Landroidx/lifecycle/b0;\n\n"
            "    move-result-object v2\n\n"
            "    invoke-virtual {v2, v1}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V\n\n"
            "    sget-object p1, Lkotlin/Unit;->a:Lkotlin/Unit;\n\n"
            "    return-object p1\n"
            ".end method",
        )

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/VideoDetailViewModel$fetchEpisodeMediaList$1.smali",
        _transform_fetch_episode_media_list,
        verbose=verbose,
        tag="VideoDetailViewModel batch download lookup",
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
        s = re.sub(
            r'<View android:id="@id/v_player_bottom_space"[^>]*/>',
            '<View android:id="@id/v_player_bottom_space" android:visibility="gone" android:layout_width="0.0dp" android:layout_height="0.0dp" app:layout_constraintTop_toTopOf="parent" />',
            s,
        )
        s = _sub_regex(
            s,
            r'(<androidx\.appcompat\.widget\.AppCompatImageView android:id="@id/ivBack")',
            r'\1 android:visibility="gone" android:elevation="4.0dp"',
            label="ivBack visibility gone in detail root",
        )
        # Pin flPremiumGroup + subjectDetailLayout directly below fl_player in root ConstraintLayout
        # so Title + Watchlist/Download/All/Language NEVER disappear on feed scroll, while
        # resourceDetectorGroup (Episode Switcher) inside CollapsingToolbarLayout slides away smoothly
        # and returns immediately on scroll up (independent of ForYou list scroll offset).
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
            '    <androidx.coordinatorlayout.widget.CoordinatorLayout android:id="@id/cdl" android:background="@color/bg_01" android:clipChildren="true" android:clipToPadding="true" android:layout_width="match_parent" android:layout_height="0.0dp" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintTop_toBottomOf="@id/subjectDetailLayout">\n'
            '        <com.google.android.material.appbar.AppBarLayout android:orientation="vertical" android:id="@id/appBar" android:background="@color/bg_01" android:clipChildren="true" android:clipToPadding="true" android:layout_width="match_parent" android:layout_height="wrap_content" app:elevation="0.0dp" app:liftOnScroll="false">\n'
            '            <com.google.android.material.appbar.CollapsingToolbarLayout android:id="@id/toolbar_layout" android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content" app:contentScrim="@color/transparent" app:layout_scrollFlags="scroll|enterAlways|snap">\n'
            '                <androidx.constraintlayout.widget.ConstraintLayout android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content">\n'
            '                    <FrameLayout android:id="@id/resourceDetectorGroup" android:background="@color/bg_01" android:layout_width="match_parent" android:layout_height="wrap_content" app:layout_constraintEnd_toEndOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintTop_toTopOf="parent" />',
            label="pin header and collapse ONLY episode strip",
        )
        s = _sub_regex(
            s,
            r'</com\.google\.android\.material\.appbar\.CollapsingToolbarLayout>',
            '</com.google.android.material.appbar.CollapsingToolbarLayout>\n            <View android:background="@drawable/bg_header_bottom_divider" android:layout_width="match_parent" android:layout_height="1.0dp" />',
            label="header bottom divider below collapsible episode strip",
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
    #    and align skeleton loading view below status bar without back arrow
    def _transform_movie_detail_frag(s: str) -> str:
        s = _replace_method(s, ".method private final f1()V", MOVIE_DETAIL_F1_SMALI)
        s = _sub_regex(
            s,
            r"(\.method public getLoadingView\(\)Landroid/view/View;[\s\S]*?)(return-object v0\s+\.end method)",
            r"\g<1>invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setupSkeletonLoadingView(Landroid/view/View;)V\n\n    \g<2>",
            label="MovieDetailFragment getLoadingView skeleton align",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/moviedetail/fragment/MovieDetailFragment.smali",
        _transform_movie_detail_frag,
        verbose=verbose,
        tag="MovieDetailFragment ForYou + skeleton",
    ):
        count += 1

    def _transform_stream_detail_frag(s: str) -> str:
        s = _replace_method(s, ".method private final u1()V", STREAM_DETAIL_U1_SMALI)
        s = _sub_regex(
            s,
            r"(\.method public getLoadingView\(\)Landroid/view/View;[\s\S]*?)(return-object v0\s+\.end method)",
            r"\g<1>invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setupSkeletonLoadingView(Landroid/view/View;)V\n\n    \g<2>",
            label="StreamDetailFragment getLoadingView skeleton align",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
        _transform_stream_detail_frag,
        verbose=verbose,
        tag="StreamDetailFragment ForYou + skeleton",
    ):
        count += 1

    return count


def _patch_download_ui_redesign(root: Path, verbose: bool = False) -> int:
    count = 0

    # 1. Fix episode selection tick disappearing bug + dim/mark already-downloaded unable rows
    def _transform_dl_adapter_g(s: str) -> str:
        s = s.replace(
            "sget p2, Lcom/transsnet/downloader/R$mipmap;->p_v2_ic_download_group_selected:I",
            "sget p2, Lcom/transsnet/downloader/R$drawable;->ic_download_group_selected:I",
        )
        if "0x3ee66666" not in s:
            s = _sub_regex(
                s,
                r"(?P<prefix>invoke-virtual \{p2\}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable\(\)Z\s+"
                r"move-result v2\s+const/4 v3, 0x0\s+if-eqz v2, (?P<cond>:cond_[A-Za-z0-9_]+)\s+"
                r"sget v2, Lcom/transsnet/downloader/R\$drawable;->selector_download_group_check:I\s+"
                r"invoke-virtual \{v0, v2\}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource\(I\)V\s+"
                r"iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView\$b0;->itemView:Landroid/view/View;\s+)"
                r"invoke-virtual \{v2, v3\}, Landroid/view/View;->setClickable\(Z\)V\s+"
                r"(?P<mid>invoke-virtual \{v0, v3\}, Landroid/view/View;->setSelected\(Z\)V\s+"
                r"invoke-virtual \{v0, v3\}, Landroid/view/View;->setEnabled\(Z\)V\s+"
                r"goto :goto_[A-Za-z0-9_]+\s+"
                r"(?P=cond))\s+invoke-virtual \{v0, v1\}, Landroid/view/View;->setEnabled\(Z\)V",
                r"\g<prefix>const/4 v4, 0x0\n\n    "
                r"invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n    "
                r"invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V\n\n    "
                r"const v4, 0x3ee66666    # 0.45f\n\n    "
                r"invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V\n\n    "
                r"\g<mid>\n\n    "
                r"iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n    "
                r"const/high16 v4, 0x3f800000    # 1.0f\n\n    "
                r"invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V\n\n    "
                r"invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V",
                label="DownloadGroupAdapter dim & disable already-downloaded items",
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/adapter/g.smali",
        _transform_dl_adapter_g,
        verbose=verbose,
        tag="Fix download episode checkbox tick drawable",
    ):
        count += 1

    # 2. Redesign "Resources Detector" -> "Fetching your download" (no raw URL, no green Lottie, animated crimson download emblem)
    def _transform_analysing_frag(s: str) -> str:
        if "styleDownloadAnalyzingView" not in s:
            s = _sub_regex(
                s,
                r"new-instance v1, Ljava/lang/StringBuilder;\s+invoke-direct \{v1\}, Ljava/lang/StringBuilder;-><init>\(\)V\s+sget v2, Lcom/transsnet/downloader/R\$string;->download_analyzing:I[\s\S]*?invoke-virtual \{v0, v1\}, Landroid/widget/TextView;->setText\(Ljava/lang/CharSequence;\)V",
                'const-string v1, "Fetching your requested video from the server..."\n\n    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V',
                label="DownloadReDetectorAnalysingFragment a1 hide raw URL",
            )
            s = _sub_regex(
                s,
                r"(\.method private final i1\(\)V[\s\S]*?invoke-virtual \{v0\}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation\(\)V\s+:cond_1\s+)",
                r"\g<1>invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n    move-result-object v0\n\n    check-cast v0, Lpy/y;\n\n    if-eqz v0, :cond_emblem_done\n\n    invoke-virtual {v0}, Lpy/y;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n    move-result-object v0\n\n    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->styleDownloadAnalyzingView(Landroid/view/View;)V\n\n    :cond_emblem_done\n    ",
                label="DownloadReDetectorAnalysingFragment i1 attach CrimsonDownloadEmblemView",
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorAnalysingFragment.smali",
        _transform_analysing_frag,
        verbose=verbose,
        tag="DownloadReDetectorAnalysingFragment redesign",
    ):
        count += 1

    def _transform_bottom_analyze_frag(s: str) -> str:
        if "styleDownloadAnalyzingView" not in s:
            s = _sub_regex(
                s,
                r"sget v1, Lcom/transsnet/downloader/R\$string;->download_analyzing:I\s+invoke-virtual \{p0, v1\}, Landroidx/fragment/app/Fragment;->getString\(I\)Ljava/lang/String;[\s\S]*?invoke-virtual \{v0, v1\}, Landroid/widget/TextView;->setText\(Ljava/lang/CharSequence;\)V",
                'const-string v1, "Fetching your requested video from the server..."\n\n    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V',
                label="DownloadBottomAnalyzeFragment M0 hide raw URL",
            )
            s = _sub_regex(
                s,
                r"(\.method private final V0\(\)V\s+\.locals \d+\s+)",
                r"\g<1>iget-object v0, p0, Lcom/transsnet/downloader/fragment/DownloadBottomAnalyzeFragment;->c:Lpy/y;\n\n    if-eqz v0, :cond_emblem_btm\n\n    invoke-virtual {v0}, Lpy/y;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n    move-result-object v0\n\n    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->styleDownloadAnalyzingView(Landroid/view/View;)V\n\n    :cond_emblem_btm\n    ",
                label="DownloadBottomAnalyzeFragment V0 attach CrimsonDownloadEmblemView",
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/fragment/DownloadBottomAnalyzeFragment.smali",
        _transform_bottom_analyze_frag,
        verbose=verbose,
        tag="DownloadBottomAnalyzeFragment redesign",
    ):
        count += 1

    # 3. Update strings.xml across all values*/ locales cleanly
    string_replacements = {
        "str_download_dialog_title": "Fetching your download",
        "resource_detector": "Fetching your download",
        "resources_detector": "Fetching your download",
        "download_analyzing": "Fetching your requested video from the server...",
        "analysing_from": "Fetching stream",
        "long_vod_analysing_from": "Fetching stream",
        "str_downloading_tips": "Play instantly while it saves offline in the background.",
        "str_downloading_tips_new": "Play instantly while it saves offline in the background.",
        "download_play_guide": "Start watching right away while it downloads in the background",
        "movie_detail_favorite_open_toast": "Added to watchlist",
        "movie_detail_favorite_cancel_toast": "Removed from watchlist",
    }
    string_replacements_hi = {
        "str_download_dialog_title": "आपका डाउनलोड प्राप्त किया जा रहा है",
        "resource_detector": "आपका डाउनलोड प्राप्त किया जा रहा है",
        "resources_detector": "आपका डाउनलोड प्राप्त किया जा रहा है",
        "download_analyzing": "सर्वर से आपका अनुरोधित वीडियो प्राप्त किया जा रहा है...",
        "analysing_from": "स्ट्रीम प्राप्त की जा रही है",
        "long_vod_analysing_from": "स्ट्रीम प्राप्त की जा रही है",
        "str_downloading_tips": "बैकग्राउंड में ऑफ़लाइन सहेजे जाने के दौरान तुरंत चलाएं।",
        "str_downloading_tips_new": "बैकग्राउंड में ऑफ़लाइन सहेजे जाने के दौरान तुरंत चलाएं।",
        "download_play_guide": "जब यह बैकग्राउंड में डाउनलोड हो रहा हो तब तुरंत देखना शुरू करें",
        "movie_detail_favorite_open_toast": "वॉचलिस्ट में जोड़ा गया",
        "movie_detail_favorite_cancel_toast": "वॉचलिस्ट से हटाया गया",
    }
    res_dir = root / "res"
    if res_dir.exists():
        for spath in res_dir.rglob("strings.xml"):
            if "values" in spath.parent.name:
                txt = spath.read_text(encoding="utf-8")
                orig = txt
                locale_map = (
                    string_replacements_hi
                    if spath.parent.name == "values-hi"
                    else string_replacements
                )
                for key, new_val in locale_map.items():
                    txt = re.sub(
                        rf'(<string\s+name="{re.escape(key)}"[^>]*>)(.*?)(</string>)',
                        lambda m, v=new_val: f"{m.group(1)}{v}{m.group(3)}",
                        txt,
                    )
                if txt != orig:
                    spath.write_text(txt, encoding="utf-8")
                    count += 1

    # 4. Remove "All episodes >" button from the per-series downloaded episodes list
    def _transform_download_vm_all_ep(s: str) -> str:
        return _sub_regex(
            s,
            r"\.method private final p0\(Ljava/util/List;\)V\s+\.locals \d+[\s\S]*?\.end method",
            ".method private final p0(Ljava/util/List;)V\n    .locals 0\n\n    return-void\n.end method",
            label="DownloadViewModel p0 suppress All episodes button",
        )

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/viewmodel/DownloadViewModel.smali",
        _transform_download_vm_all_ep,
        verbose=verbose,
        tag="DownloadViewModel remove All episodes button",
    ):
        count += 1

    # 5. Ensure downloaded item "Save" / "Play" button text is crisp white on crimson bg_btn_save_new
    def _transform_download_save_text_color(s: str) -> str:
        if "invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextColor(I)V" in s:
            return s
        return _sub_regex(
            s,
            r"(sget v4, Lcom/transsnet/downloader/R\$id;->tv_btn:I\s+"
            r"invoke-virtual \{v1, v4\}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView\(I\)Landroid/view/View;\s+"
            r"move-result-object v4\s+"
            r"move-object v8, v4\s+"
            r"check-cast v8, Landroid/widget/TextView;\s+)",
            r"\g<1>const/4 v4, -0x1\n\n    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextColor(I)V\n\n    ",
            label="ly/f tv_btn white text color",
        )

    if _patch_file(
        root,
        "smali_classes7/ly/f.smali",
        _transform_download_save_text_color,
        verbose=verbose,
        tag="Download Save button white text color",
    ):
        count += 1

    # 4. Restyle All Episodes sheet to match Language sheet (horizontal Season tabs + clean flat chrome)
    def _transform_all_episodes_frag(s: str) -> str:
        if "switchSeasonFromTab" not in s:
            s = s.replace(
                ".method private final G0(I)V",
                ".method public final switchSeasonFromTab(I)V\n"
                "    .locals 0\n\n"
                "    invoke-direct {p0, p1}, Lcom/transsion/videodetail/VideoDetailAllEpisodesFragment;->G0(I)V\n\n"
                "    invoke-direct {p0}, Lcom/transsion/videodetail/VideoDetailAllEpisodesFragment;->K0()V\n\n"
                "    return-void\n"
                ".end method\n\n"
                ".method private final G0(I)V",
                1,
            )
            s = _sub_regex(
                s,
                r"(\.method private static final E0\(Lcom/transsion/videodetail/VideoDetailAllEpisodesFragment;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;\)Lkotlin/Unit;[\s\S]*?invoke-direct \{p0\}, Lcom/transsion/videodetail/VideoDetailAllEpisodesFragment;->K0\(\)V\s+)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->setupAllEpisodesSheet(Ljava/lang/Object;)V\n\n    ",
                label="VideoDetailAllEpisodesFragment E0 setupAllEpisodesSheet",
            )
            s = _sub_regex(
                s,
                r"(\.method public initViewData\(\)V[\s\S]*?invoke-virtual \{v0, p0, v2\}, Landroidx/lifecycle/LiveData;->j\(Landroidx/lifecycle/u;Landroidx/lifecycle/c0;\)V\s+)(return-void)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->setupAllEpisodesSheet(Ljava/lang/Object;)V\n\n    \g<2>",
                label="VideoDetailAllEpisodesFragment initViewData setupAllEpisodesSheet",
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/VideoDetailAllEpisodesFragment.smali",
        _transform_all_episodes_frag,
        verbose=verbose,
        tag="All Episodes sheet Language-style tabs",
    ):
        count += 1

    # 4b. Fix DownloadUtil.A so missing saved resolution falls back cleanly & respects maxEp
    def _transform_download_util(s: str) -> str:
        if ".method public final A(Ljava/util/List;II)Lkotlin/Pair;" not in s:
            return s
        return _replace_method(
            s,
            ".method public final A(Ljava/util/List;II)Lkotlin/Pair;",
            ".method public final A(Ljava/util/List;II)Lkotlin/Pair;\n"
            "    .locals 11\n\n"
            '    const-string v0, "seasons"\n\n'
            "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    check-cast p1, Ljava/lang/Iterable;\n\n"
            "    new-instance v0, Lcom/transsnet/downloader/util/DownloadUtil$initGetPositions$$inlined$sortedBy$1;\n\n"
            "    invoke-direct {v0}, Lcom/transsnet/downloader/util/DownloadUtil$initGetPositions$$inlined$sortedBy$1;-><init>()V\n\n"
            "    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->I0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;\n\n"
            "    move-result-object p1\n\n"
            "    check-cast p1, Ljava/lang/Iterable;\n\n"
            "    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;\n\n"
            "    move-result-object p1\n\n"
            "    const/4 v0, 0x0\n\n"
            "    move v1, v0\n\n"
            "    :cond_0\n"
            "    :goto_0\n"
            "    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z\n\n"
            "    move-result v2\n\n"
            "    const/4 v3, 0x1\n\n"
            "    if-eqz v2, :cond_a\n\n"
            "    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    check-cast v2, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;\n\n"
            "    const/4 v6, 0x0\n\n"
            "    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getResolutions()Ljava/util/List;\n\n"
            "    move-result-object v7\n\n"
            "    if-eqz p3, :cond_fallback_max\n\n"
            "    if-eqz v7, :cond_fallback_max\n\n"
            "    move-object v4, v7\n\n"
            "    check-cast v4, Ljava/lang/Iterable;\n\n"
            "    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;\n\n"
            "    move-result-object v4\n\n"
            "    :cond_7\n"
            "    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z\n\n"
            "    move-result v5\n\n"
            "    if-eqz v5, :cond_fallback_max\n\n"
            "    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;\n\n"
            "    move-result-object v5\n\n"
            "    move-object v8, v5\n\n"
            "    check-cast v8, Lcom/transsion/moviedetailapi/bean/ResolutionItem;\n\n"
            "    invoke-virtual {v8}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getResolution()I\n\n"
            "    move-result v8\n\n"
            "    if-ne v8, p3, :cond_7\n\n"
            "    move-object v6, v5\n\n"
            "    check-cast v6, Lcom/transsion/moviedetailapi/bean/ResolutionItem;\n\n"
            "    :cond_fallback_max\n"
            "    if-nez v6, :cond_use_item\n\n"
            "    if-eqz v7, :cond_use_item\n\n"
            "    check-cast v7, Ljava/lang/Iterable;\n\n"
            "    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;\n\n"
            "    move-result-object v4\n\n"
            "    const/4 v8, -0x1\n\n"
            "    :cond_max_loop\n"
            "    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z\n\n"
            "    move-result v5\n\n"
            "    if-eqz v5, :cond_use_item\n\n"
            "    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;\n\n"
            "    move-result-object v5\n\n"
            "    check-cast v5, Lcom/transsion/moviedetailapi/bean/ResolutionItem;\n\n"
            "    invoke-virtual {v5}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getEpNum()I\n\n"
            "    move-result v9\n\n"
            "    if-le v9, v8, :cond_max_loop\n\n"
            "    move-object v6, v5\n\n"
            "    move v8, v9\n\n"
            "    goto :cond_max_loop\n\n"
            "    :cond_use_item\n"
            "    const/4 v4, 0x0\n\n"
            "    if-eqz v6, :cond_check_maxep\n\n"
            "    invoke-virtual {v6}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getEpNum()I\n\n"
            "    move-result v4\n\n"
            "    :cond_check_maxep\n"
            "    if-gtz v4, :cond_ep_ready\n\n"
            "    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getMaxEp()I\n\n"
            "    move-result v4\n\n"
            "    :cond_ep_ready\n"
            "    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getSe()I\n\n"
            "    move-result v3\n\n"
            "    if-ge v3, p2, :cond_9\n\n"
            "    add-int/2addr v0, v4\n\n"
            "    :cond_9\n"
            "    if-gt v3, p2, :cond_0\n\n"
            "    add-int/2addr v1, v4\n\n"
            "    goto/16 :goto_0\n\n"
            "    :cond_a\n"
            "    add-int/lit8 v0, v0, 0x1\n\n"
            "    if-ge v1, v0, :cond_b\n\n"
            "    move v1, v0\n\n"
            "    :cond_b\n"
            "    new-instance p1, Lkotlin/Pair;\n\n"
            "    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object p2\n\n"
            "    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
            "    move-result-object p3\n\n"
            "    invoke-direct {p1, p2, p3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V\n\n"
            "    return-object p1\n"
            ".end method",
        )

    if _patch_file(
        root,
        "smali/com/transsnet/downloader/util/DownloadUtil.smali",
        _transform_download_util,
        verbose=verbose,
        tag="DownloadUtil fix dub resolution fallback and maxEp count",
    ):
        count += 1

    # 5. Keep Download resolution bar as original 4-col grid below Language/Season pills,
    #    with horizontal single-row episode range tabs & overlay-animated sub-menus
    def _transform_download_seasons(s: str) -> str:
        s = s.replace(
            "com/tn/lib/widget/R$color;->gray_dark_00",
            "com/tn/lib/widget/R$color;->bg_01",
        )
        if ":cond_content_lp_done" not in s and "iget-boolean v3, p0, Lcom/transsnet/downloader/dialog/DownloadSeasonsSelectFragment;->n:Z" in s:
            s = _sub_regex(
                s,
                r"iget-boolean v3, p0, Lcom/transsnet/downloader/dialog/DownloadSeasonsSelectFragment;->n:Z[\s\S]*?:cond_3\s+iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\s+invoke-virtual \{v3\}, Landroid/view/View;->getLayoutParams\(\)Landroid/view/ViewGroup\$LayoutParams;\s+move-result-object v3\s+invoke-virtual \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0\(\)I\s+move-result v4\s+iput v4, v3, Landroid/view/ViewGroup\$LayoutParams;->height:I",
                "iget-object v3, v1, Lpy/j0;->d:Landroid/widget/FrameLayout;\n\n    "
                "const/high16 v4, -0x80000000\n\n    "
                "invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V\n\n    "
                "invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;\n\n    "
                "move-result-object v4\n\n    "
                "if-eqz v4, :cond_scrim_lp_done\n\n    "
                "invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0()I\n\n    "
                "move-result v5\n\n    "
                "iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I\n\n    "
                ":cond_scrim_lp_done\n    "
                "new-instance v4, Lcom/transsnet/downloader/dialog/x;\n\n    "
                "invoke-direct {v4, p0}, Lcom/transsnet/downloader/dialog/x;-><init>(Lcom/transsnet/downloader/dialog/DownloadSeasonsSelectFragment;)V\n\n    "
                "invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n    "
                "iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n    "
                "const/4 v4, 0x1\n\n    "
                "invoke-virtual {v3, v4}, Landroid/view/View;->setClickable(Z)V\n\n    "
                "invoke-virtual {v3, v4}, Landroid/view/View;->setFocusable(Z)V\n\n    "
                "invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;\n\n    "
                "move-result-object v3\n\n    "
                "invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0()I\n\n    "
                "move-result v4\n\n    "
                "mul-int/lit8 v4, v4, 0x3e\n\n    "
                "div-int/lit8 v4, v4, 0x64\n\n    "
                "iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I\n\n    "
                "instance-of v4, v3, Landroid/widget/FrameLayout$LayoutParams;\n\n    "
                "if-eqz v4, :cond_content_lp_done\n\n    "
                "check-cast v3, Landroid/widget/FrameLayout$LayoutParams;\n\n    "
                "const/16 v4, 0x50\n\n    "
                "iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I\n\n    "
                ":cond_content_lp_done\n    "
                "iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n    "
                "invoke-static {v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyBorderedSheetSurface(Landroid/view/View;)V",
                label="DownloadSeasonsSelectFragment overlay scrim & height",
            )
        if "applyBorderedSheetSurface" not in s:
            if "\n    :cond_content_lp_done" in s:
                s = s.replace(
                    "\n    :cond_content_lp_done",
                    "\n    :cond_content_lp_done\n    iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n    invoke-static {v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyBorderedSheetSurface(Landroid/view/View;)V",
                    1,
                )
            elif ":cond_3" in s:
                s = _sub_regex(
                    s,
                    r"(:cond_3\s+iget-object v3, v1, Lpy/j0;->b:Lcom/noober/background/view/BLConstraintLayout;\s+)",
                    r"\g<1>invoke-static {v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyBorderedSheetSurface(Landroid/view/View;)V\n\n    ",
                    label="DownloadSeasonsSelectFragment applyBorderedSheetSurface",
                )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/dialog/DownloadSeasonsSelectFragment.smali",
        _transform_download_seasons,
        verbose=verbose,
        tag="DownloadSeasonsSelectFragment overlay scrim and height",
    ):
        count += 1

    def _transform_download_audio_track(s: str) -> str:
        s = s.replace(
            "com/tn/lib/widget/R$color;->gray_dark_00",
            "com/tn/lib/widget/R$color;->bg_01",
        )
        if ":cond_content_lp_done" not in s and "iget-boolean v1, p0, Lcom/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog;->p:Z" in s:
            s = _sub_regex(
                s,
                r"iget-boolean v1, p0, Lcom/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog;->p:Z[\s\S]*?:cond_0\s+iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\s+invoke-virtual \{v1\}, Landroid/view/View;->getLayoutParams\(\)Landroid/view/ViewGroup\$LayoutParams;\s+move-result-object v1\s+invoke-virtual \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0\(\)I\s+move-result v2\s+iput v2, v1, Landroid/view/ViewGroup\$LayoutParams;->height:I",
                "iget-object v1, v0, Lpy/u;->c:Landroid/widget/FrameLayout;\n\n    "
                "const/high16 v2, -0x80000000\n\n    "
                "invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V\n\n    "
                "invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;\n\n    "
                "move-result-object v2\n\n    "
                "if-eqz v2, :cond_scrim_lp_done\n\n    "
                "invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0()I\n\n    "
                "move-result v3\n\n    "
                "iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I\n\n    "
                ":cond_scrim_lp_done\n    "
                "new-instance v2, Lcom/transsnet/downloader/dialog/c;\n\n    "
                "invoke-direct {v2, p0}, Lcom/transsnet/downloader/dialog/c;-><init>(Lcom/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog;)V\n\n    "
                "invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n    "
                "iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n    "
                "const/4 v2, 0x1\n\n    "
                "invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V\n\n    "
                "invoke-virtual {v1, v2}, Landroid/view/View;->setFocusable(Z)V\n\n    "
                "invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;\n\n    "
                "move-result-object v1\n\n    "
                "invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorBaseFragment;->o0()I\n\n    "
                "move-result v2\n\n    "
                "mul-int/lit8 v2, v2, 0x3e\n\n    "
                "div-int/lit8 v2, v2, 0x64\n\n    "
                "iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I\n\n    "
                "instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;\n\n    "
                "if-eqz v2, :cond_content_lp_done\n\n    "
                "check-cast v1, Landroid/widget/FrameLayout$LayoutParams;\n\n    "
                "const/16 v2, 0x50\n\n    "
                "iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I\n\n    "
                ":cond_content_lp_done\n    "
                "iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n    "
                "invoke-static {v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyBorderedSheetSurface(Landroid/view/View;)V",
                label="DownloadAudioTrackSelectDialog overlay scrim & height",
            )
        if "applyBorderedSheetSurface" not in s:
            if "\n    :cond_content_lp_done" in s:
                s = s.replace(
                    "\n    :cond_content_lp_done",
                    "\n    :cond_content_lp_done\n    iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\n\n    invoke-static {v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyBorderedSheetSurface(Landroid/view/View;)V",
                    1,
                )
            elif ":cond_0" in s:
                s = _sub_regex(
                    s,
                    r"(:cond_0\s+iget-object v1, v0, Lpy/u;->b:Lcom/noober/background/view/BLConstraintLayout;\s+)",
                    r"\g<1>invoke-static {v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyBorderedSheetSurface(Landroid/view/View;)V\n\n    ",
                    label="DownloadAudioTrackSelectDialog applyBorderedSheetSurface",
                )
        if "onCreateAnimation(IZI)" not in s:
            s = s.replace(
                ".method public retryLoadData()V",
                ".method public onCreateAnimation(IZI)Landroid/view/animation/Animation;\n"
                "    .locals 0\n\n"
                "    if-eqz p2, :cond_0\n\n"
                "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;\n\n"
                "    move-result-object p1\n\n"
                "    sget p2, Lcom/transsnet/downloader/R$anim;->enter_bottom_menu:I\n\n"
                "    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;\n\n"
                "    move-result-object p1\n\n"
                "    goto :goto_0\n\n"
                "    :cond_0\n"
                "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;\n\n"
                "    move-result-object p1\n\n"
                "    sget p2, Lcom/transsnet/downloader/R$anim;->exit_bottom_menu:I\n\n"
                "    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;\n\n"
                "    move-result-object p1\n\n"
                "    :goto_0\n"
                "    return-object p1\n"
                ".end method\n\n"
                ".method public retryLoadData()V",
                1,
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/dialog/DownloadAudioTrackSelectDialog.smali",
        _transform_download_audio_track,
        verbose=verbose,
        tag="DownloadAudioTrackSelectDialog overlay animation and surface",
    ):
        count += 1

    def _transform_base_bottom_dialog(s: str) -> str:
        if "applyBottomDialogSurface" in s:
            return s
        return _sub_regex(
            s,
            r"(\.method public onCreateAnimation\(IZI\)Landroid/view/animation/Animation;)",
            ".method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V\n"
            "    .locals 1\n\n"
            '    const-string v0, "view"\n\n'
            "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    invoke-super {p0, p1, p2}, Lcom/transsion/baseui/fragment/PageStatusFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V\n\n"
            "    invoke-static {p1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyBottomDialogSurface(Landroid/view/View;)V\n\n"
            "    return-void\n"
            ".end method\n\n"
            r"\1",
            label="BaseBottomDialogFragment onViewCreated applyBottomDialogSurface",
        )

    if _patch_file(
        root,
        "smali_classes6/com/transsion/play/detail/fragment/BaseBottomDialogFragment.smali",
        _transform_base_bottom_dialog,
        verbose=verbose,
        tag="BaseBottomDialogFragment Language sheet surface",
    ):
        count += 1

    def _transform_download_main_dialog(s: str) -> str:
        s = _sub_regex(
            s,
            r"(iget-boolean v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->p:Z\s+if-eqz v1, :cond_0\s+)const/high16 v1, 0x3f000000",
            r"\g<1>const/4 v1, 0x0",
            label="DownloadReDetectorMainDialog clear dim behind sheet",
        )
        if "setCanceledOnTouchOutside" not in s:
            s = _sub_regex(
                s,
                r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?const/4 v2, 0x0\s+invoke-virtual \{v0, v2\}, Landroid/view/Window;->setBackgroundDrawable\(Landroid/graphics/drawable/Drawable;\)V\s+)(invoke-virtual \{v0, v1\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V\s+:cond_2)",
                r"\g<1>iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I\n\n    or-int/lit8 v2, v2, 0x20\n\n    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I\n\n    \g<2>\n    const/4 v1, 0x0\n\n    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V",
                label="DownloadReDetectorMainDialog keep open and pass through video player taps",
            )
        if "applySheetWindowChrome" not in s:
            s = _sub_regex(
                s,
                r"(\.method public onCreateDialog\(Landroid/os/Bundle;\)Landroid/app/Dialog;[\s\S]*?invoke-virtual \{v0, v1\}, Landroid/view/Window;->setAttributes\(Landroid/view/WindowManager\$LayoutParams;\)V\s+)(\s*:cond_2)",
                r"\g<1>\n    invoke-static {v0}, Lapp/patches/ui/DialogRedesignHelper;->applySheetWindowChrome(Landroid/view/Window;)V\n\g<2>",
                label="DownloadReDetectorMainDialog apply sheet window chrome",
            )
        if ":cond_overlay_check" not in s and "invoke-direct {p0}, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->t0()V" in s:
            s = _sub_regex(
                s,
                r"(invoke-virtual \{p0, v2\}, Landroidx/fragment/app/DialogFragment;->setCancelable\(Z\)V\s+)(invoke-direct \{p0\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->t0\(\)V)",
                r'\g<1>const/16 v1, 0x8\n\n    if-eq p1, v1, :cond_overlay_open\n\n    const/16 v1, 0x9\n\n    if-ne p1, v1, :cond_overlay_check\n\n    :cond_overlay_open\n    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n    move-result-object v1\n\n    const-string v2, "season_list"\n\n    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->k0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;\n\n    move-result-object v2\n\n    if-eqz v2, :cond_rm_aud_on_open\n\n    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n    move-result-object v3\n\n    invoke-virtual {v3, v2}, Landroidx/fragment/app/w;->r(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Landroidx/fragment/app/w;->l()V\n\n    :cond_rm_aud_on_open\n    const-string v2, "audio_track"\n\n    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->k0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;\n\n    move-result-object v2\n\n    if-eqz v2, :cond_add_overlay_now\n\n    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n    move-result-object v3\n\n    invoke-virtual {v3, v2}, Landroidx/fragment/app/w;->r(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Landroidx/fragment/app/w;->l()V\n\n    :cond_add_overlay_now\n    invoke-direct {p0, p1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->s0(I)Landroidx/fragment/app/Fragment;\n\n    move-result-object p1\n\n    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n    move-result-object v1\n\n    sget v2, Lcom/transsnet/downloader/R$id;->fl_container:I\n\n    invoke-virtual {v1, v2, p1, v0}, Landroidx/fragment/app/w;->c(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/w;\n\n    move-result-object p1\n\n    invoke-virtual {p1}, Landroidx/fragment/app/w;->l()V\n\n    return-void\n\n    :cond_overlay_check\n    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;\n\n    move-result-object v1\n\n    const-string v2, "season_list"\n\n    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->k0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;\n\n    move-result-object v2\n\n    const-string v3, "audio_track"\n\n    invoke-virtual {v1, v3}, Landroidx/fragment/app/FragmentManager;->k0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;\n\n    move-result-object v3\n\n    if-nez v2, :cond_close_overlay\n\n    if-eqz v3, :cond_normal_b0\n\n    :cond_close_overlay\n    if-eqz v2, :cond_rm_aud_on_close\n\n    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n    move-result-object v4\n\n    invoke-virtual {v4, v2}, Landroidx/fragment/app/w;->r(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Landroidx/fragment/app/w;->l()V\n\n    :cond_rm_aud_on_close\n    if-eqz v3, :cond_show_base_after_overlay\n\n    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n    move-result-object v2\n\n    invoke-virtual {v2, v3}, Landroidx/fragment/app/w;->r(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;\n\n    move-result-object v2\n\n    invoke-virtual {v2}, Landroidx/fragment/app/w;->l()V\n\n    :cond_show_base_after_overlay\n    iget p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->d:I\n\n    iput p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->e:I\n\n    const/4 v2, 0x7\n\n    if-ne p1, v2, :cond_overlay_tag_ready\n\n    const-string v0, "download_ana_animation"\n\n    :cond_overlay_tag_ready\n    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentManager;->k0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;\n\n    move-result-object v2\n\n    if-eqz v2, :cond_normal_b0_none\n\n    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->isAdded()Z\n\n    move-result v3\n\n    if-eqz v3, :cond_normal_b0_none\n\n    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->isHidden()Z\n\n    move-result v3\n\n    if-eqz v3, :cond_overlay_done\n\n    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;\n\n    move-result-object v1\n\n    invoke-virtual {v1, v2}, Landroidx/fragment/app/w;->y(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;\n\n    move-result-object v1\n\n    invoke-virtual {v1}, Landroidx/fragment/app/w;->l()V\n\n    :cond_overlay_done\n    return-void\n\n    :cond_normal_b0_none\n    iget p1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;->e:I\n\n    :cond_normal_b0\n    \g<2>',
                label="DownloadReDetectorMainDialog overlay seasons & audio track",
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorMainDialog.smali",
        _transform_download_main_dialog,
        verbose=verbose,
        tag="DownloadReDetectorMainDialog overlay selectors and zero dim",
    ):
        count += 1

    # 6. Speed up episode list loading (perPage=50, fix multi-season Z0 & 50-ep loading, all-quality prefetch)
    def _transform_download_group_frag(s: str) -> str:
        s = s.replace("const/16 v0, 0x14\n\n    iput v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->J:I", "const/16 v0, 0x32\n\n    iput v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->J:I")
        s = s.replace("add-int/lit8 v1, v1, 0x13", "add-int/lit8 v1, v1, 0x31")
        if ".method private final Y0()I" in s:
            s = _replace_method(
                s,
                ".method private final Y0()I",
                ".method private final Y0()I\n"
                "    .locals 2\n\n"
                "    iget v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->E:I\n\n"
                "    iget v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->D:I\n\n"
                "    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->i(II)I\n\n"
                "    move-result v0\n\n"
                "    iget v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->F:I\n\n"
                "    add-int/lit8 v1, v1, 0x31\n\n"
                "    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->i(II)I\n\n"
                "    move-result v0\n\n"
                "    return v0\n"
                ".end method",
            )
        if ".method private final Z0()I" in s:
            s = _replace_method(
                s,
                ".method private final Z0()I",
                ".method private final Z0()I\n"
                "    .locals 2\n\n"
                "    iget v0, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->B:I\n\n"
                "    add-int/lit8 v0, v0, 0x31\n\n"
                "    iget v1, p0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->D:I\n\n"
                "    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->i(II)I\n\n"
                "    move-result v0\n\n"
                "    return v0\n"
                ".end method",
            )
        if "const/16 v16, 0x78" in s:
            s = _sub_regex(
                s,
                r"(const/16 v16, )0x78(\s+const/16 v17, 0x0\s+const/4 v7, 0x2\s+const/4 v8, 0x0\s+)const/4 v9, 0x0",
                r"\g<1>0x68\g<2>const/16 v9, 0x32",
                label="DownloadReDetectorGroupFragment loadData pagerMode=2 perPage=50",
            )
        if "const/16 v14, 0x398" in s:
            s = _sub_regex(
                s,
                r"(iget v8, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->B:I\s+iget v9, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->C:I\s+iget v13, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->m:I\s+)"
                r"const/16 v14, 0x398\s+const/4 v15, 0x0\s+const/4 v5, 0x1\s+const/4 v6, 0x0\s+const/4 v7, 0x0\s+const/4 v10, 0x0\s+const/4 v11, 0x0\s+const/4 v12, 0x0",
                r"\g<1>const/16 v14, 0x8\n\n    const/4 v15, 0x0\n\n    const/4 v5, 0x1\n\n    const/4 v6, 0x0\n\n    const/16 v7, 0x32\n\n    iget v10, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->s:I\n\n    iget v11, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->F:I\n\n    iget v12, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->G:I",
                label="DownloadReDetectorGroupFragment loadData pagerMode=1 perPage=50 with real se/epFrom/epTo",
            )
        if "DownloadSpeedHelper;->markGroupLoading" not in s:
            s = _sub_regex(
                s,
                r"(\.method private final startLoading\(\)V\s+\.locals 2\s+)",
                r"\g<1>const/4 v0, 0x1\n\n    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSpeedHelper;->markGroupLoading(Ljava/lang/Object;Z)V\n\n    ",
                label="DownloadReDetectorGroupFragment startLoading track state",
            )
            s = _sub_regex(
                s,
                r"(\.method private final hideLoading\(\)V\s+\.locals 2\s+)",
                r"\g<1>const/4 v0, 0x0\n\n    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSpeedHelper;->markGroupLoading(Ljava/lang/Object;Z)V\n\n    ",
                label="DownloadReDetectorGroupFragment hideLoading track state",
            )
        if "DownloadSpeedHelper;->filterByTabResolution" not in s:
            s = _sub_regex(
                s,
                r"(invoke-static/range \{v6 \.\. v16\}, Lcom/transsnet/downloader/util/DownloadUtil;->y\([^\)]+\)Ljava/util/List;\s+move-result-object v1\s+)(invoke-direct \{v0, v1, v2\}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->y1\(Ljava/util/List;Z\)V)",
                r"\g<1>iget v3, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->m:I\n\n    invoke-static {v1, v3}, Lapp/patches/downloader/DownloadSpeedHelper;->filterByTabResolution(Ljava/util/List;I)Ljava/util/List;\n\n    move-result-object v1\n\n    \g<2>",
                label="DownloadReDetectorGroupFragment filter items by tab resolution",
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/fragment/DownloadReDetectorGroupFragment.smali",
        _transform_download_group_frag,
        verbose=verbose,
        tag="DownloadReDetectorGroupFragment 50-per-page, Z0 season fix, and loading tracking",
    ):
        count += 1

    # 7. Compact single-row horizontal episode range pills in DownloadGridTabView
    def _transform_download_grid_tab_view(s: str) -> str:
        s = _sub_regex(
            s,
            r"new-instance p2, Lcom/tn/lib/view/layoutmanager/NpaGridLayoutManager;\s+"
            r"invoke-virtual \{p1\}, Landroid/view/View;->getContext\(\)Landroid/content/Context;\s+"
            r"move-result-object p3\s+"
            r"const/4 v0, 0x4\s+"
            r"invoke-direct \{p2, p3, v0\}, Lcom/tn/lib/view/layoutmanager/NpaGridLayoutManager;-><init>\(Landroid/content/Context;I\)V",
            "new-instance p2, Lcom/tn/lib/view/layoutmanager/NpaLinearLayoutManager;\n\n    "
            "invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n    "
            "move-result-object p3\n\n    "
            "const/4 v0, 0x0\n\n    "
            "invoke-direct {p2, p3, v0, v0}, Lcom/tn/lib/view/layoutmanager/NpaLinearLayoutManager;-><init>(Landroid/content/Context;IZ)V\n\n    "
            "const/16 p3, 0xc\n\n    "
            "invoke-static {p3}, Ldk/a;->b(I)I\n\n    "
            "move-result p3\n\n    "
            "const/4 v0, 0x4\n\n    "
            "invoke-static {v0}, Ldk/a;->b(I)I\n\n    "
            "move-result v0\n\n    "
            "invoke-virtual {p1, p3, v0, p3, v0}, Landroid/view/View;->setPadding(IIII)V\n\n    "
            "const/4 p3, 0x0\n\n    "
            "invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V",
            label="DownloadGridTabView single-row horizontal layout",
        )
        s = s.replace("const/16 p3, 0x8\n\n    invoke-static {p3}", "const/4 p3, 0x4\n\n    invoke-static {p3}")
        if "smoothScrollToPosition" not in s:
            s = _sub_regex(
                s,
                r"(:cond_1\s+iget-object v0, p0, Lcom/transsnet/downloader/widget/DownloadGridTabView;->d:Lkotlin/jvm/functions/Function2;)",
                r":cond_1\n    iget-object v0, p0, Lcom/transsnet/downloader/widget/DownloadGridTabView;->a:Lpy/v0;\n\n    iget-object v0, v0, Lpy/v0;->b:Landroidx/recyclerview/widget/RecyclerView;\n\n    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V\n\n    iget-object v0, p0, Lcom/transsnet/downloader/widget/DownloadGridTabView;->d:Lkotlin/jvm/functions/Function2;",
                label="DownloadGridTabView smoothScrollToPosition on select",
            )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/widget/DownloadGridTabView.smali",
        _transform_download_grid_tab_view,
        verbose=verbose,
        tag="DownloadGridTabView horizontal range tabs",
    ):
        count += 1

    def _transform_download_grid_tab_adapter(s: str) -> str:
        if "selector_download_resolution_bg" in s:
            return s
        s = _sub_regex(
            s,
            r"(iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView\$b0;->itemView:Landroid/view/View;\s+invoke-virtual \{v0, p2\}, Landroid/view/View;->setSelected\(Z\)V\s+)",
            r"\g<1>sget v1, Lcom/transsnet/downloader/R$drawable;->selector_download_resolution_bg:I\n\n    "
            r"invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V\n\n    "
            r"invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;\n\n    "
            r"move-result-object v1\n\n    "
            r"if-eqz v1, :cond_d1_lp_done\n\n    "
            r"const/16 v2, 0x58\n\n    "
            r"invoke-static {v2}, Ldk/a;->b(I)I\n\n    "
            r"move-result v2\n\n    "
            r"iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I\n\n    "
            r"const/16 v2, 0x22\n\n    "
            r"invoke-static {v2}, Ldk/a;->b(I)I\n\n    "
            r"move-result v2\n\n    "
            r"iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I\n\n    "
            r"instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;\n\n    "
            r"if-eqz v2, :cond_d1_set_lp\n\n    "
            r"move-object v2, v1\n\n    "
            r"check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;\n\n    "
            r"const/4 v3, 0x5\n\n    "
            r"invoke-static {v3}, Ldk/a;->b(I)I\n\n    "
            r"move-result v3\n\n    "
            r"iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I\n\n    "
            r"iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I\n\n    "
            r":cond_d1_set_lp\n    "
            r"invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V\n\n    "
            r":cond_d1_lp_done\n    "
            r"const/16 v1, 0x4\n\n    "
            r"invoke-static {v1}, Ldk/a;->b(I)I\n\n    "
            r"move-result v1\n\n    "
            r"const/4 v2, 0x0\n\n    "
            r"invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V\n\n    ",
            label="DownloadGridTabAdapter bordered pill width & background",
        )
        s = _sub_regex(
            s,
            r"(invoke-virtual \{v0, v3\}, Landroid/view/View;->setVisibility\(I\)V\s+)",
            r"\g<1>instance-of v1, v0, Landroid/widget/TextView;\n\n    "
            r"if-eqz v1, :cond_d1_tv_color\n\n    "
            r"check-cast v0, Landroid/widget/TextView;\n\n    "
            r"const v1, -0x2f2b24\n\n    "
            r"invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V\n\n    "
            r":cond_d1_tv_color\n    "
            r"const/16 v1, 0x8\n\n    ",
            label="DownloadGridTabAdapter readable text color",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/widget/d.smali",
        _transform_download_grid_tab_adapter,
        verbose=verbose,
        tag="DownloadGridTabAdapter bordered horizontal pills",
    ):
        count += 1

    def _transform_get_download_list_vm(s: str) -> str:
        if "DownloadSpeedHelper;->tryGetCachedOrJoinBlocking" in s:
            return s
        s = _sub_regex(
            s,
            r"(\.method public final invokeSuspend\(Ljava/lang/Object;\)Ljava/lang/Object;\s+\.locals 20[\s\S]*?check-cast v11, Lkotlinx/coroutines/flow/c;\s+)",
            r"\g<1>iget-object v0, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$subjectId:Ljava/lang/String;\n\n    "
            r"iget-object v1, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$nextPage:Ljava/lang/String;\n\n    "
            r"iget v2, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$perPage:I\n\n    "
            r"const/4 v3, 0x0\n\n    "
            r"iget v4, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$startPosition:I\n\n    "
            r"iget v5, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$endPosition:I\n\n    "
            r"iget v6, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$pagerMode:I\n\n    "
            r"iget v7, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$resolution:I\n\n    "
            r"iget v8, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$se:I\n\n    "
            r"iget v9, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$epFrom:I\n\n    "
            r"iget v10, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$epTo:I\n\n    "
            r"invoke-static/range {v0 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->tryGetCachedOrJoinBlocking(Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;\n\n    "
            r"move-result-object v0\n\n    "
            r"if-eqz v0, :cond_miss_cache\n\n    "
            r"move-object v2, v11\n\n    "
            r"move-object v1, v14\n\n    "
            r"goto :goto_1\n\n    "
            r":cond_miss_cache\n    "
            r"move-object/from16 v16, v11\n\n    "
            r"move-object/from16 v19, v14\n\n    "
            r"iget-object v0, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->this$0:Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;\n\n    "
            r"invoke-static {v0}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->e(Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;)Lqy/a;\n\n    "
            r"move-result-object v0\n\n    "
            r"iget-object v1, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$subjectId:Ljava/lang/String;\n\n    "
            r"iget-object v2, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$nextPage:Ljava/lang/String;\n\n    "
            r"iget v3, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$perPage:I\n\n    "
            r"const/4 v4, 0x0\n\n    "
            r"iget v5, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$startPosition:I\n\n    "
            r"iget v6, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$endPosition:I\n\n    "
            r"iget v7, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$pagerMode:I\n\n    "
            r"iget v8, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$resolution:I\n\n    "
            r"iget v9, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$se:I\n\n    "
            r"iget v10, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$epFrom:I\n\n    "
            r"iget v11, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$epTo:I\n\n    "
            r"invoke-static/range {v0 .. v11}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchBlockBlocking(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;\n\n    "
            r"move-result-object v0\n\n    "
            r"move-object/from16 v1, v19\n\n    "
            r"move-object/from16 v2, v16\n\n    "
            r"goto :goto_1\n\n    ",
            label="getDownloadList cache check before network",
        )
        s = _sub_regex(
            s,
            r"(:cond_miss_cache\s+move-object/from16 v16, v11[\s\S]*?goto :goto_1\s+)"
            r"iget-object v0, v15, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel\$getDownloadList\$1\$1;->this\$0:[\s\S]*?"
            r":goto_1",
            r"\g<1>:goto_1",
            label="getDownloadList replace single call with fetchBlockBlocking",
        )
        return _sub_regex(
            s,
            r"(:goto_1\s+check-cast v0, Lcom/tn/lib/net/bean/BaseDto;\s+)",
            r"\g<1>move-object/from16 v16, v1\n\n    "
            r"move-object/from16 v17, v2\n\n    "
            r"move-object/from16 v3, p0\n\n    "
            r"iget-object v4, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$subjectId:Ljava/lang/String;\n\n    "
            r"iget-object v5, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$nextPage:Ljava/lang/String;\n\n    "
            r"iget v6, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$perPage:I\n\n    "
            r"const/4 v7, 0x0\n\n    "
            r"iget v8, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$startPosition:I\n\n    "
            r"iget v9, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$endPosition:I\n\n    "
            r"iget v10, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$pagerMode:I\n\n    "
            r"iget v11, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$resolution:I\n\n    "
            r"iget v12, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$se:I\n\n    "
            r"iget v13, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$epFrom:I\n\n    "
            r"iget v14, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->$epTo:I\n\n    "
            r"move-object v3, v0\n\n    "
            r"invoke-static/range {v3 .. v14}, Lapp/patches/downloader/DownloadSpeedHelper;->onDtoReceived(Lcom/tn/lib/net/bean/BaseDto;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V\n\n    "
            r"move-object/from16 v1, v16\n\n    "
            r"move-object/from16 v2, v17\n\n    "
            r"if-nez v0, :cond_dto_ok\n\n    "
            r"move-object/from16 v3, p0\n\n    "
            r"const/4 v4, 0x0\n\n    "
            r"iput-object v4, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->L$0:Ljava/lang/Object;\n\n    "
            r"const/4 v0, 0x2\n\n    "
            r"iput v0, v3, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1;->label:I\n\n    "
            r"invoke-interface {v2, v4, v3}, Lkotlinx/coroutines/flow/c;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;\n\n    "
            r"move-result-object v0\n\n    "
            r"if-ne v0, v1, :goto_2\n\n    "
            r"return-object v1\n\n    "
            r":cond_dto_ok\n    ",
            label="getDownloadList store and prefetch all resolutions",
        )

    if _patch_file(
        root,
        "smali_classes7/com/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel$getDownloadList$1$1.smali",
        _transform_get_download_list_vm,
        verbose=verbose,
        tag="DownloadResourcesDetectorViewModel episode cache and all-quality prefetch",
    ):
        count += 1

    return count


def _patch_local_download_player(root: Path, verbose: bool) -> int:
    count = 0

    def _transform_local_middle_layer(s: str) -> str:
        if "attachLocalMiddleControls" not in s:
            s = _sub_regex(
                s,
                r"(invoke-static \{p1\}, Lso/b0;->a\(Landroid/view/View;\)Lso/b0;\s+move-result-object v0\s+iput-object v0, p0, Lcom/transsion/postdetail/layer/local/LocalVideoMiddleLayer;->c0:Lso/b0;\s+)",
                r"\g<1>invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->attachLocalMiddleControls(Ljava/lang/Object;Landroid/view/View;)V\n\n    ",
                label="LocalVideoMiddleLayer attachLocalMiddleControls",
            )
        if "updateLocalPlayPauseMorph" not in s:
            s = _replace_method(
                s,
                ".method public u2(Z)V",
                ".method public u2(Z)V\n"
                "    .locals 1\n\n"
                "    invoke-super {p0, p1}, Lcom/transsion/postdetail/layer/local/a0;->u2(Z)V\n\n"
                "    iget-object v0, p0, Lcom/transsion/postdetail/layer/local/LocalVideoMiddleLayer;->c0:Lso/b0;\n\n"
                "    if-eqz v0, :cond_done_mid_morph\n\n"
                "    iget-object v0, v0, Lso/b0;->N:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
                "    if-eqz v0, :cond_done_mid_morph\n\n"
                "    invoke-static {v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->updateLocalPlayPauseMorph(Landroid/view/View;Z)V\n\n"
                "    :cond_done_mid_morph\n"
                "    return-void\n"
                ".end method",
            )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/postdetail/layer/local/LocalVideoMiddleLayer.smali",
        _transform_local_middle_layer,
        verbose=verbose,
        tag="LocalVideoMiddleLayer controls & morph",
    ):
        count += 1

    def _transform_local_land_layer(s: str) -> str:
        # Prevent VideoSubtitleControl.b0() from clobbering tvPlayNext via R2() and prevent Group snapping via Z2()
        s = _replace_method(
            s,
            ".method public R2()Landroid/widget/TextView;",
            ".method public R2()Landroid/widget/TextView;\n"
            "    .locals 1\n\n"
            "    const/4 v0, 0x0\n\n"
            "    return-object v0\n"
            ".end method",
        )
        s = _replace_method(
            s,
            ".method public Z2()Landroidx/constraintlayout/widget/Group;",
            ".method public Z2()Landroidx/constraintlayout/widget/Group;\n"
            "    .locals 1\n\n"
            "    const/4 v0, 0x0\n\n"
            "    return-object v0\n"
            ".end method",
        )
        s = _replace_method(
            s,
            ".method protected J2(Z)V",
            ".method protected J2(Z)V\n"
            "    .locals 0\n\n"
            "    invoke-super {p0, p1}, Lcom/transsion/postdetail/layer/local/a0;->J2(Z)V\n\n"
            "    return-void\n"
            ".end method",
        )
        if "bindLocalLandControls" not in s:
            s = _sub_regex(
                s,
                r"(invoke-direct \{p0\}, Lcom/transsion/postdetail/layer/local/u0;->F3\(\)V\s+)(return-void)",
                r"\g<1>iget-object p1, p0, Lcom/transsion/postdetail/layer/local/u0;->c0:Lso/z;\n\n    if-eqz p1, :cond_skip_bind_local_land\n\n    invoke-virtual {p1}, Lso/z;->b()Landroidx/constraintlayout/widget/ConstraintLayout;\n\n    move-result-object p1\n\n    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->bindLocalLandControls(Ljava/lang/Object;Landroid/view/View;)V\n\n    :cond_skip_bind_local_land\n    \g<2>",
                label="u0 r() bindLocalLandControls",
            )
        if "onLockToggleV2" not in s:
            # Remove legacy F3() clearing Language/Fit/NextEp labels when !D3()
            s = _sub_regex(
                s,
                r"if-nez v1, :cond_0\s+iget-object v1, v0, Lso/z;->h:[\s\S]*?:cond_0",
                ":cond_0",
                label="u0 F3 preserve Language/Fit/NextEp labels",
            )
            # Use JioPlayerUiV2Helper.onLockToggleV2 & syncLockPill pill on lock toggle
            s = _sub_regex(
                s,
                r"invoke-static \{p3, v1\}, Lcom/transsion/player/longvideo/ui/LandscapeAnimationHelper;->animateLock\(Landroid/view/View;Z\)V",
                "invoke-static {p3, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->onLockToggleV2(Landroid/view/View;Z)V",
                label="u0 J3 onLockToggleV2",
            )
            s = _sub_regex(
                s,
                r":goto_3\s+invoke-virtual \{p1, p0\}, Landroid/widget/TextView;->setText\(Ljava/lang/CharSequence;\)V",
                ":goto_3\n    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z\n\n    move-result p0\n\n    invoke-static {p1, p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncLockPill(Landroid/view/View;Z)V",
                label="u0 J3 syncLockPill",
            )
            # Route >> (M3) and << (N3) click listeners through PlayerV2FixesHelper.onLocalSkipButtonClick
            s = _replace_method(
                s,
                ".method private static final M3(Lcom/transsion/postdetail/layer/local/u0;Landroid/view/View;)V",
                ".method private static final M3(Lcom/transsion/postdetail/layer/local/u0;Landroid/view/View;)V\n"
                "    .locals 1\n\n"
                "    const/4 v0, 0x1\n\n"
                "    invoke-static {p0, p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalSkipButtonClick(Ljava/lang/Object;Landroid/view/View;Z)V\n\n"
                "    return-void\n"
                ".end method",
            )
            s = _replace_method(
                s,
                ".method private static final N3(Lcom/transsion/postdetail/layer/local/u0;Landroid/view/View;)V",
                ".method private static final N3(Lcom/transsion/postdetail/layer/local/u0;Landroid/view/View;)V\n"
                "    .locals 1\n\n"
                "    const/4 v0, 0x0\n\n"
                "    invoke-static {p0, p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalSkipButtonClick(Ljava/lang/Object;Landroid/view/View;Z)V\n\n"
                "    return-void\n"
                ".end method",
            )
            # Restore classic Play/Pause button on Landscape center control and sync cleanly without stale loading overwrite
            s = _replace_method(
                s,
                ".method public u2(Z)V",
                ".method public u2(Z)V\n"
                "    .locals 1\n\n"
                "    invoke-super {p0, p1}, Lcom/transsion/postdetail/layer/local/a0;->u2(Z)V\n\n"
                "    iget-object v0, p0, Lcom/transsion/postdetail/layer/local/u0;->c0:Lso/z;\n\n"
                "    if-eqz v0, :cond_done_u0_morph\n\n"
                "    iget-object v0, v0, Lso/z;->b:Lbk/e;\n\n"
                "    if-eqz v0, :cond_done_u0_morph\n\n"
                "    iget-object v0, v0, Lbk/e;->d:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
                "    if-eqz v0, :cond_done_u0_morph\n\n"
                "    invoke-static {p0, v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalLandPlayPauseChanged(Ljava/lang/Object;Landroid/view/View;Z)V\n\n"
                "    :cond_done_u0_morph\n"
                "    return-void\n"
                ".end method",
            )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/postdetail/layer/local/u0.smali",
        _transform_local_land_layer,
        verbose=verbose,
        tag="LocalVideoLandLayer controls & animations",
    ):
        count += 1

    def _transform_local_base_layer(s: str) -> str:
        if "onLocalLoadingChanged" not in s:
            s = _sub_regex(
                s,
                r"(\.method protected J2\(Z\)V[\s\S]*?sget-object v1, Lcom/transsion/postdetail/layer/local/LocalUiType;->LAND:Lcom/transsion/postdetail/layer/local/LocalUiType;\s+if-ne v0, v1, :cond_portrait_loading\s+)(return-void)",
                r"\g<1>invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalLoadingChanged(Ljava/lang/Object;Z)V\n\n    \g<2>",
                label="a0 J2 onLocalLoadingChanged for LAND",
            )
            s = _sub_regex(
                s,
                r"(\.method public onProgress\(JLao/e;\)V\s+\.locals \d+\s+)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalProgressTick(Ljava/lang/Object;)V\n\n    ",
                label="a0 onProgress sync play/pause icon & visibility",
            )
        if "formatLocalRemainingTime" not in s:
            s = _replace_method(
                s,
                ".method private final f3(JJ)V",
                ".method private final f3(JJ)V\n"
                "    .locals 1\n\n"
                "    invoke-virtual {p0}, Lcom/transsion/postdetail/layer/local/a0;->h3()Landroid/widget/TextView;\n\n"
                "    move-result-object v0\n\n"
                "    invoke-virtual {p0}, Lcom/transsion/postdetail/layer/local/a0;->k3()Landroid/widget/TextView;\n\n"
                "    move-result-object p0\n\n"
                "    invoke-static/range {v0 .. p4}, Lapp/patches/ui/PlayerV2FixesHelper;->formatLocalRemainingTime(Landroid/widget/TextView;Landroid/widget/TextView;JJ)V\n\n"
                "    return-void\n"
                ".end method",
            )
            s = _sub_regex(
                s,
                r"(\.method public x1\(\)V[\s\S]*?invoke-virtual \{p0\}, Lcom/transsion/postdetail/layer/local/a0;->b1\(\)Landroid/view/View;[\s\S]*?:cond_8\s+)(return-void)",
                r"\g<1>invoke-virtual {p0}, Lcom/transsion/postdetail/layer/local/a0;->D0()Landroid/view/ViewGroup;\n\n    move-result-object v0\n\n    const/4 v1, 0x0\n\n    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalControlsAnimated(Landroid/view/View;Z)V\n\n    \g<2>",
                label="a0 x1 syncLocalControlsAnimated hide",
            )
            s = _sub_regex(
                s,
                r"(\.method public A2\(Z\)V[\s\S]*?invoke-virtual \{p0\}, Lcom/transsion/postdetail/layer/local/a0;->W2\(\)Landroid/widget/TextView;[\s\S]*?:cond_fade_done\s+)(return-void)",
                r"\g<1>invoke-virtual {p0}, Lcom/transsion/postdetail/layer/local/a0;->D0()Landroid/view/ViewGroup;\n\n    move-result-object v0\n\n    const/4 v1, 0x1\n\n    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalControlsAnimated(Landroid/view/View;Z)V\n\n    \g<2>",
                label="a0 A2 syncLocalControlsAnimated show",
            )
        if "updateLocalPlayPauseMorph" not in s:
            s = _replace_method(
                s,
                ".method public u2(Z)V",
                ".method public u2(Z)V\n"
                "    .locals 1\n\n"
                "    invoke-virtual {p0, p1}, Lcom/transsion/postdetail/layer/local/a0;->W1(Z)V\n\n"
                "    invoke-virtual {p0}, Lcom/transsion/postdetail/layer/local/a0;->f2()Landroid/widget/ImageView;\n\n"
                "    move-result-object v0\n\n"
                "    if-eqz v0, :cond_done_a0_morph\n\n"
                "    invoke-static {v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->updateLocalPlayPauseMorph(Landroid/view/View;Z)V\n\n"
                "    :cond_done_a0_morph\n"
                "    if-eqz p1, :cond_u2_skip_kick\n\n"
                "    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V\n\n"
                "    :cond_u2_skip_kick\n"
                "    return-void\n"
                ".end method",
            )
            s = _sub_regex(
                s,
                r"(iput-object p1, p0, Lcom/transsion/postdetail/layer/local/a0;->H:Lcom/transsion/baselib/db/download/DownloadBean;\s+)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->refreshLocalEpisodeNav(Ljava/lang/Object;)V\n\n    ",
                label="a0 r2 refreshLocalEpisodeNav",
            )
        if "onLocalLoadingEnded" not in s:
            s = _sub_regex(
                s,
                r"(\.method public onLoadingEnd\(Lao/e;\)V[\s\S]*?invoke-direct \{p0, p1\}, Lcom/transsion/postdetail/layer/local/a0;->w1\(Z\)V\s+)(return-void)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->onLocalLoadingEnded(Ljava/lang/Object;)V\n\n    \g<2>",
                label="a0 onLoadingEnd -> onLocalLoadingEnded",
            )
            s = _sub_regex(
                s,
                r"(\.method public x1\(\)V[\s\S]*?invoke-static \{v0, v1\}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalControlsAnimated\(Landroid/view/View;Z\)V\s+)(return-void)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->cancelAutoHide(Ljava/lang/Object;)V\n\n    \g<2>",
                label="a0 x1 cancelAutoHide",
            )
            s = _sub_regex(
                s,
                r"(\.method public A2\(Z\)V[\s\S]*?:cond_lock_show\s+invoke-static \{v0\}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn\(Landroid/view/View;\)V\s+)(return-void)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V\n\n    \g<2>",
                label="a0 A2 locked show kickAutoHide",
            )
            s = _sub_regex(
                s,
                r"(\.method public A2\(Z\)V[\s\S]*?:cond_fade_done\s+invoke-virtual \{p0\}, Lcom/transsion/postdetail/layer/local/a0;->D0\(\)Landroid/view/ViewGroup;\s+move-result-object v0\s+const/4 v1, 0x1\s+invoke-static \{v0, v1\}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalControlsAnimated\(Landroid/view/View;Z\)V\s+)(return-void)",
                r"\g<1>invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V\n\n    \g<2>",
                label="a0 A2 show kickAutoHide",
            )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/postdetail/layer/local/a0.smali",
        _transform_local_base_layer,
        verbose=verbose,
        tag="LocalVideoBaseLayer time, morph & control sync",
    ):
        count += 1

    def _transform_local_gesture_listener(s: str) -> str:
        if "handleLocalDoubleTap" in s:
            return s
        return _replace_method(
            s,
            ".method public onDoubleTap(Landroid/view/MotionEvent;)V",
            ".method public onDoubleTap(Landroid/view/MotionEvent;)V\n"
            "    .locals 1\n\n"
            '    const-string v0, "e"\n\n'
            "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    iget-object v0, p0, Lcom/transsion/postdetail/layer/local/a0$b;->h:Lcom/transsion/postdetail/layer/local/a0;\n\n"
            "    invoke-static {v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->handleLocalDoubleTap(Ljava/lang/Object;Landroid/view/MotionEvent;)V\n\n"
            "    return-void\n"
            ".end method",
        )

    if _patch_file(
        root,
        "smali_classes6/com/transsion/postdetail/layer/local/a0$b.smali",
        _transform_local_gesture_listener,
        verbose=verbose,
        tag="LocalVideoBaseLayer onDoubleTap -> v2",
    ):
        count += 1

    def _transform_local_middle_header_view(s: str) -> str:
        if "syncLocalHeaderAllButton" in s:
            return s
        return _sub_regex(
            s,
            r"(:cond_5\s+sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;)",
            r":cond_5\n    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalHeaderAllButton(Landroid/view/View;)V\n\n    sget-object p0, Lkotlin/Unit;->a:Lkotlin/Unit;",
            label="LocalVideoMiddleHeaderView syncLocalHeaderAllButton",
        )

    if _patch_file(
        root,
        "smali_classes6/com/transsion/postdetail/ui/view/LocalVideoMiddleHeaderView.smali",
        _transform_local_middle_header_view,
        verbose=verbose,
        tag="LocalVideoMiddleHeaderView header All sync",
    ):
        count += 1

    return count


def _patch_watch_history_fixes(root: Path, verbose: bool = False) -> int:
    """Fix episode watch history loss, coroutine race, resolution-switch reset, and float-player rows."""
    count = 0

    def _transform_player_view_history(s: str) -> str:
        if "mikuTimeStamp" in s:
            return s
        # 1. setDataSource: save previous episode BEFORE playProgress is reset to 0L
        s = _sub_regex(
            s,
            r'(\.method public setDataSource\(Lgo/a;\)V\s+\.locals \d+\s+const-string v0, "bean"\s+invoke-static \{p1, v0\}, Lkotlin/jvm/internal/Intrinsics;->h\(Ljava/lang/Object;Ljava/lang/String;\)V\s+)',
            r"\g<1>invoke-virtual {p0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->onSaveHistory()V\n\n    ",
            label="LongVodPlayerView setDataSource save before reset",
        )
        # Remove the now-dead late onSaveHistory() call after playProgress = 0L
        s = _sub_regex(
            s,
            r"(const-string v3, \"LongVodPlayerView\"\s+const/4 v5, 0x0\s+invoke-static/range \{v2 \.\. v7\}, Llg/a\$a;->f\(Llg/a\$a;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;\)V\s+)invoke-virtual \{p0\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->onSaveHistory\(\)V\s+",
            r"\g<1>",
            label="LongVodPlayerView setDataSource remove late onSaveHistory",
        )
        # 2. onSaveHistory: guard null curBean/curPlayStream and snapshot mutable fields onto coroutine
        s = _sub_regex(
            s,
            r"(\.method public onSaveHistory\(\)V\s+\.locals 9[\s\S]*?iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->K:Lgo/a;\s+)",
            r"\g<1>if-nez v0, :cond_miku_has_bean\n\n    return-void\n\n    :cond_miku_has_bean\n    ",
            label="LongVodPlayerView onSaveHistory null curBean guard",
        )
        s = _sub_regex(
            s,
            r"(:cond_2\s+)(iget-object v3, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->w0:Lkotlinx/coroutines/n0;\s+new-instance v6, Lcom/transsion/player/longvideo/ui/LongVodPlayerView\$onSaveHistory\$1;\s+const/4 v1, 0x0\s+invoke-direct \{v6, v0, p0, v1\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView\$onSaveHistory\$1;-><init>\(Lgo/a;Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Lkotlin/coroutines/Continuation;\)V\s+)",
            r"\g<1>iget-object v1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->L:Lgo/c;\n\n    "
            r"if-nez v1, :cond_miku_has_stream\n\n    return-void\n\n    :cond_miku_has_stream\n    \g<2>"
            r"iget-wide v1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->s:J\n\n    "
            r"iput-wide v1, v6, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuProgress:J\n\n    "
            r"iget-wide v1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->r:J\n\n    "
            r"iput-wide v1, v6, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuDuration:J\n\n    "
            r"iget-object v1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->L:Lgo/c;\n\n    "
            r"iput-object v1, v6, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuStream:Lgo/c;\n\n    "
            r"iget-object v1, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->u:Ljava/lang/String;\n\n    "
            r"iput-object v1, v6, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuSubId:Ljava/lang/String;\n\n    "
            r"invoke-static {}, Ljava/lang/System;->currentTimeMillis()J\n\n    "
            r"move-result-wide v1\n\n    "
            r"iput-wide v1, v6, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuTimeStamp:J\n\n    ",
            label="LongVodPlayerView onSaveHistory snapshot fields",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView.smali",
        _transform_player_view_history,
        verbose=verbose,
        tag="LongVodPlayerView history save order & snapshot",
    ):
        count += 1

    def _transform_save_history_coro(s: str) -> str:
        if "mikuTimeStamp" in s:
            return s
        s = _sub_regex(
            s,
            r"(# instance fields\s+)",
            r"\g<1>.field mikuDuration:J\n\n.field mikuProgress:J\n\n.field mikuStream:Lgo/c;\n\n.field mikuSubId:Ljava/lang/String;\n\n.field mikuTimeStamp:J\n\n",
            label="onSaveHistory$1 snapshot fields",
        )
        s = _sub_regex(
            s,
            r"(invoke-direct \{p1, v0, v1, p2\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView\$onSaveHistory\$1;-><init>\(Lgo/a;Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Lkotlin/coroutines/Continuation;\)V\s+)(return-object p1)",
            r"\g<1>iget-wide v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuProgress:J\n\n    "
            r"iput-wide v0, p1, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuProgress:J\n\n    "
            r"iget-wide v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuDuration:J\n\n    "
            r"iput-wide v0, p1, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuDuration:J\n\n    "
            r"iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuStream:Lgo/c;\n\n    "
            r"iput-object v0, p1, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuStream:Lgo/c;\n\n    "
            r"iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuSubId:Ljava/lang/String;\n\n    "
            r"iput-object v0, p1, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuSubId:Ljava/lang/String;\n\n    "
            r"iget-wide v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuTimeStamp:J\n\n    "
            r"iput-wide v0, p1, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuTimeStamp:J\n\n    \g<2>",
            label="onSaveHistory$1 create copy snapshot fields",
        )
        s = _sub_regex(
            s,
            r"invoke-static \{v9, v2\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$setRewardUnlock\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Z\)V\s+"
            r"invoke-static \{v9\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$getCurPlayStream\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)Lgo/c;\s+move-result-object v2",
            r"move/from16 v39, v2\n\n    "
            r"invoke-static {v9}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$getCurBean$p(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;)Lgo/a;\n\n    "
            r"move-result-object v2\n\n    "
            r"if-ne v2, v8, :cond_miku_skip_ru\n\n    "
            r"move/from16 v2, v39\n\n    "
            r"invoke-static {v9, v2}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access$setRewardUnlock$p(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;Z)V\n\n    "
            r":cond_miku_skip_ru\n    "
            r"iget-object v2, v0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuStream:Lgo/c;",
            label="onSaveHistory$1 use snapshot stream & guard rewardUnlock",
        )
        s = _sub_regex(
            s,
            r"invoke-static \{v9\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$getPlayProgress\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)J\s+move-result-wide v16\s+"
            r"invoke-static \{v9\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$getTotalDuration\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)J\s+move-result-wide v18",
            r"iget-wide v4, v0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuProgress:J\n\n    "
            r"move-wide/from16 v16, v4\n\n    "
            r"iget-wide v4, v0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuDuration:J\n\n    "
            r"move-wide/from16 v18, v4",
            label="onSaveHistory$1 use snapshot progress/duration",
        )
        s = _sub_regex(
            s,
            r"invoke-static \{\}, Ljava/lang/System;->currentTimeMillis\(\)J\s+move-result-wide v22",
            r"iget-wide v2, v0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuTimeStamp:J\n\n    "
            r"move-wide/from16 v22, v2\n\n    "
            r"const/4 v3, 0x2",
            label="onSaveHistory$1 use snapshot timeStamp",
        )
        s = _sub_regex(
            s,
            r"invoke-static \{v9\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$isRewardUnlock\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)Z\s+move-result v39\s+",
            r"",
            label="onSaveHistory$1 keep local rewardUnlock",
        )
        s = _sub_regex(
            s,
            r"invoke-static \{v9\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$getSubSelectId\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)Ljava/lang/String;\s+move-result-object v2\s+if-eqz v2, :cond_f\s+invoke-static \{v9\}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->access\$getSubSelectId\$p\(Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\)Ljava/lang/String;\s+move-result-object v2",
            r"iget-object v2, v0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1;->mikuSubId:Ljava/lang/String;\n\n    "
            r"if-eqz v2, :cond_f",
            label="onSaveHistory$1 use snapshot subSelectId",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$onSaveHistory$1.smali",
        _transform_save_history_coro,
        verbose=verbose,
        tag="LongVodPlayerView$onSaveHistory$1 snapshot race fix",
    ):
        count += 1

    def _transform_player_cb_history(s: str) -> str:
        if "->onSaveHistory()V" in s:
            return s
        # 3. Save completed episode before auto-next resets player
        s = _sub_regex(
            s,
            r"(\.method public onCompletion\(Lao/e;\)V\s+\.locals \d+\s+iget-object v0, p0, Lcom/transsion/player/longvideo/ui/LongVodPlayerView\$k;->a:Lcom/transsion/player/longvideo/ui/LongVodPlayerView;\s+)",
            r"\g<1>invoke-virtual {v0}, Lcom/transsion/player/longvideo/ui/LongVodPlayerView;->onSaveHistory()V\n\n    ",
            label="LongVodPlayerView$k onCompletion save history",
        )
        # 5. Ignore spurious progress=0 during resolution switch (don't clobber playProgress)
        s = _sub_regex(
            s,
            r'(const-string v2, "onProgress, \\u6b63\\u5728\\u5207\\u6362\\u5206\\u8fa8\\u7387\\uff0cprogress\\u91cd\\u7f6e\\uff0c\\u4e0d\\u505a\\u5904\\u7406"\s+const/4 v3, 0x0\s+invoke-static/range \{v0 \.\. v5\}, Llg/a\$a;->f\(Llg/a\$a;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;\)V\s+)goto :goto_0',
            r"\g<1>return-void",
            label="LongVodPlayerView$k onProgress skip res-switch zero",
        )
        return s

    if _patch_file(
        root,
        "smali_classes6/com/transsion/player/longvideo/ui/LongVodPlayerView$k.smali",
        _transform_player_cb_history,
        verbose=verbose,
        tag="LongVodPlayerView$k completion save & res-switch guard",
    ):
        count += 1

    def _transform_stream_detail_history(s: str) -> str:
        if "cond_miku_pause_save" in s:
            return s
        # 2. Save current episode before g1() resets player on episode switch
        s = _sub_regex(
            s,
            r"(\.method private final g1\(Lcom/transsion/videodetail/bean/VideoDetailMediaSource;\)V[\s\S]*?:cond_1\s+iget-object v0, p0, Lcom/transsion/videodetail/StreamDetailFragment;->a:Lfo/a;\s+if-eqz v0, :cond_2\s+)(invoke-interface \{v0\}, Lfo/a;->reset\(\)V)",
            r"\g<1>invoke-interface {v0}, Lfo/a;->onSaveHistory()V\n\n    \g<2>",
            label="StreamDetailFragment g1 save before reset",
        )
        # 7. Also save on onPause() and before onPageDestroy()
        s = _sub_regex(
            s,
            r"(\.method public onPause\(\)V\s+\.locals \d+\s+invoke-super \{p0\}, Lcom/transsion/baseui/fragment/PageStatusFragment;->onPause\(\)V\s+)",
            r"\g<1>iget-object v1, p0, Lcom/transsion/videodetail/StreamDetailFragment;->a:Lfo/a;\n\n    "
            r"if-eqz v1, :cond_miku_pause_save\n\n    "
            r"invoke-interface {v1}, Lfo/a;->onSaveHistory()V\n\n    "
            r":cond_miku_pause_save\n    ",
            label="StreamDetailFragment onPause save history",
        )
        s = _sub_regex(
            s,
            r"(\.method private final S1\(\)V[\s\S]*?if-eqz v0, :cond_0\s+)(invoke-interface \{v0\}, Lfo/a;->onPageDestroy\(\)V)",
            r"\g<1>invoke-interface {v0}, Lfo/a;->onSaveHistory()V\n\n    \g<2>",
            label="StreamDetailFragment S1 save before onPageDestroy",
        )
        return s

    if _patch_file(
        root,
        "smali_classes7/com/transsion/videodetail/StreamDetailFragment.smali",
        _transform_stream_detail_history,
        verbose=verbose,
        tag="StreamDetailFragment save on switch/pause/destroy",
    ):
        count += 1

    def _transform_play_dao_defaults(s: str) -> str:
        if "0x3ef8c00" in s:
            return s
        # 6a. Copy cover/title/metadata from existing subject row when inserting new episode progress
        s = _sub_regex(
            s,
            r"(if-eqz v4, :cond_9\s+new-instance v0, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;\s+move-object/from16 v16, v0\s+invoke-virtual \{v4\}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getSubjectId\(\)Ljava/lang/String;\s+move-result-object v17\s+invoke-virtual \{v4\}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getId\(\)Ljava/lang/String;\s+move-result-object v18\s+)"
            r"const v47, 0x7fffde0\s+const/16 v48, 0x0\s+"
            r"const/16 v23, 0x0\s+const/16 v24, 0x0\s+const/16 v25, 0x0\s+const/16 v26, 0x0\s+"
            r"const/16 v29, 0x0\s+const/16 v30, 0x0\s+"
            r"const/16 v31, 0x0\s+const/16 v32, 0x0\s+const/16 v33, 0x0\s+"
            r"const/16 v34, 0x0\s+const/16 v35, 0x0\s+const/16 v36, 0x0\s+const/16 v37, 0x0\s+const-wide/16 v38, 0x0\s+"
            r"const/16 v40, 0x0\s+const/16 v41, 0x0\s+const/16 v42, 0x0\s+const/16 v43, 0x0\s+const/16 v44, 0x0\s+const/16 v45, 0x0\s+const/16 v46, 0x0",
            r"\g<1>const v47, 0x3ef8c00\n\n    const/16 v48, 0x0\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getTitle()Ljava/lang/String;\n\n    move-result-object v23\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getCoverUrl()Ljava/lang/String;\n\n    move-result-object v24\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getThumbnail()Ljava/lang/String;\n\n    move-result-object v25\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getVideoUrl()Ljava/lang/String;\n\n    move-result-object v26\n\n    "
            r"const/16 v29, 0x0\n\n    const/16 v30, 0x0\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getSubjectDurationSeconds()Ljava/lang/Long;\n\n    move-result-object v31\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getAverageHueLight()Ljava/lang/String;\n\n    move-result-object v32\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getSubjectType()Ljava/lang/Integer;\n\n    move-result-object v33\n\n    "
            r"const/16 v34, 0x0\n\n    const/16 v35, 0x0\n\n    const/16 v36, 0x0\n\n    const/16 v37, 0x0\n\n    const-wide/16 v38, 0x0\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getDubs()Ljava/util/ArrayList;\n\n    move-result-object v40\n\n    "
            r"const/16 v41, 0x0\n\n    const/16 v42, 0x0\n\n    const/16 v43, 0x0\n\n    const/16 v44, 0x0\n\n    const/16 v45, 0x0\n\n    "
            r"invoke-virtual {v4}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->getOps()Ljava/lang/String;\n\n    move-result-object v46",
            label="VideoDetailPlayDao$DefaultImpls copy metadata on insert",
        )
        # 6b. Update timeStamp when updating existing episode progress
        s = _sub_regex(
            s,
            r"(invoke-virtual \{v3, v0, v1\}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->setProgress\(J\)V\s+)",
            r"\g<1>invoke-static {}, Ljava/lang/System;->currentTimeMillis()J\n\n    "
            r"move-result-wide v0\n\n    "
            r"invoke-virtual {v3, v0, v1}, Lcom/transsion/baselib/db/video/VideoDetailPlayBean;->setTimeStamp(J)V\n\n    ",
            label="VideoDetailPlayDao$DefaultImpls update timeStamp on progress update",
        )
        return s

    if _patch_file(
        root,
        "smali_classes5/com/transsion/baselib/db/video/VideoDetailPlayDao$DefaultImpls.smali",
        _transform_play_dao_defaults,
        verbose=verbose,
        tag="VideoDetailPlayDao$DefaultImpls metadata & timeStamp fix",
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
    total_changes += _patch_download_ui_redesign(root, verbose)
    total_changes += _patch_local_download_player(root, verbose)
    total_changes += _patch_watch_history_fixes(root, verbose)

    if verbose:
        print(f"  [OK] modern_video_player_redesign applied across {total_changes} file edits")
    return total_changes > 0
