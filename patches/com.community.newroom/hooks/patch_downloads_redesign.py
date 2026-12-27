"""Modern OLED + frosted progressive-blur redesign for Downloads screens."""

from __future__ import annotations

import os
import re
from typing import Dict

MARKER = "DownloadsUiHelper"


FRAGMENT_DOWNLOAD_MAIN_XML = """<?xml version="1.0" encoding="utf-8"?>
<com.transsion.ad.view.ScrollDetectFrameLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:id="@id/clRootView"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:background="@color/bg_01"
    android:clickable="true"
    android:fitsSystemWindows="false"
    android:focusable="true">

    <com.transsion.wrapperad.view.DownloadTopIrregularView
        android:id="@id/topIrregularView"
        android:layout_width="0.0dp"
        android:layout_height="0.0dp"
        android:visibility="gone"
        app:layout_constraintBottom_toTopOf="@id/v_top_bg"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent" />

    <androidx.constraintlayout.widget.ConstraintLayout
        android:id="@id/clContent"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:background="@color/bg_01"
        android:fitsSystemWindows="false">

        <ImageView
            android:id="@id/v_top_bg"
            android:layout_width="0.0dp"
            android:layout_height="0.0dp"
            android:visibility="gone"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="parent" />

        <androidx.appcompat.widget.AppCompatImageView
            android:id="@id/iv_back"
            android:layout_width="1.0dp"
            android:layout_height="1.0dp"
            android:visibility="gone"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="parent"
            app:srcCompat="@mipmap/base_back_black" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_title"
            style="@style/style_extra_import_text"
            android:layout_width="wrap_content"
            android:layout_height="0.0dp"
            android:ellipsize="end"
            android:maxLines="1"
            android:text="@string/str_downloads"
            android:textColor="@color/text_01"
            android:textSize="18.0sp"
            android:visibility="gone"
            app:layout_constrainedWidth="true"
            app:layout_constraintStart_toEndOf="@id/iv_back"
            app:layout_constraintTop_toBottomOf="@id/v_top_bg" />

        <com.noober.background.view.BLTextView
            android:id="@id/speedUpTip"
            style="@style/style_import_text"
            android:layout_width="wrap_content"
            android:layout_height="0.0dp"
            android:text="@string/download_speed_up"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_title"
            app:layout_constraintEnd_toStartOf="@id/tv_transfer"
            app:layout_constraintTop_toTopOf="@id/tv_title" />

        <com.transsion.baseui.widget.GradientTextView
            android:id="@id/tv_transfer"
            style="@style/style_medium_text"
            android:layout_width="wrap_content"
            android:layout_height="0.0dp"
            android:text="@string/download_tab_name_transfer"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_title"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintTop_toTopOf="@id/tv_title" />

        <View
            android:id="@id/v_line"
            android:layout_width="match_parent"
            android:layout_height="0.0dp"
            android:visibility="gone"
            app:layout_constraintTop_toBottomOf="@id/tv_title" />

        <com.transsnet.downloader.lottery.LotteryTipView
            android:id="@id/lotteryTipView"
            android:layout_width="wrap_content"
            android:layout_height="0.0dp"
            android:visibility="gone"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintTop_toBottomOf="@id/v_line" />

        <FrameLayout
            android:id="@id/fl_container"
            android:layout_width="match_parent"
            android:layout_height="0.0dp"
            android:tag="miku_blur_target"
            app:layout_constraintBottom_toBottomOf="parent"
            app:layout_constraintTop_toTopOf="parent" />

        <com.transsion.wrapperad.view.BiddingFloatingIrregularAnimationView
            android:id="@id/adFloatingView"
            android:layout_width="0.0dp"
            android:layout_height="0.0dp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="parent"
            app:layout_constraintEnd_toEndOf="parent" />
    </androidx.constraintlayout.widget.ConstraintLayout>
</com.transsion.ad.view.ScrollDetectFrameLayout>
"""


FRAGMENT_FILE_MANAGER_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="match_parent">

    <androidx.coordinatorlayout.widget.CoordinatorLayout
        android:id="@id/cl_root"
        android:tag="miku_blur_target"
        android:layout_width="0.0dp"
        android:layout_height="0.0dp"
        android:clipChildren="false"
        android:clipToPadding="false"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent">

        <androidx.viewpager2.widget.ViewPager2
            android:id="@id/view_pager"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:clipChildren="false"
            android:clipToPadding="false"
            android:overScrollMode="never" />

        <LinearLayout
            android:layout_width="0.0dp"
            android:layout_height="0.0dp"
            android:orientation="vertical"
            android:visibility="gone">

            <FrameLayout
                android:id="@id/flTopCardAd"
                android:layout_width="0.0dp"
                android:layout_height="0.0dp"
                android:visibility="gone" />

            <FrameLayout
                android:id="@id/flAppDownloadAd"
                android:layout_width="0.0dp"
                android:layout_height="0.0dp"
                android:visibility="gone" />

            <FrameLayout
                android:id="@id/flDownloadingContainer"
                android:layout_width="0.0dp"
                android:layout_height="0.0dp"
                android:visibility="gone" />

            <androidx.appcompat.widget.AppCompatTextView
                android:id="@id/tv_available_size"
                android:layout_width="0.0dp"
                android:layout_height="0.0dp"
                android:visibility="gone" />

            <net.lucode.hackware.magicindicator.MagicIndicator
                android:id="@id/magic_indicator"
                android:layout_width="0.0dp"
                android:layout_height="0.0dp"
                android:visibility="gone" />
        </LinearLayout>
    </androidx.coordinatorlayout.widget.CoordinatorLayout>

    <app.patches.ui.ProgressiveBlurHeaderView
        android:tag="24"
        android:clickable="false"
        android:focusable="false"
        android:visibility="visible"
        android:layout_width="0.0dp"
        android:layout_height="120.0dp"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent" />

    <LinearLayout
        android:tag="miku_dl_sticky_host"
        android:layout_width="0.0dp"
        android:layout_height="wrap_content"
        android:clickable="false"
        android:focusable="false"
        android:orientation="vertical"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent">

        <FrameLayout
            android:tag="miku_dl_sticky_box"
            android:layout_width="match_parent"
            android:layout_height="wrap_content"
            android:background="@android:color/transparent"
            android:clickable="false"
            android:clipChildren="false"
            android:clipToPadding="false"
            android:focusable="false"
            android:paddingStart="16.0dp"
            android:paddingTop="0.0dp"
            android:paddingEnd="16.0dp"
            android:paddingBottom="0.0dp">

            <LinearLayout
                android:tag="miku_dl_sticky_downloading"
                android:layout_width="match_parent"
                android:layout_height="44.0dp"
                android:alpha="0.0"
                android:clickable="false"
                android:clipChildren="false"
                android:focusable="false"
                android:gravity="center_vertical"
                android:minHeight="44.0dp"
                android:orientation="horizontal">

                <com.tn.lib.widget.TnTextView
                    android:tag="miku_dl_sticky_dl_title"
                    android:layout_width="wrap_content"
                    android:layout_height="wrap_content"
                    android:layout_marginEnd="8.0dp"
                    android:ellipsize="end"
                    android:fontFamily="sans-serif-medium"
                    android:gravity="start|center_vertical"
                    android:includeFontPadding="false"
                    android:letterSpacing="-0.02"
                    android:maxLines="1"
                    android:text="@string/str_downloading_title"
                    android:textColor="#fff5f5f7"
                    android:textSize="22.0sp"
                    android:textStyle="bold" />

                <androidx.appcompat.widget.AppCompatTextView
                    android:tag="miku_dl_sticky_badge"
                    style="@style/style_medium_text"
                    android:layout_width="wrap_content"
                    android:layout_height="20.0dp"
                    android:layout_marginEnd="12.0dp"
                    android:background="@drawable/bg_miku_dl_count_badge"
                    android:gravity="center"
                    android:includeFontPadding="false"
                    android:minWidth="22.0dp"
                    android:paddingStart="7.5dp"
                    android:paddingEnd="7.5dp"
                    android:textColor="#ffff6b72"
                    android:textSize="11.5sp"
                    android:visibility="gone" />

                <View
                    android:layout_width="0.0dp"
                    android:layout_height="1.0dp"
                    android:layout_weight="1.0" />

                <com.transsion.baseui.widget.GradientTextView
                    android:tag="miku_dl_sticky_manage"
                    style="@style/style_medium_small_text"
                    android:layout_width="wrap_content"
                    android:layout_height="wrap_content"
                    android:background="@null"
                    android:clickable="false"
                    android:focusable="false"
                    android:gravity="center"
                    android:includeFontPadding="false"
                    android:paddingStart="8.0dp"
                    android:paddingTop="4.0dp"
                    android:paddingEnd="0.0dp"
                    android:paddingBottom="4.0dp"
                    android:text="@string/download_title_manager"
                    android:textColor="#ffff453a"
                    android:textSize="14.0sp"
                    app:gradientTvCenterColor="#ffff453a"
                    app:gradientTvEndColor="#ffff453a"
                    app:gradientTvStartColor="#ffff453a" />
            </LinearLayout>

            <LinearLayout
                android:tag="miku_dl_sticky_downloads"
                android:layout_width="match_parent"
                android:layout_height="44.0dp"
                android:alpha="1.0"
                android:clickable="false"
                android:focusable="false"
                android:gravity="center_vertical"
                android:minHeight="44.0dp"
                android:orientation="horizontal">

                <com.tn.lib.widget.TnTextView
                    android:tag="miku_dl_sticky_dls_title"
                    android:layout_width="0.0dp"
                    android:layout_height="wrap_content"
                    android:layout_weight="1.0"
                    android:fontFamily="sans-serif-medium"
                    android:gravity="start|center_vertical"
                    android:includeFontPadding="false"
                    android:letterSpacing="-0.02"
                    android:maxLines="1"
                    android:text="@string/str_downloads"
                    android:textColor="#fff5f5f7"
                    android:textSize="22.0sp"
                    android:textStyle="bold" />

                <androidx.appcompat.widget.AppCompatTextView
                    android:tag="miku_dl_sticky_avail"
                    style="@style/style_medium_small_text"
                    android:layout_width="wrap_content"
                    android:layout_height="wrap_content"
                    android:includeFontPadding="false"
                    android:textColor="#ff9898a2"
                    android:textSize="12.5sp" />

                <com.tn.lib.widget.TnTextView
                    android:tag="miku_dl_sticky_avail_lbl"
                    style="@style/style_regular_text"
                    android:layout_width="wrap_content"
                    android:layout_height="wrap_content"
                    android:layout_marginStart="4.0dp"
                    android:includeFontPadding="false"
                    android:text="@string/available"
                    android:textColor="#ff9898a2"
                    android:textSize="12.5sp" />
            </LinearLayout>
        </FrameLayout>

        <View
            android:tag="miku_dl_sticky_feather"
            android:layout_width="match_parent"
            android:layout_height="0.0dp"
            android:visibility="gone"
            android:clickable="false"
            android:focusable="false" />
    </LinearLayout>
