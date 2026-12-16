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
        android:layout_width="0.0dp"
        android:layout_height="0.0dp"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent">

        <androidx.viewpager2.widget.ViewPager2
            android:id="@id/view_pager"
            android:tag="miku_blur_target"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:overScrollMode="never" />

        <app.patches.ui.ProgressiveBlurHeaderView
            android:tag="52"
            android:clickable="false"
            android:focusable="false"
            android:visibility="gone"
            android:layout_width="match_parent"
            android:layout_height="120.0dp" />

        <com.google.android.material.appbar.AppBarLayout
            android:layout_width="match_parent"
            android:layout_height="wrap_content"
            android:background="@android:color/transparent"
            android:orientation="vertical"
            app:elevation="0.0dp">

            <LinearLayout
                android:layout_width="match_parent"
                android:layout_height="wrap_content"
                android:orientation="vertical">

                <FrameLayout
                    android:id="@id/flTopCardAd"
                    android:layout_width="match_parent"
                    android:layout_height="0.0dp"
                    android:visibility="gone" />

                <FrameLayout
                    android:id="@id/flAppDownloadAd"
                    android:layout_width="match_parent"
                    android:layout_height="0.0dp"
                    android:visibility="gone" />

                <FrameLayout
                    android:id="@id/flDownloadingContainer"
                    android:layout_width="match_parent"
                    android:layout_height="wrap_content"
                    android:visibility="gone" />
            </LinearLayout>

            <LinearLayout
                android:layout_width="match_parent"
                android:layout_height="wrap_content"
                android:background="@android:color/transparent"
                android:gravity="center_vertical"
                android:paddingStart="16.0dp"
                android:paddingTop="8.0dp"
                android:paddingEnd="16.0dp"
                android:paddingBottom="8.0dp">

                <com.tn.lib.widget.TnTextView
                    android:layout_width="0.0dp"
                    android:layout_height="wrap_content"
                    android:layout_weight="1.0"
                    android:fontFamily="sans-serif-medium"
                    android:gravity="start|center_vertical"
                    android:includeFontPadding="false"
                    android:letterSpacing="-0.02"
                    android:text="@string/str_downloads"
                    android:textColor="#fff5f5f7"
                    android:textSize="22.0sp"
                    android:textStyle="bold" />

                <androidx.appcompat.widget.AppCompatTextView
                    android:id="@id/tv_available_size"
                    style="@style/style_medium_small_text"
                    android:layout_width="wrap_content"
                    android:layout_height="wrap_content"
                    android:includeFontPadding="false"
                    android:textColor="#ff9898a2"
                    android:textSize="12.5sp" />

                <com.tn.lib.widget.TnTextView
                    style="@style/style_regular_text"
                    android:layout_width="wrap_content"
                    android:layout_height="wrap_content"
                    android:layout_marginStart="4.0dp"
                    android:includeFontPadding="false"
                    android:text="@string/available"
                    android:textColor="#ff9898a2"
                    android:textSize="12.5sp" />
            </LinearLayout>

            <net.lucode.hackware.magicindicator.MagicIndicator
                android:id="@id/magic_indicator"
                android:layout_width="match_parent"
                android:layout_height="0.0dp"
                android:visibility="gone" />
        </com.google.android.material.appbar.AppBarLayout>
    </androidx.coordinatorlayout.widget.CoordinatorLayout>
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
        android:layout_height="wrap_content"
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


LAYOUT_FILES: Dict[str, str] = {
    "fragment_download_main.xml": FRAGMENT_DOWNLOAD_MAIN_XML,
    "fragment_file_manager.xml": FRAGMENT_FILE_MANAGER_XML,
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
    return changed


def _patch_downloading_list_fragment(decompiled_dir: str) -> bool:
    path = _find_smali(
        decompiled_dir, "com/transsnet/downloader/fragment/DownloadingListFragment.smali"
    )
    if not path:
        return False
    content = _read(path)
    changed = False

    if "DownloadsUiHelper;->styleDownloadingHeader" not in content:
        anchor = "    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V"
        if anchor in content:
            replacement = (
                anchor
                + "\n\n"
                + "    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadingHeader(Landroid/view/View;)V"
            )
            content = content.replace(anchor, replacement, 1)
            changed = True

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
    if "DownloadsUiHelper;->styleDownloadedRecycler" in content:
        return False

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
    if did:
        _write(path, content)
    return did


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
        "    invoke-virtual {p0, p1}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->D0(Ljava/util/List;)V"
    )
    if "DownloadsUiHelper;->onDownloadedListSubmit" not in new_content and submit_anchor in new_content:
        new_content = new_content.replace(
            submit_anchor,
            "    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->onDownloadedListSubmit(Ljava/lang/Object;Ljava/util/List;)V\n\n"
            + submit_anchor,
            1,
        )

    _write(path, new_content)
    return True


def _patch_downloading_provider(decompiled_dir: str) -> bool:
    path = _find_smali(decompiled_dir, "ly/g.smali")
    if not path:
        return False
    content = _read(path)
    if "DownloadsUiHelper;->styleDownloadingItem" in content:
        return False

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
    if did:
        _write(path, content)
    return did


def _patch_downloaded_provider(decompiled_dir: str) -> bool:
    path = _find_smali(decompiled_dir, "ly/f.smali")
    if not path:
        return False
    content = _read(path)
    if "DownloadsUiHelper;->styleDownloadedItem" in content:
        return False

    changed = False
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
    if m_b and "DownloadsUiHelper;->styleDownloadedItem" not in m_b.group(0):
        block = m_b.group(0)
        block = re.sub(
            r"(\.locals\s+)(\d+)",
            lambda lm: f"{lm.group(1)}{max(int(lm.group(2)), 5)}",
            block,
            count=1,
        )
        target = "    invoke-direct {p0, p1, p2}, Lly/f;->D(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V"
        if target in block:
            hook_b = (
                target
                + "\n\n"
                + "    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;\n\n"
                + "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->isInnerRes()Z\n\n"
                + "    move-result v2\n\n"
                + "    invoke-virtual {p2}, Lcom/transsion/baselib/db/download/DownloadBean;->isSeries()Z\n\n"
                + "    move-result v3\n\n"
                + "    const/4 v4, 0x0\n\n"
                + "    invoke-static {v4, v1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadedItem(Ljava/lang/Object;Landroid/view/View;ZZ)V"
            )
            block = block.replace(target, hook_b, 1)
            content = content[: m_b.start()] + block + content[m_b.end() :]
            changed = True

    if changed:
        _write(path, content)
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
        _patch_download_main_fragment(decompiled_dir),
        _patch_file_manager_fragment(decompiled_dir),
        _patch_downloading_list_fragment(decompiled_dir),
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