</androidx.constraintlayout.widget.ConstraintLayout>
"""


LAYOUT_DOWNLOADING_TITLE_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    android:clipChildren="false"
    android:paddingStart="16.0dp"
    android:paddingTop="8.0dp"
    android:paddingEnd="16.0dp"
    android:paddingBottom="10.0dp">

    <androidx.appcompat.widget.AppCompatTextView
        android:id="@id/tv_title"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:layout_marginEnd="8.0dp"
        android:ellipsize="end"
        android:fontFamily="sans-serif-medium"
        android:gravity="start|center_vertical"
        android:includeFontPadding="false"
        android:letterSpacing="-0.02"
        android:maxLines="1"
        android:text="@string/str_downloading_title"
        android:textAlignment="viewStart"
        android:textColor="#fff5f5f7"
        android:textSize="22.0sp"
        android:textStyle="bold"
        app:layout_constrainedWidth="true"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toStartOf="@+id/miku_dl_count_badge"
        app:layout_constraintHorizontal_bias="0.0"
        app:layout_constraintHorizontal_chainStyle="packed"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent" />

    <androidx.appcompat.widget.AppCompatTextView
        android:id="@+id/miku_dl_count_badge"
        style="@style/style_medium_text"
        android:layout_width="wrap_content"
        android:layout_height="20.0dp"
        android:layout_marginEnd="12.0dp"
        android:background="@drawable/bg_miku_dl_count_badge"
        android:gravity="center"
        android:includeFontPadding="false"
        android:minWidth="22.0dp"
        android:paddingStart="7.5dp"
        android:paddingEnd="7.5dp"
        android:tag="miku_dl_count_badge"
        android:textColor="#ffff6b72"
        android:textSize="11.5sp"
        android:visibility="gone"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toStartOf="@id/tv_transfer"
        app:layout_constraintStart_toEndOf="@id/tv_title"
        app:layout_constraintTop_toTopOf="parent" />

    <com.transsion.baseui.widget.GradientTextView
        android:id="@id/tv_transfer"
        style="@style/style_medium_small_text"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:background="@null"
        android:gravity="center"
        android:includeFontPadding="false"
        android:paddingStart="8.0dp"
        android:paddingTop="6.0dp"
        android:paddingEnd="0.0dp"
        android:paddingBottom="6.0dp"
        android:text="@string/download_title_manager"
        android:textColor="#ffff453a"
        android:textSize="14.0sp"
        app:gradientTvCenterColor="#ffff453a"
        app:gradientTvEndColor="#ffff453a"
        app:gradientTvStartColor="#ffff453a"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintTop_toTopOf="parent" />

    <androidx.cardview.widget.CardView
        android:id="@id/premiumProTip"
        android:layout_width="0.0dp"
        android:layout_height="0.0dp"
        android:visibility="gone"
        app:cardCornerRadius="12.0dp"
        app:cardElevation="0.0dp"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent">

        <androidx.constraintlayout.widget.ConstraintLayout
            android:layout_width="match_parent"
            android:layout_height="match_parent">

            <androidx.appcompat.widget.AppCompatImageView
                android:id="@id/premiumProBg"
                android:layout_width="0.0dp"
                android:layout_height="0.0dp"
                app:layout_constraintBottom_toBottomOf="parent"
                app:layout_constraintEnd_toEndOf="parent"
                app:layout_constraintStart_toStartOf="parent"
                app:layout_constraintTop_toTopOf="parent" />

            <androidx.appcompat.widget.AppCompatTextView
                android:id="@id/premiumProTitle"
                android:layout_width="0.0dp"
                android:layout_height="wrap_content"
                app:layout_constraintStart_toStartOf="parent"
                app:layout_constraintTop_toTopOf="parent" />

            <TextView
                android:id="@id/premiumProUnlock"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                app:layout_constraintEnd_toEndOf="parent"
                app:layout_constraintTop_toTopOf="parent" />
        </androidx.constraintlayout.widget.ConstraintLayout>
    </androidx.cardview.widget.CardView>
</androidx.constraintlayout.widget.ConstraintLayout>
"""


LAYOUT_DOWNLOAD_ITEM_COVER_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.cardview.widget.CardView
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="114.0dp"
    android:layout_height="64.0dp"
    app:cardBackgroundColor="@color/bg_01"
    app:cardCornerRadius="10.0dp"
    app:cardElevation="0.0dp">

    <TextView
        android:id="@id/textView2"
        android:layout_width="0.0dp"
        android:layout_height="0.0dp"
        android:visibility="gone" />

    <androidx.appcompat.widget.AppCompatImageView
        android:id="@id/iv_cover"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:scaleType="centerCrop" />

    <View
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:background="#30000000" />

    <androidx.appcompat.widget.AppCompatImageView
        android:layout_width="24.0dp"
        android:layout_height="24.0dp"
        app:srcCompat="@mipmap/ic_download_item_top_left_bg" />

    <androidx.appcompat.widget.AppCompatImageView
        android:id="@id/iv_type"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:layout_margin="5.0dp"
        android:tint="#ffffffff"
        app:srcCompat="@drawable/ic_tag_tv" />

    <TextView
        android:id="@id/tv_shorts"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:layout_margin="4.0dp"
        android:background="@drawable/bg_shorts_label"
        android:paddingStart="4.0dp"
        android:paddingEnd="4.0dp"
        android:text="Shorts"
        android:textColor="#ffffffff"
        android:textSize="9.0sp"
        android:visibility="gone" />

    <View
        android:layout_width="match_parent"
        android:layout_height="24.0dp"
        android:layout_gravity="bottom"
        android:background="@drawable/download_shape_iv_bottom_bg" />

    <include
        android:id="@id/layout_no_file_tips"
        layout="@layout/view_stub_local_file_delete_layout"
        android:visibility="gone" />

    <androidx.appcompat.widget.AppCompatImageView
        android:id="@id/iv_play"
        android:layout_width="0.0dp"
        android:layout_height="0.0dp"
        android:visibility="gone" />

    <ProgressBar
        android:id="@id/progress_bar"
        style="@android:style/Widget.ProgressBar.Horizontal"
        android:layout_width="match_parent"
        android:layout_height="3.0dp"
        android:layout_gravity="bottom"
        android:progressDrawable="@drawable/bg_miku_history_progress" />
</androidx.cardview.widget.CardView>
"""


ADAPTER_DOWNLOADING_ITEM_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:id="@id/cl_root"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    android:paddingStart="16.0dp"
    android:paddingTop="0.0dp"
    android:paddingEnd="16.0dp"
    android:paddingBottom="10.0dp">

    <androidx.constraintlayout.widget.ConstraintLayout
        android:id="@+id/miku_dl_card"
        android:layout_width="match_parent"
        android:layout_height="86.0dp"
        android:background="@drawable/bg_miku_media_card"
        android:padding="10.0dp"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent">

        <include
            android:id="@id/card_cover"
            layout="@layout/layout_download_item_cover"
            android:layout_width="116.0dp"
            android:layout_height="66.0dp"
            app:layout_constraintBottom_toBottomOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="parent" />

        <androidx.appcompat.widget.AppCompatTextView
            android:id="@id/tv_name"
            style="@style/style_medium_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginStart="12.0dp"
            android:layout_marginEnd="4.0dp"
            android:ellipsize="end"
            android:maxLines="1"
            android:textColor="#fff5f5f7"
            android:textSize="14.5sp"
            app:layout_constrainedWidth="true"
            app:layout_constraintEnd_toStartOf="@id/tv_ep"
            app:layout_constraintHorizontal_bias="0.0"
            app:layout_constraintHorizontal_chainStyle="packed"
            app:layout_constraintStart_toEndOf="@id/card_cover"
            app:layout_constraintTop_toTopOf="@id/card_cover" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_ep"
            style="@style/style_medium_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginEnd="6.0dp"
            android:ellipsize="end"
            android:maxLines="1"
            android:textColor="#ffd0d0dc"
            android:textSize="13.0sp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_name"
            app:layout_constraintEnd_toStartOf="@id/iv_more"
            app:layout_constraintStart_toEndOf="@id/tv_name"
            app:layout_constraintTop_toTopOf="@id/tv_name" />

        <androidx.appcompat.widget.AppCompatImageView
            android:id="@id/iv_more"
            android:layout_width="30.0dp"
            android:layout_height="30.0dp"
            android:background="@drawable/bg_miku_icon_circle"
            android:padding="8.0dp"
            android:scaleType="fitCenter"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintTop_toTopOf="parent"
            app:srcCompat="@drawable/ic_miku_dl_more_dots"
            app:tint="#ffb0b0ba" />

        <ProgressBar
            android:id="@id/pb_download"
            style="?android:progressBarStyleHorizontal"
            android:layout_width="0.0dp"
            android:layout_height="4.0dp"
            android:layout_marginStart="12.0dp"
            android:layout_marginTop="10.0dp"
            android:layout_marginEnd="10.0dp"
            android:max="100"
            android:progressDrawable="@drawable/bg_miku_dl_progress_paused"
            app:layout_constraintEnd_toStartOf="@id/iv_state_bg"
            app:layout_constraintStart_toEndOf="@id/card_cover"
            app:layout_constraintTop_toBottomOf="@id/tv_name" />

        <androidx.appcompat.widget.AppCompatTextView
            android:id="@id/tv_state_progress"
            style="@style/style_regular_text"
            android:layout_width="0.0dp"
            android:layout_height="wrap_content"
            android:layout_marginTop="8.0dp"
            android:layout_marginEnd="6.0dp"
            android:ellipsize="end"
            android:gravity="start"
            android:maxLines="1"
            android:textAlignment="viewStart"
            android:textColor="#ffb8b8c4"
            android:textSize="11.5sp"
            app:layout_constraintBottom_toBottomOf="@id/card_cover"
            app:layout_constraintEnd_toStartOf="@id/speedLimitContainer"
            app:layout_constraintStart_toStartOf="@id/pb_download"
            app:layout_constraintTop_toBottomOf="@id/pb_download" />

        <androidx.constraintlayout.widget.ConstraintLayout
            android:id="@id/speedLimitContainer"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginEnd="6.0dp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_state_progress"
            app:layout_constraintEnd_toStartOf="@id/tv_time_or_status"
            app:layout_constraintTop_toTopOf="@id/tv_state_progress">

            <androidx.appcompat.widget.AppCompatImageView
                android:id="@id/ivSpeedLimitPremium"
                android:layout_width="0.0dp"
                android:layout_height="0.0dp"
                android:visibility="gone"
                app:layout_constraintStart_toStartOf="parent"
                app:layout_constraintTop_toTopOf="parent" />

            <androidx.appcompat.widget.AppCompatTextView
                android:id="@id/tvSpeedLimitSpeed"
                style="@style/style_regular_text"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:ellipsize="end"
                android:maxLines="1"
                android:textColor="#ff9898a2"
                android:textSize="11.0sp"
                app:layout_constraintBottom_toBottomOf="parent"
                app:layout_constraintStart_toStartOf="parent"
                app:layout_constraintTop_toTopOf="parent" />
        </androidx.constraintlayout.widget.ConstraintLayout>

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_time_or_status"
            style="@style/style_regular_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:ellipsize="end"
            android:maxLines="1"
            android:text="@string/str_waiting"
            android:textColor="#ffb8b8c4"
            android:textSize="10.5sp"
            app:layout_constraintBottom_toBottomOf="@id/tv_state_progress"
            app:layout_constraintEnd_toEndOf="@id/pb_download"
            app:layout_constraintTop_toTopOf="@id/tv_state_progress" />

        <androidx.appcompat.widget.AppCompatImageView
            android:id="@id/iv_state_bg"
            android:layout_width="28.0dp"
            android:layout_height="28.0dp"
            android:background="@drawable/bg_miku_dl_circle_glass"
            android:clickable="false"
            android:focusable="false"
            android:padding="7.0dp"
            android:scaleType="centerInside"
            app:layout_constraintBottom_toBottomOf="@id/card_cover"
            app:layout_constraintEnd_toEndOf="parent"
            app:srcCompat="@drawable/ic_miku_dl_resume" />
    </androidx.constraintlayout.widget.ConstraintLayout>
</androidx.constraintlayout.widget.ConstraintLayout>
"""


ADAPTER_DOWNLOADED_ITEM_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:id="@id/cl_item_root"
    android:layout_width="match_parent"
    android:layout_height="wrap_content">

    <androidx.constraintlayout.widget.ConstraintLayout
        android:id="@+id/miku_dl_card"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:layout_marginStart="16.0dp"
        android:layout_marginTop="0.0dp"
        android:layout_marginEnd="16.0dp"
        android:layout_marginBottom="10.0dp"
        android:background="@drawable/bg_miku_media_card"
        android:padding="10.0dp"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent">

        <include
            android:id="@id/card_cover"
            layout="@layout/layout_download_item_cover"
            android:layout_width="116.0dp"
            android:layout_height="66.0dp"
            app:layout_constraintBottom_toBottomOf="parent"
            app:layout_constraintStart_toStartOf="parent"
            app:layout_constraintTop_toTopOf="parent" />

        <androidx.appcompat.widget.AppCompatTextView
            android:id="@id/tv_name"
            style="@style/style_medium_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginStart="12.0dp"
            android:layout_marginEnd="4.0dp"
            android:ellipsize="end"
            android:maxLines="1"
            android:textColor="#fff5f5f7"
            android:textSize="14.5sp"
            app:layout_constrainedWidth="true"
            app:layout_constraintBottom_toTopOf="@id/tv_file_size"
            app:layout_constraintEnd_toStartOf="@id/tv_ep"
            app:layout_constraintHorizontal_bias="0.0"
            app:layout_constraintHorizontal_chainStyle="packed"
            app:layout_constraintStart_toEndOf="@id/card_cover"
            app:layout_constraintTop_toTopOf="@id/card_cover"
            app:layout_constraintVertical_chainStyle="packed" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_ep"
            style="@style/style_medium_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginEnd="6.0dp"
            android:ellipsize="end"
            android:maxLines="1"
            android:textColor="#ffd0d0dc"
            android:textSize="13.0sp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_name"
            app:layout_constraintEnd_toStartOf="@id/iv_more"
            app:layout_constraintStart_toEndOf="@id/tv_name"
            app:layout_constraintTop_toTopOf="@id/tv_name" />

        <androidx.appcompat.widget.AppCompatImageView
            android:id="@id/iv_more"
            android:layout_width="30.0dp"
            android:layout_height="30.0dp"
            android:background="@drawable/bg_miku_icon_circle"
            android:padding="8.0dp"
            android:scaleType="fitCenter"
            app:layout_constraintEnd_toEndOf="parent"
            app:layout_constraintTop_toTopOf="parent"
            app:srcCompat="@drawable/ic_miku_dl_more_dots"
            app:tint="#ffb0b0ba" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_series_count"
            style="@style/style_regular_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textColor="#ffff6b72"
            android:textSize="11.5sp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_file_size"
            app:layout_constraintStart_toStartOf="@id/tv_name"
            app:layout_constraintTop_toTopOf="@id/tv_file_size" />

        <View
            android:id="@id/tv_series_line"
            android:layout_width="1.0dp"
            android:layout_height="8.0dp"
            android:layout_marginStart="6.0dp"
            android:background="#33ffffff"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_file_size"
            app:layout_constraintStart_toEndOf="@id/tv_series_count"
            app:layout_constraintTop_toTopOf="@id/tv_file_size" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_file_size"
            style="@style/style_regular_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginStart="6.0dp"
            android:layout_marginTop="4.0dp"
            android:textColor="#ff9898a2"
            android:textSize="11.5sp"
            app:layout_constraintBottom_toTopOf="@id/tv_read_progress"
            app:layout_constraintStart_toEndOf="@id/tv_series_line"
            app:layout_constraintTop_toBottomOf="@id/tv_name"
            app:layout_goneMarginStart="0.0dp" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_save_file_name"
            style="@style/style_regular_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginStart="6.0dp"
            android:drawableStart="@mipmap/ic_download_save_file_icon"
            android:drawablePadding="3.0dp"
            android:textColor="#ff9898a2"
            android:textSize="11.0sp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/tv_file_size"
            app:layout_constraintStart_toEndOf="@id/tv_file_size"
            app:layout_constraintTop_toTopOf="@id/tv_file_size" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_read_progress"
            style="@style/style_regular_text"
            android:layout_width="0.0dp"
            android:layout_height="wrap_content"
            android:layout_marginTop="4.0dp"
            android:layout_marginEnd="8.0dp"
            android:ellipsize="end"
            android:maxLines="1"
            android:textColor="#ffb0b0bc"
            android:textSize="11.5sp"
            app:layout_constraintBottom_toBottomOf="@id/card_cover"
            app:layout_constraintEnd_toStartOf="@+id/miku_dl_play_btn"
            app:layout_constraintStart_toStartOf="@id/tv_name"
            app:layout_constraintTop_toBottomOf="@id/tv_file_size" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_save_to"
            style="@style/style_medium_text"
            android:layout_width="wrap_content"
            android:layout_height="28.0dp"
            android:layout_marginEnd="6.0dp"
            android:background="@drawable/bg_miku_dl_save_pill"
            android:gravity="center"
            android:paddingStart="12.0dp"
            android:paddingEnd="12.0dp"
            android:text="@string/download_save_to_dot"
            android:textColor="#fff5f5f7"
            android:textSize="12.0sp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/card_cover"
            app:layout_constraintEnd_toEndOf="parent" />

        <com.tn.lib.widget.TnTextView
            android:id="@id/tv_btn"
            android:layout_width="0.0dp"
            android:layout_height="0.0dp"
            android:visibility="gone"
            app:layout_constraintBottom_toBottomOf="@id/card_cover"
            app:layout_constraintEnd_toEndOf="parent" />

        <androidx.appcompat.widget.AppCompatImageView
            android:id="@+id/miku_dl_play_btn"
            android:layout_width="28.0dp"
            android:layout_height="28.0dp"
            android:background="@drawable/bg_miku_play_circle"
            android:clickable="true"
            android:focusable="true"
            android:padding="8.5dp"
            android:scaleType="fitCenter"
            android:tag="miku_dl_play_btn"
            app:layout_constraintBottom_toBottomOf="@id/card_cover"
            app:layout_constraintEnd_toEndOf="parent"
            app:srcCompat="@drawable/ic_home_watch_play" />
    </androidx.constraintlayout.widget.ConstraintLayout>
</androidx.constraintlayout.widget.ConstraintLayout>
"""


ACTIVITY_DOWNLOAD_SERIES_LIST_XML = """<?xml version="1.0" encoding="utf-8"?>
<androidx.appcompat.widget.LinearLayoutCompat
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:background="@color/bg_01"
    android:fitsSystemWindows="false"
    android:orientation="vertical">

    <com.tn.lib.view.TitleLayout
        android:id="@id/title_layout"
        android:layout_width="0.0dp"
        android:layout_height="0.0dp"
        android:visibility="gone"
        app:showLine="false"
        app:titleGravity="start" />

    <FrameLayout
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:tag="miku_series_host">

        <FrameLayout
            android:id="@id/container"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:tag="miku_blur_target" />
    </FrameLayout>
</androidx.appcompat.widget.LinearLayoutCompat>
"""


ADAPTER_DOWNLOAD_ITEM_ALL_EP_XML = """<?xml version="1.0" encoding="utf-8"?>
<FrameLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="64.0dp"
    android:paddingStart="12.0dp"
    android:paddingEnd="12.0dp">

    <com.noober.background.view.BLView
        android:id="@id/v_all_ep_btn"
        android:layout_width="match_parent"
        android:layout_height="44.0dp"
        android:layout_gravity="center"
        android:background="@drawable/bg_miku_dl_save_pill" />

    <com.tn.lib.widget.TnTextView
        android:id="@id/tv_all_episodes"
        style="@style/style_medium_text"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:layout_gravity="center"
        android:drawablePadding="4.0dp"
        android:text="@string/download_series_all_episodes"
        android:textColor="#fff5f5f7"
        android:textSize="13.5sp"
        app:drawableEndCompat="@drawable/libui_ic_medium_arrow_right" />
</FrameLayout>
"""


FRAGMENT_DOWNLOAD_LIST_XML = """<?xml version="1.0" encoding="utf-8"?>
<LinearLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:id="@id/ll_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:clipChildren="false"
    android:clipToPadding="false"
    android:orientation="vertical">

    <FrameLayout
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:clipChildren="false"
        android:clipToPadding="false">

        <androidx.recyclerview.widget.RecyclerView
            android:id="@id/recycler_view"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:clipChildren="false"
            android:clipToPadding="false"
            android:overScrollMode="never"
            app:adv_layout_empty="@layout/download_empty_default"
            app:adv_layout_error="@layout/download_empty_default"
            app:layout_constraintBottom_toBottomOf="parent"
            app:layout_constraintTop_toBottomOf="@id/tv_title" />

        <androidx.core.widget.NestedScrollView
            android:id="@id/sv_empty_root"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:clipChildren="false"
            android:clipToPadding="false"
            android:overScrollMode="never"
            android:visibility="gone">

            <LinearLayout
                android:layout_width="match_parent"
                android:layout_height="match_parent"
                android:orientation="vertical">

                <FrameLayout
                    android:id="@id/fl_empty_root"
                    android:layout_width="match_parent"
                    android:layout_height="wrap_content" />

                <com.transsnet.downloader.widget.DownloadPanelForYouFootView
                    android:id="@id/foot_for_you"
                    android:layout_width="match_parent"
                    android:layout_height="wrap_content" />
            </LinearLayout>
        </androidx.core.widget.NestedScrollView>
    </FrameLayout>
</LinearLayout>
"""


MIKU_INLINE_DOWNLOADS_HEADER_XML = """<?xml version="1.0" encoding="utf-8"?>
<LinearLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    android:clipChildren="false"
    android:clipToPadding="false"
    android:orientation="vertical"
    android:paddingStart="16.0dp"
    android:paddingTop="0.0dp"
    android:paddingEnd="16.0dp"
    android:paddingBottom="18.0dp"
    android:tag="miku_inline_dl_header">

    <LinearLayout
        android:layout_width="match_parent"
        android:layout_height="44.0dp"
        android:gravity="center_vertical"
        android:minHeight="44.0dp"
        android:orientation="horizontal">

        <com.tn.lib.widget.TnTextView
            android:tag="miku_inline_dls_title"
            android:layout_width="0.0dp"
            android:layout_height="wrap_content"
            android:layout_weight="1.0"
            android:fontFamily="sans-serif-medium"
            android:gravity="start|center_vertical"
            android:includeFontPadding="false"
            android:letterSpacing="-0.02"
            android:maxLines="1"
            android:text="@string/str_downloads"
            android:textColor="#fff5f5f7"
            android:textSize="22.0sp"
            android:textStyle="bold" />

        <androidx.appcompat.widget.AppCompatTextView
            android:tag="miku_inline_dls_avail"
            style="@style/style_medium_small_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:includeFontPadding="false"
            android:textColor="#ff9898a2"
            android:textSize="12.5sp" />

        <com.tn.lib.widget.TnTextView
            android:tag="miku_inline_dls_avail_lbl"
            style="@style/style_regular_text"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginStart="4.0dp"
            android:includeFontPadding="false"
            android:text="@string/available"
            android:textColor="#ff9898a2"
            android:textSize="12.5sp" />
    </LinearLayout>
</LinearLayout>
"""


LAYOUT_FILES: Dict[str, str] = {
    "fragment_download_main.xml": FRAGMENT_DOWNLOAD_MAIN_XML,
    "fragment_file_manager.xml": FRAGMENT_FILE_MANAGER_XML,
    "fragment_download_list.xml": FRAGMENT_DOWNLOAD_LIST_XML,
    "miku_inline_downloads_header.xml": MIKU_INLINE_DOWNLOADS_HEADER_XML,
    "layout_downloading_title.xml": LAYOUT_DOWNLOADING_TITLE_XML,
    "layout_download_item_cover.xml": LAYOUT_DOWNLOAD_ITEM_COVER_XML,
    "adapter_downloading_item.xml": ADAPTER_DOWNLOADING_ITEM_XML,
    "adapter_downloaded_item.xml": ADAPTER_DOWNLOADED_ITEM_XML,
    "activity_download_series_list.xml": ACTIVITY_DOWNLOAD_SERIES_LIST_XML,
    "adapter_download_item_all_ep.xml": ADAPTER_DOWNLOAD_ITEM_ALL_EP_XML,
}


def _find_smali(decompiled_dir: str, rel_suffix: str) -> str | None:
    """Locate a smali file matching *rel_suffix* across any smali* root."""
    if not os.path.isdir(decompiled_dir):
        return None
    for entry in sorted(os.listdir(decompiled_dir)):
        if entry == "smali" or entry.startswith("smali_classes"):
            candidate = os.path.join(decompiled_dir, entry, rel_suffix)
            if os.path.isfile(candidate):
                return candidate
    return None


def _read(path: str) -> str:
    with open(path, "r", encoding="utf-8") as fh:
        return fh.read()


def _write(path: str, content: str) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(content)


def _patch_method_tail(
    content: str,
    method_sig_regex: str,
    helper_call: str,
    min_locals: int | None = None,
) -> tuple[str, bool]:
    """Inject *helper_call* right before return-void of matching method."""
    m = re.search(method_sig_regex + r"[\s\S]*?\.end method", content)
    if not m:
        return content, False
    block = m.group(0)
    if MARKER in block:
        return content, False

    if min_locals is not None:
        block = re.sub(
            r"(\.locals\s+)(\d+)",
            lambda lm: f"{lm.group(1)}{max(int(lm.group(2)), min_locals)}",
            block,
            count=1,
        )

    idx = block.rfind("    return-void")
    if idx < 0:
        return content, False

    new_block = block[:idx] + helper_call + "\n\n" + block[idx:]
    return content[: m.start()] + new_block + content[m.end() :], True


def _patch_download_main_fragment(decompiled_dir: str) -> bool:
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadMainFragment.smali"
    )
    if not path:
        return False
    content = _read(path)
    changed = False

    if "DownloadsUiHelper;->setupDownloadMain" not in content:
        hook_init = (
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/BaseFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v1\n\n"
            "    check-cast v1, Lpy/w;\n\n"
            "    const/4 v2, 0x0\n\n"
            "    const/4 v3, 0x0\n\n"
            "    const/4 v4, 0x0\n\n"
            "    if-eqz v1, :miku_dl_no_vb\n\n"
            "    iget-object v2, v1, Lpy/w;->c:Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    iget-object v3, v1, Lpy/w;->e:Landroid/widget/FrameLayout;\n\n"
            "    iget-object v4, v1, Lpy/w;->f:Landroidx/appcompat/widget/AppCompatImageView;\n\n"
            "    :miku_dl_no_vb\n"
            "    invoke-static {p0, v0, v2, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->setupDownloadMain("
            "Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V"
        )
        content, did = _patch_method_tail(
            content,
            r"\.method public initView\(Landroid/view/View;Landroid/os/Bundle;\)V",
            hook_init,
            min_locals=5,
        )
        changed = changed or did

    sync_hook = (
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->syncMainOled(Ljava/lang/Object;Landroid/view/View;)V"
    )
    for sig in (
        r"\.method public onResume\(\)V",
        r"\.method public onHiddenChanged\(Z\)V",
    ):
        m = re.search(sig + r"[\s\S]*?\.end method", content)
        if m and "DownloadsUiHelper;->syncMainOled" not in m.group(0):
            content, did = _patch_method_tail(content, sig, sync_hook, min_locals=1)
            changed = changed or did

    if changed:
        _write(path, content)

    # Throttle high-frequency progress callbacks in DownloadingListFragment$b.h (~2 updates/sec)
    cb_path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadingListFragment$b.smali"
    )
    if cb_path:
        cb_txt = _read(cb_path)
        if "DownloadsUiHelper;->shouldDispatchDownloadingUpdate" not in cb_txt:
            cb_anchor = (
                "    const-string v0, \"bean\"\n\n"
                "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V"
            )
            if cb_anchor in cb_txt:
                cb_hook = (
                    cb_anchor
                    + "\n\n"
                    + "    const/4 v0, 0x2\n\n"
                    + "    if-ne p2, v0, :cond_miku_allow_tick\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    if-nez v0, :cond_miku_has_res_id\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    :cond_miku_has_res_id\n"
                    + "    invoke-static {v0, p2}, Lapp/patches/ui/DownloadsUiHelper;->shouldDispatchDownloadingUpdate(Ljava/lang/String;I)Z\n\n"
                    + "    move-result v0\n\n"
                    + "    if-nez v0, :cond_miku_allow_tick\n\n"
                    + "    return-void\n\n"
                    + "    :cond_miku_allow_tick"
                )
                cb_txt = cb_txt.replace(cb_anchor, cb_hook, 1)
                _write(cb_path, cb_txt)
                changed = True

    return changed


def _patch_file_manager_fragment(decompiled_dir: str) -> bool:
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/FileManagerFragment.smali"
    )
    if not path:
        return False
    content = _read(path)
    changed = False

    content, did1 = _patch_method_tail(
        content,
        r"\.method public initView\(Landroid/view/View;Landroid/os/Bundle;\)V",
        "    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->setupFileManager(Ljava/lang/Object;Landroid/view/View;)V",
    )
    changed = changed or did1

    target = "    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V"
    if "DownloadsUiHelper;->updateStoragePill" not in content and target in content:
        replacement = (
            target
            + "\n\n"
            + "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;\n\n"
            + "    move-result-object v2\n\n"
            + "    invoke-static {p0, v2, v0}, Lapp/patches/ui/DownloadsUiHelper;->updateStoragePill("
            + "Ljava/lang/Object;Landroid/view/View;Ljava/lang/CharSequence;)V"
        )
        content = content.replace(target, replacement, 1)
        changed = True

    show_anchor = "    invoke-static {p1}, Ljg/c;->k(Landroid/view/View;)V"
    if "DownloadsUiHelper;->showDownloadingContainerAnimated" not in content and show_anchor in content:
        content = content.replace(
            show_anchor,
            "    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->showDownloadingContainerAnimated(Landroid/view/View;)V",
            1,
        )
        changed = True

    hide_anchor = "    invoke-static {p0}, Ljg/c;->g(Landroid/view/View;)V"
    if "DownloadsUiHelper;->hideDownloadingContainerAnimated" not in content and hide_anchor in content:
        content = content.replace(
            hide_anchor,
            "    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->hideDownloadingContainerAnimated(Landroid/view/View;)V",
            1,
        )
        changed = True

    if changed:
        _write(path, content)

    # Throttle high-frequency progress callbacks in DownloadingListFragment$b.h (~2 updates/sec)
    cb_path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadingListFragment$b.smali"
    )
    if cb_path:
        cb_txt = _read(cb_path)
        if "DownloadsUiHelper;->shouldDispatchDownloadingUpdate" not in cb_txt:
            cb_anchor = (
                "    const-string v0, \"bean\"\n\n"
                "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V"
            )
            if cb_anchor in cb_txt:
                cb_hook = (
                    cb_anchor
                    + "\n\n"
                    + "    const/4 v0, 0x2\n\n"
                    + "    if-ne p2, v0, :cond_miku_allow_tick\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    if-nez v0, :cond_miku_has_res_id\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    :cond_miku_has_res_id\n"
                    + "    invoke-static {v0, p2}, Lapp/patches/ui/DownloadsUiHelper;->shouldDispatchDownloadingUpdate(Ljava/lang/String;I)Z\n\n"
                    + "    move-result v0\n\n"
                    + "    if-nez v0, :cond_miku_allow_tick\n\n"
                    + "    return-void\n\n"
                    + "    :cond_miku_allow_tick"
                )
                cb_txt = cb_txt.replace(cb_anchor, cb_hook, 1)
                _write(cb_path, cb_txt)
                changed = True

    return changed


def _patch_downloading_list_fragment(decompiled_dir: str) -> bool:
    changed = False
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadingListFragment.smali"
    )
    if path:
        content = _read(path)
        file_changed = False

        if "DownloadsUiHelper;->styleDownloadingHeader" not in content:
            anchor = "    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V"
            if anchor in content:
                replacement = (
                    anchor
                    + "\n\n"
                    + "    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadingHeader(Landroid/view/View;)V"
                )
                content = content.replace(anchor, replacement, 1)
                file_changed = True

        if "DownloadsUiHelper;->syncDownloadingCountBadge" not in content:
            v1_re = re.compile(
                r"(\.method private final v1\(Ljava/util/List;\)V[\s\S]*?"
                r"invoke-virtual \{v0, p1\}, Landroid/widget/TextView;->setText\(Ljava/lang/CharSequence;\)V)"
            )
            new_content, n = v1_re.subn(
                r"\g<1>\n\n    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadingCountBadge(Landroid/view/View;)V",
                content,
                count=1,
            )
            if n > 0:
                content = new_content
                file_changed = True

        if "DownloadsUnifiedHelper;->registerDownloadingListFragment" not in content:
            content, did_reg = _patch_method_tail(
                content,
                r"\.method public initViewData\(\)V",
                "    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->registerDownloadingListFragment(Lcom/transsnet/downloader/fragment/DownloadingListFragment;)V",
            )
            file_changed = file_changed or did_reg

        if file_changed:
            _write(path, content)
            changed = True

    # Throttle high-frequency progress callbacks in DownloadingListFragment$b.h (~2 updates/sec)
    cb_path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadingListFragment$b.smali"
    )
    if cb_path:
        cb_txt = _read(cb_path)
        cb_changed = False
        if "DownloadsUiHelper;->shouldDispatchDownloadingUpdate" not in cb_txt:
            cb_anchor = (
                "    const-string v0, \"bean\"\n\n"
                "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V"
            )
            if cb_anchor in cb_txt:
                cb_hook = (
                    cb_anchor
                    + "\n\n"
                    + "    const/4 v0, 0x2\n\n"
                    + "    if-ne p2, v0, :cond_miku_allow_tick\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    if-nez v0, :cond_miku_has_res_id\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    :cond_miku_has_res_id\n"
                    + "    invoke-static {v0, p2}, Lapp/patches/ui/DownloadsUiHelper;->shouldDispatchDownloadingUpdate(Ljava/lang/String;I)Z\n\n"
                    + "    move-result v0\n\n"
                    + "    if-nez v0, :cond_miku_allow_tick\n\n"
                    + "    return-void\n\n"
                    + "    :cond_miku_allow_tick"
                )
                cb_txt = cb_txt.replace(cb_anchor, cb_hook, 1)
                cb_changed = True

        if "DownloadsUnifiedHelper;->dispatchDownloadingTick" not in cb_txt and ":cond_miku_allow_tick" in cb_txt:
            cb_txt = cb_txt.replace(
                "    :cond_miku_allow_tick",
                "    :cond_miku_allow_tick\n"
                "    invoke-static {p1, p2}, Lapp/patches/ui/DownloadsUnifiedHelper;->dispatchDownloadingTick(Lcom/transsion/baselib/db/download/DownloadBean;I)V",
                1,
            )
            cb_changed = True

        if cb_changed:
            _write(cb_path, cb_txt)
            changed = True

    return changed


def _patch_adapter_k(decompiled_dir: str) -> bool:
    path = _find_smali(decompiled_dir, "com/transsnet/downloader/adapter/k.smali")
    if not path:
        return False
    content = _read(path)
    changed = False

    if "Lapp/patches/ui/InlineDownloadsProvider;" not in content:
        reg_anchor = (
            "    new-instance v0, Lly/c;\n\n"
            "    invoke-direct {v0, p1}, Lly/c;-><init>(Lcom/transsnet/downloader/viewmodel/DownloadViewModel;)V\n\n"
            "    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/BaseProviderMultiAdapter;->F1(Lcom/chad/library/adapter/base/provider/BaseItemProvider;)V"
        )
        if reg_anchor in content:
            content = content.replace(
                reg_anchor,
                reg_anchor
                + "\n\n"
                + "    new-instance v0, Lapp/patches/ui/InlineDownloadsProvider;\n\n"
                + "    invoke-direct {v0}, Lapp/patches/ui/InlineDownloadsProvider;-><init>()V\n\n"
                + "    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/BaseProviderMultiAdapter;->F1(Lcom/chad/library/adapter/base/provider/BaseItemProvider;)V",
                1,
            )
            changed = True

    if "DownloadsUnifiedHelper;->isInlineHeader" not in content:
        n1_anchor = (
            "    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;\n\n"
            "    move-result-object p1\n\n"
            "    check-cast p1, Lcom/transsion/baselib/db/download/DownloadBean;"
        )
        if n1_anchor in content:
            content = content.replace(
                n1_anchor,
                n1_anchor
                + "\n\n"
                + "    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z\n\n"
                + "    move-result p2\n\n"
                + "    if-eqz p2, :cond_miku_not_inline_hdr\n\n"
                + "    const/16 p1, 0x64\n\n"
                + "    return p1\n\n"
                + "    :cond_miku_not_inline_hdr",
                1,
            )
            changed = True

    if changed:
        _write(path, content)
    return changed


def _patch_downloaded_base_fragment(decompiled_dir: str) -> bool:
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadedBaseFragment.smali"
    )
    if not path:
        return False
    content = _read(path)
    changed = False

    if "DownloadsUiHelper;->styleDownloadedRecycler" not in content:
        hook = (
            "    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lpy/v;\n\n"
            "    if-eqz v0, :miku_dl_no_rv\n\n"
            "    iget-object v0, v0, Lpy/v;->e:Landroidx/recyclerview/widget/RecyclerView;\n\n"
            "    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadedRecycler(Ljava/lang/Object;Landroid/view/View;)V\n\n"
            "    :miku_dl_no_rv"
        )
        content, did = _patch_method_tail(
            content,
            r"\.method public initViewData\(\)V",
            hook,
            min_locals=2,
        )
        changed = changed or did

    if "DownloadsUnifiedHelper;->handleChildClick" not in content:
        m_o0 = re.search(r"\.method public o0\(Lcom/transsnet/downloader/adapter/k;\)V[\s\S]*?\.end method", content)
        if m_o0:
            blk = m_o0.group(0)
            old_o0 = (
                "    sget v0, Lcom/transsnet/downloader/R$id;->iv_more:I\n\n"
                "    filled-new-array {v0}, [I\n\n"
                "    move-result-object v0"
            )
            if old_o0 in blk:
                blk = re.sub(
                    r"(\.locals\s+)(\d+)",
                    lambda lm: f"{lm.group(1)}{max(int(lm.group(2)), 2)}",
                    blk,
                    count=1,
                )
                blk = blk.replace(
                    old_o0,
                    "    instance-of v0, p0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;\n\n"
                    "    if-eqz v0, :cond_miku_not_dl_ids\n\n"
                    "    sget v0, Lcom/transsnet/downloader/R$id;->iv_more:I\n\n"
                    "    sget v1, Lcom/transsnet/downloader/R$id;->iv_cover:I\n\n"
                    "    filled-new-array {v0, v1}, [I\n\n"
                    "    move-result-object v0\n\n"
                    "    goto :goto_miku_reg_ids\n\n"
                    "    :cond_miku_not_dl_ids\n"
                    "    sget v0, Lcom/transsnet/downloader/R$id;->iv_more:I\n\n"
                    "    filled-new-array {v0}, [I\n\n"
                    "    move-result-object v0\n\n"
                    "    :goto_miku_reg_ids",
                    1,
                )
                content = content[: m_o0.start()] + blk + content[m_o0.end() :]
                changed = True

        click_anchor = (
            "    const-string v0, \"view\"\n\n"
            "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V"
        )
        for method_name, helper_fn in (
            ("A0", "handleChildClick"),
            ("B0", "handleItemClick"),
            ("C0", "handleLongClick"),
        ):
            m_fn = re.search(
                rf"\.method public {method_name}\(Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I\)V[\s\S]*?\.end method",
                content,
            )
            if m_fn and click_anchor in m_fn.group(0):
                blk = m_fn.group(0).replace(
                    click_anchor,
                    click_anchor
                    + "\n\n"
                    + f"    invoke-static {{p0, p1, p2, p3}}, Lapp/patches/ui/DownloadsUnifiedHelper;->{helper_fn}(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)Z\n\n"
                    + f"    move-result v0\n\n"
                    + f"    if-eqz v0, :cond_miku_{method_name}_pass\n\n"
                    + "    return-void\n\n"
                    + f"    :cond_miku_{method_name}_pass",
                    1,
                )
                content = content[: m_fn.start()] + blk + content[m_fn.end() :]
                changed = True

    if changed:
        _write(path, content)
    return changed


def _patch_downloaded_list_empty_view(decompiled_dir: str) -> bool:
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadedListFragment.smali"
    )
    if not path:
        return False
    content = _read(path)
    if "DownloadsUiHelper;->createDownloadsEmptyView" in content:
        return False

    pattern = re.compile(
        r"(\.method public getEmptyView\(Z\)Landroid/view/View;\s+\.locals \d+[\s\S]*?"
        r"if-nez p1, :cond_0\n\n)"
        r"([\s\S]*?)"
        r"(\n\s*invoke-virtual \{p0, p1\}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->f1\(Landroid/view/View;\)V)"
    )
    m = pattern.search(content)
    if not m:
        return False

    replacement_mid = (
        "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;\n\n"
        "    move-result-object v0\n\n"
        "    sget p1, Lcom/transsnet/downloader/R$string;->download_no_historical_tips:I\n\n"
        "    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;\n\n"
        "    move-result-object v5\n\n"
        "    sget p1, Lcom/transsnet/downloader/R$string;->download_empty_find_free_source:I\n\n"
        "    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    new-instance v1, Lcom/transsnet/downloader/fragment/k5;\n\n"
        "    invoke-direct {v1, p0}, Lcom/transsnet/downloader/fragment/k5;-><init>(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V\n\n"
        "    invoke-static {v0, v1, v5, v2}, Lapp/patches/ui/DownloadsUiHelper;->createDownloadsEmptyView("
        "Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;\n\n"
        "    move-result-object p1\n"
    )
    new_content = content[: m.start()] + m.group(1) + replacement_mid + m.group(3) + content[m.end() :]

    submit_anchor = (
        "    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->onDownloadedListSubmit(Ljava/lang/Object;Ljava/util/List;)V\n\n"
        "    invoke-virtual {p0, p1}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->D0(Ljava/util/List;)V"
    )
    bare_submit_anchor = (
        "    invoke-virtual {p0, p1}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->D0(Ljava/util/List;)V"
    )
    if "DownloadsPerfHelper;->precomputeAndSubmit" not in new_content:
        if submit_anchor in new_content:
            new_content = new_content.replace(
                submit_anchor,
                "    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsPerfHelper;->precomputeAndSubmit(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Ljava/util/List;)V",
                1,
            )
        elif bare_submit_anchor in new_content:
            new_content = new_content.replace(
                bare_submit_anchor,
                "    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsPerfHelper;->precomputeAndSubmit(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Ljava/util/List;)V",
                1,
            )

    if "DownloadsUnifiedHelper;->registerDownloadedListFragment" not in new_content:
        new_content, _ = _patch_method_tail(
            new_content,
            r"\.method public initViewModel\(\)V",
            "    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->registerDownloadedListFragment(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V",
        )

    _write(path, new_content)
    return True


def _patch_download_list_base_fragment(decompiled_dir: str) -> bool:
    changed = False
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadListBaseFragment.smali"
    )
    if path:
        content = _read(path)
        file_changed = False
        for prot_sig, pub_sig in (
            (".method protected final r0()Lcom/transsnet/downloader/adapter/k;", ".method public final r0()Lcom/transsnet/downloader/adapter/k;"),
            (".method protected final s0()Lcom/transsnet/downloader/viewmodel/DownloadViewModel;", ".method public final s0()Lcom/transsnet/downloader/viewmodel/DownloadViewModel;"),
        ):
            if prot_sig in content:
                content = content.replace(prot_sig, pub_sig, 1)
                file_changed = True
        old_submit = (
            "    check-cast p1, Ljava/util/Collection;\n\n"
            "    invoke-virtual {v0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1(Ljava/util/Collection;)V"
        )
        if old_submit in content:
            # Ensure D0 has .locals >= 2
            m_d0 = re.search(
                r"\.method public D0\(Ljava/util/List;\)V[\s\S]*?\.end method", content
            )
            if m_d0:
                block = m_d0.group(0)
                block = re.sub(
                    r"(\.locals\s+)(\d+)",
                    lambda lm: f"{lm.group(1)}{max(int(lm.group(2)), 2)}",
                    block,
                    count=1,
                )
                new_submit = (
                    "    if-eqz p1, :cond_miku_diff_null\n\n"
                    "    new-instance v1, Ljava/util/ArrayList;\n\n"
                    "    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V\n\n"
                    "    goto :goto_miku_diff_go\n\n"
                    "    :cond_miku_diff_null\n"
                    "    const/4 v1, 0x0\n\n"
                    "    :goto_miku_diff_go\n"
                    "    new-instance p1, Lapp/patches/ui/DownloadsUnifiedHelper$CommitRunnable;\n\n"
                    "    invoke-direct {p1, p0}, Lapp/patches/ui/DownloadsUnifiedHelper$CommitRunnable;-><init>(Ljava/lang/Object;)V\n\n"
                    "    invoke-virtual {v0, v1, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->V0(Ljava/util/List;Ljava/lang/Runnable;)V"
                )
                block = block.replace(old_submit, new_submit, 1)
                content = content[: m_d0.start()] + block + content[m_d0.end() :]
                file_changed = True

        # Invalidate cached precomputed item meta when LocalVideoEvent updates readProgress/duration
        lv_anchor = "    invoke-virtual {p1}, Lcom/transsnet/flow/event/sync/event/LocalVideoEvent;->getRefreshItemAll()Z"
        if "DownloadsPerfHelper;->invalidateBean" not in content and lv_anchor in content:
            content = content.replace(
                lv_anchor,
                "    invoke-static {v0}, Lapp/patches/ui/DownloadsPerfHelper;->invalidateBean(Lcom/transsion/baselib/db/download/DownloadBean;)V\n\n"
                + lv_anchor,
                1,
            )
            file_changed = True

        if file_changed:
            _write(path, content)
            changed = True

    diff_path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadListBaseFragment$a.smali"
    )
    if diff_path:
        diff_txt = _read(diff_path)
        diff_changed = False
        if "getChangePayload" not in diff_txt:
            diff_txt = diff_txt + (
                "\n.method public bridge synthetic getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;\n"
                "    .locals 0\n\n"
                "    return-object p2\n"
                ".end method\n"
            )
            diff_changed = True
        if "DownloadsUnifiedHelper;->isInlineHeader" not in diff_txt:
            hdr_anchor = (
                "    const-string v0, \"newItem\"\n\n"
                "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
                "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I"
            )
            if hdr_anchor in diff_txt:
                diff_txt = diff_txt.replace(
                    hdr_anchor,
                    "    const-string v0, \"newItem\"\n\n"
                    "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
                    "    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :cond_miku_not_hdr_c\n\n"
                    "    invoke-static {p2}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z\n\n"
                    "    move-result v0\n\n"
                    "    if-eqz v0, :cond_miku_hdr_c_false\n\n"
                    "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSizeFormat()Ljava/lang/String;\n\n"
                    "    move-result-object p1\n\n"
                    "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->getSizeFormat()Ljava/lang/String;\n\n"
                    "    move-result-object p2\n\n"
                    "    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->c(Ljava/lang/Object;Ljava/lang/Object;)Z\n\n"
                    "    move-result p1\n\n"
                    "    return p1\n\n"
                    "    :cond_miku_hdr_c_false\n"
                    "    const/4 p1, 0x0\n\n"
                    "    return p1\n\n"
                    "    :cond_miku_not_hdr_c\n"
                    "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I",
                    1,
                )
                diff_changed = True
        if diff_changed:
            _write(diff_path, diff_txt)
            changed = True

    return changed


def _patch_downloading_provider(decompiled_dir: str) -> bool:
    path = _find_smali(decompiled_dir, "ly/g.smali")
    if not path:
        return False
    content = _read(path)
    changed = False

    # Strip redundant drawable/icon resets in B() that cause requestLayout() every progress tick;
    # DownloadsUiHelper.styleDownloadingItem sets and caches them by (status, preDownload).
    old_pb_pause = (
        "    iget-object v5, v1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
        "    move-result-object v5\n\n"
        "    sget v6, Lcom/transsnet/downloader/R$drawable;->bg_progress_bar_pause:I\n\n"
        "    invoke-static {v5, v6}, Landroidx/core/content/b;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;\n\n"
        "    move-result-object v5\n\n"
        "    invoke-virtual {v15, v5}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V\n\n"
    )
    if old_pb_pause in content:
        content = content.replace(old_pb_pause, "", 1)
        changed = True

    old_pb_active = (
        "    iget-object v6, v1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
        "    move-result-object v6\n\n"
        "    if-eqz v14, :cond_4\n\n"
        "    sget v15, Lcom/transsnet/downloader/R$drawable;->bg_progress_bar_svip:I\n\n"
        "    goto :goto_1\n\n"
        "    :cond_4\n"
        "    sget v15, Lcom/transsnet/downloader/R$drawable;->bg_progress_bar_pause:I\n\n"
        "    :goto_1\n"
        "    invoke-static {v6, v15}, Landroidx/core/content/b;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;\n\n"
        "    move-result-object v6\n\n"
        "    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V\n\n"
    )
    if old_pb_active in content:
        content = content.replace(old_pb_active, "", 1)
        changed = True

    old_state_icons = (
        "    :cond_10\n"
        "    sget v3, Lcom/transsnet/downloader/R$id;->iv_state_bg:I\n\n"
        "    invoke-virtual {v1, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v3\n\n"
        "    check-cast v3, Landroidx/appcompat/widget/AppCompatImageView;\n\n"
        "    sget v4, Lcom/transsnet/downloader/R$mipmap;->ic_download_downloading:I\n\n"
        "    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V\n\n"
        "    goto :goto_9\n\n"
        "    :cond_11\n"
        "    sget v3, Lcom/transsnet/downloader/R$id;->iv_state_bg:I\n\n"
        "    invoke-virtual {v1, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
        "    move-result-object v3\n\n"
        "    check-cast v3, Landroidx/appcompat/widget/AppCompatImageView;\n\n"
        "    sget v4, Lcom/transsnet/downloader/R$mipmap;->ic_download_pause:I\n\n"
        "    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V"
    )
    if old_state_icons in content:
        content = content.replace(old_state_icons, "    :cond_10\n    :cond_11", 1)
        changed = True

    if "DownloadsUiHelper;->styleDownloadingItem" not in content:
        hook = (
            "    move-object/from16 v1, p1\n\n"
            "    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
            "    invoke-virtual/range {p2 .. p2}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I\n\n"
            "    move-result v2\n\n"
            "    invoke-virtual/range {p2 .. p2}, Lcom/transsion/baselib/db/download/DownloadBean;->isPreDownload()Z\n\n"
            "    move-result v3\n\n"
            "    invoke-static {v1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadingItem(Landroid/view/View;IZ)V"
        )
        content, did = _patch_method_tail(
            content,
            r"\.method private final B\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;\)V",
            hook,
        )
        changed = changed or did

    # Prevent ly/g.B() from tinting Paused (status 4) red with error_50;
    # DownloadsUiHelper.styleDownloadingItem applies grey for Paused and red for Failed.
    old_paused_color = (
        "    :cond_9\n"
        "    iget v3, v0, Lly/g;->g:I\n\n"
        "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object v4\n\n"
        "    sget v3, Lcom/tn/lib/widget/R$color;->error_50:I\n\n"
        "    goto :goto_6"
    )
    new_paused_color = (
        "    :cond_9\n"
        "    iget v3, v0, Lly/g;->g:I\n\n"
        "    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;\n\n"
        "    move-result-object v4\n\n"
        "    sget v3, Lcom/tn/lib/widget/R$color;->text_02:I\n\n"
        "    goto :goto_6"
    )
    if old_paused_color in content:
        content = content.replace(old_paused_color, new_paused_color, 1)
        changed = True

    # Prevent ly/g.z() from re-applying 12dp/16dp bottomMargin to card_cover after styleDownloadingItem
    old_cover_margin = (
        "    if-ne v3, v4, :cond_3\n\n"
        "    const/16 v3, 0x10\n\n"
        "    :goto_1\n"
        "    invoke-static {v3}, Ldk/a;->b(I)I\n\n"
        "    move-result v3\n\n"
        "    goto :goto_2\n\n"
        "    :cond_3\n"
        "    const/16 v3, 0xc\n\n"
        "    goto :goto_1\n\n"
        "    :goto_2\n"
        "    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I\n\n"
        "    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V"
    )
    new_cover_margin = (
        "    const/4 v3, 0x0\n\n"
        "    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I\n\n"
        "    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V"
    )
    if old_cover_margin in content:
        content = content.replace(old_cover_margin, new_cover_margin, 1)
        changed = True

    # Route cover loading through DownloadsPerfHelper (exact 116x66dp, memory + disk cache)
    old_cover_call = (
        "    invoke-static {v2, v3, v1, v4}, Lcom/transsnet/downloader/adapter/DownloadedHolderKt;->a("
        "Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V"
    )
    if old_cover_call in content:
        content = content.replace(
            old_cover_call,
            "    invoke-static {v2, v3, v1, v4}, Lapp/patches/ui/DownloadsPerfHelper;->loadCover("
            "Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V",
            1,
        )
        changed = True

    # Add temporary MikuBindPerf timing around Downloading full & payload binds (keep .locals unchanged)
    m_z = re.search(
        r"\.method public z\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;"
        r"Lcom/transsion/baselib/db/download/DownloadBean;\)V[\s\S]*?\.end method",
        content,
    )
    if m_z and "DownloadsPerfHelper;->endBind" not in m_z.group(0):
        blk = m_z.group(0)
        blk = blk.replace(
            "    const-string v0, \"item\"\n\n    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V",
            "    const-string v0, \"item\"\n\n"
            "    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->beginBind()V",
            1,
        ).replace(
            "    return-void\n\n    :cond_b",
            "    const-string v0, \"Downloading\"\n\n"
            "    const/4 v1, 0x0\n\n"
            "    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsPerfHelper;->endBind(Ljava/lang/String;Z)V\n\n"
            "    return-void\n\n    :cond_b",
            1,
        )
        content = content[: m_z.start()] + blk + content[m_z.end() :]
        changed = True

    m_a = re.search(
        r"\.method public A\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;"
        r"Lcom/transsion/baselib/db/download/DownloadBean;Ljava/util/List;\)V[\s\S]*?\.end method",
        content,
    )
    if m_a and "DownloadsPerfHelper;->endBind" not in m_a.group(0):
        blk = m_a.group(0)
        blk = blk.replace(
            "    if-eqz v0, :cond_3\n\n    sget-object v0, Lcom/transsnet/downloader/manager/DownloadEsHelper;->m:Lcom/transsnet/downloader/manager/DownloadEsHelper$a;",
            "    if-eqz v0, :cond_3\n\n"
            "    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->beginBind()V\n\n"
            "    sget-object v0, Lcom/transsnet/downloader/manager/DownloadEsHelper;->m:Lcom/transsnet/downloader/manager/DownloadEsHelper$a;",
            1,
        ).replace(
            "    invoke-direct {p0, p1, p3}, Lly/g;->B(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V\n\n"
            "    :cond_3\n    return-void",
            "    invoke-direct {p0, p1, p3}, Lly/g;->B(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V\n\n"
            "    const-string v0, \"Downloading\"\n\n"
            "    const/4 v1, 0x1\n\n"
            "    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsPerfHelper;->endBind(Ljava/lang/String;Z)V\n\n"
            "    :cond_3\n    return-void",
            1,
        )
        content = content[: m_a.start()] + blk + content[m_a.end() :]
        changed = True

    if changed:
        _write(path, content)
    return changed


def _patch_downloaded_provider(decompiled_dir: str) -> bool:
    path = _find_smali(decompiled_dir, "ly/f.smali")
    if not path:
        return False
    content = _read(path)
    changed = False

    if "DownloadsUiHelper;->styleDownloadedItem" not in content:
        hook_a = (
            "    move-object/from16 v3, p1\n\n"
            "    move-object/from16 v2, p2\n\n"
            "    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
            "    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->isInnerRes()Z\n\n"
            "    move-result v4\n\n"
            "    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->isSeries()Z\n\n"
            "    move-result v5\n\n"
            "    const/4 v6, 0x0\n\n"
            "    invoke-static {v6, v3, v4, v5}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadedItem(Ljava/lang/Object;Landroid/view/View;ZZ)V"
        )
        content, did_a = _patch_method_tail(
            content,
            r"\.method public A\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;\)V",
            hook_a,
        )
        changed = changed or did_a

    # Payload update path B(...) updates progress/state without calling A(...).
    m_b = re.search(
        r"\.method public B\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;"
        r"Lcom/transsion/baselib/db/download/DownloadBean;Ljava/util/List;\)V[\s\S]*?\.end method",
        content,
    )
    if m_b and "DownloadsPerfHelper;->bindDownloadedProgressFast" not in m_b.group(0):
        block = m_b.group(0)
        old_b_body = (
            "    check-cast p2, Lcom/transsion/baselib/db/download/DownloadBean;\n\n"
            "    invoke-direct {p0, p1, p2}, Lly/f;->D(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V"
        )
        if old_b_body in block:
            block = block.replace(
                old_b_body,
                "    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->beginBind()V\n\n"
                "    check-cast p2, Lcom/transsion/baselib/db/download/DownloadBean;\n\n"
                "    invoke-static {p1, p2}, Lapp/patches/ui/DownloadsPerfHelper;->bindDownloadedProgressFast(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V\n\n"
                "    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->isInnerRes()Z\n\n"
                "    move-result v2\n\n"
                "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->isSeries()Z\n\n"
                "    move-result v3\n\n"
                "    const/4 v4, 0x0\n\n"
                "    invoke-static {v4, v1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadedItem(Ljava/lang/Object;Landroid/view/View;ZZ)V\n\n"
                "    const-string v1, \"Downloads\"\n\n"
                "    const/4 v2, 0x1\n\n"
                "    invoke-static {v1, v2}, Lapp/patches/ui/DownloadsPerfHelper;->endBind(Ljava/lang/String;Z)V",
                1,
            )
            content = content[: m_b.start()] + block + content[m_b.end() :]
            changed = True

    # Optimize full bind A(...) for smooth scrolling + add MikuBindPerf timing log (keep .locals 20):
    # 1. Remove redundant per-bind cl_item_root.setPadding (causes requestLayout).
    # 2. Replace sync BitmapFactory.decodeFile (a0.d) and un-sized DownloadUtilKt with DownloadsPerfHelper.loadCover.
    # 3. Skip hidden tv_btn drawable lookup / listener allocation / exposure analytics on scroll.
    # 4. Replace main-thread Loh/b.a + isFileExist() + Lly/f;->D (MMKV + setTextAction) with bindDownloadedItemFast.
    m_full = re.search(
        r"\.method public A\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;"
        r"Lcom/transsion/baselib/db/download/DownloadBean;\)V[\s\S]*?\.end method",
        content,
    )
    if m_full and "DownloadsPerfHelper;->bindDownloadedItemFast" not in m_full.group(0):
        blk = m_full.group(0)
        blk = blk.replace(
            "    const-string v4, \"item\"\n\n    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V",
            "    const-string v4, \"item\"\n\n"
            "    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V\n\n"
            "    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->beginBind()V",
            1,
        )
        old_pad_block = (
            "    sget v5, Lcom/transsnet/downloader/R$id;->cl_item_root:I\n\n"
            "    invoke-virtual {v1, v5}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
            "    move-result-object v5\n\n"
            "    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;\n\n"
            "    invoke-virtual {v5, v6, v6, v6, v4}, Landroid/view/View;->setPadding(IIII)V"
        )
        if old_pad_block in blk:
            blk = blk.replace(old_pad_block, "    nop", 1)

        cover_start = "    invoke-virtual/range {p2 .. p2}, Lcom/transsion/baselib/db/download/DownloadBean;->isInnerRes()Z\n\n    move-result v4\n\n    const-string v5, \"\"\n\n    if-nez v4, :cond_3"
        cover_end = "    :cond_4\n    :goto_2"
        if cover_start in blk and cover_end in blk:
            cs = blk.index(cover_start)
            ce = blk.index(cover_end, cs) + len(cover_end)
            new_cover_blk = (
                "    const-string v5, \"\"\n\n"
                "    iget-object v4, v1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                "    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n"
                "    move-result-object v8\n\n"
                "    sget v9, Lcom/transsnet/downloader/R$id;->iv_cover:I\n\n"
                "    invoke-virtual {v1, v9}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;\n\n"
                "    move-result-object v9\n\n"
                "    check-cast v9, Landroid/widget/ImageView;\n\n"
                "    invoke-virtual/range {p2 .. p2}, Lcom/transsion/baselib/db/download/DownloadBean;->getCover()Ljava/lang/String;\n\n"
                "    move-result-object v4\n\n"
                "    invoke-virtual/range {p2 .. p2}, Lcom/transsion/baselib/db/download/DownloadBean;->getThumbnail()Ljava/lang/String;\n\n"
                "    move-result-object v10\n\n"
                "    invoke-static {v8, v9, v4, v10}, Lapp/patches/ui/DownloadsPerfHelper;->loadCover("
                "Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V"
            )
            blk = blk[:cs] + new_cover_blk + blk[ce:]

        tvbtn_start = "    sget v4, Lcom/transsnet/downloader/R$id;->tv_btn:I"
        tvbtn_end = "    sget v4, Lcom/transsnet/downloader/R$id;->tv_name:I"
        if tvbtn_start in blk and tvbtn_end in blk:
            ts = blk.index(tvbtn_start)
            te = blk.index(tvbtn_end, ts)
            blk = blk[:ts] + blk[te:]

        meta_start = "    invoke-virtual/range {p2 .. p2}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;"
        meta_end = "    invoke-direct/range {p0 .. p2}, Lly/f;->D(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V"
        if meta_start in blk and meta_end in blk:
            ms = blk.index(meta_start)
            me = blk.index(meta_end, ms) + len(meta_end)
            blk = (
                blk[:ms]
                + "    invoke-static {v1, v2}, Lapp/patches/ui/DownloadsPerfHelper;->bindDownloadedItemFast("
                "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V"
                + blk[me:]
            )

        blk = blk.replace(
            "    return-void\n.end method",
            "    const-string v4, \"Downloads\"\n\n"
            "    const/4 v5, 0x0\n\n"
            "    invoke-static {v4, v5}, Lapp/patches/ui/DownloadsPerfHelper;->endBind(Ljava/lang/String;Z)V\n\n"
            "    return-void\n.end method",
            1,
        )
        content = content[: m_full.start()] + blk + content[m_full.end() :]
        changed = True

    if changed:
        _write(path, content)

    # Throttle high-frequency progress callbacks in DownloadingListFragment$b.h (~2 updates/sec)
    cb_path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadingListFragment$b.smali"
    )
    if cb_path:
        cb_txt = _read(cb_path)
        if "DownloadsUiHelper;->shouldDispatchDownloadingUpdate" not in cb_txt:
            cb_anchor = (
                "    const-string v0, \"bean\"\n\n"
                "    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->h(Ljava/lang/Object;Ljava/lang/String;)V"
            )
            if cb_anchor in cb_txt:
                cb_hook = (
                    cb_anchor
                    + "\n\n"
                    + "    const/4 v0, 0x2\n\n"
                    + "    if-ne p2, v0, :cond_miku_allow_tick\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    if-nez v0, :cond_miku_has_res_id\n\n"
                    + "    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;\n\n"
                    + "    move-result-object v0\n\n"
                    + "    :cond_miku_has_res_id\n"
                    + "    invoke-static {v0, p2}, Lapp/patches/ui/DownloadsUiHelper;->shouldDispatchDownloadingUpdate(Ljava/lang/String;I)Z\n\n"
                    + "    move-result v0\n\n"
                    + "    if-nez v0, :cond_miku_allow_tick\n\n"
                    + "    return-void\n\n"
                    + "    :cond_miku_allow_tick"
                )
                cb_txt = cb_txt.replace(cb_anchor, cb_hook, 1)
                _write(cb_path, cb_txt)
                changed = True

    return changed


def _patch_all_ep_provider(decompiled_dir: str) -> bool:
    path = _find_smali(decompiled_dir, "ly/a.smali")
    if not path:
        return False
    content = _read(path)
    if "DownloadsUiHelper;->styleAllEpisodesItem" in content:
        return False

    # Restore p1 inside y(BaseViewHolder, DownloadBean) because original bytecode overwrote p1.
    m = re.search(
        r"\.method public y\(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;\)V[\s\S]*?\.end method",
        content,
    )
    if not m:
        return False
    anchor = '    const-string p1, "item"'
    block = m.group(0)
    if anchor not in block:
        return False
    hook = (
        "    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
        "    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->styleAllEpisodesItem(Landroid/view/View;)V\n\n"
        + anchor
    )
    new_block = block.replace(anchor, hook, 1)
    _write(path, content[: m.start()] + new_block + content[m.end() :])
    return True


def _patch_series_list_activity(decompiled_dir: str) -> bool:
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/activity/DownloadSeriesListActivity.smali"
    )
    if not path:
        return False
    content = _read(path)
    if "DownloadsUiHelper;->setupSeriesListActivity" in content:
        return False

    hook = (
        "    invoke-virtual {p0}, Lcom/transsion/baseui/activity/BaseCommonActivity;->getMViewBinding()Lg4/a;\n\n"
        "    move-result-object p1\n\n"
        "    check-cast p1, Lpy/c;\n\n"
        "    if-eqz p1, :miku_series_done\n\n"
        "    invoke-virtual {p1}, Lpy/c;->b()Landroidx/appcompat/widget/LinearLayoutCompat;\n\n"
        "    move-result-object v1\n\n"
        "    iget-object v2, p1, Lpy/c;->c:Lcom/tn/lib/view/TitleLayout;\n\n"
        "    iget-object v3, p1, Lpy/c;->b:Landroid/widget/FrameLayout;\n\n"
        "    iget-object v4, p0, Lcom/transsnet/downloader/activity/DownloadSeriesListActivity;->a:Ljava/lang/String;\n\n"
        "    invoke-static {p0, v1, v2, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->setupSeriesListActivity("
        "Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/CharSequence;)V\n\n"
        "    :miku_series_done"
    )
    content, did = _patch_method_tail(
        content,
        r"\.method protected onCreate\(Landroid/os/Bundle;\)V",
        hook,
        min_locals=5,
    )
    if did:
        _write(path, content)
    return did


def _write_layouts(decompiled_dir: str) -> int:
    layout_dir = os.path.join(decompiled_dir, "res", "layout")
    if not os.path.isdir(layout_dir):
        return 0
    count = 0
    for filename, xml in LAYOUT_FILES.items():
        target = os.path.join(layout_dir, filename)
        existing = _read(target) if os.path.isfile(target) else None
        if existing != xml:
            _write(target, xml)
            count += 1
    return count


def apply_hook(decompiled_dir: str, app_profile=None, verbose: bool = False) -> bool:
    """Apply Miku modern OLED + progressive-blur redesign to Downloads screens."""
    layout_count = _write_layouts(decompiled_dir)
    patched = [
        _patch_adapter_k(decompiled_dir),
        _patch_download_main_fragment(decompiled_dir),
        _patch_file_manager_fragment(decompiled_dir),
        _patch_downloading_list_fragment(decompiled_dir),
        _patch_download_list_base_fragment(decompiled_dir),
        _patch_downloaded_base_fragment(decompiled_dir),
        _patch_downloaded_list_empty_view(decompiled_dir),
        _patch_downloading_provider(decompiled_dir),
        _patch_downloaded_provider(decompiled_dir),
        _patch_all_ep_provider(decompiled_dir),
        _patch_series_list_activity(decompiled_dir),
    ]
    if verbose:
        print(
            f"    [modern_downloads_redesign] updated {layout_count} layouts, "
            f"{sum(1 for x in patched if x)}/{len(patched)} smali targets"
        )
    return layout_count > 0 or any(patched)
