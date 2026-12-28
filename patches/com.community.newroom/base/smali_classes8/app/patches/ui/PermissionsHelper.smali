.class public final Lapp/patches/ui/PermissionsHelper;
.super Ljava/lang/Object;
.source "PermissionsHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;,
        Lapp/patches/ui/PermissionsHelper$SettingsBackChevronView;,
        Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;,
        Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;
    }
.end annotation


# static fields
.field private static final ACTION_PICTURE_IN_PICTURE_SETTINGS:Ljava/lang/String; = "android.settings.PICTURE_IN_PICTURE_SETTINGS"

.field private static final DOWNLOAD_GUARD_ID:I = 0x2766

.field private static final KEY_ASKED_NOTIF:Ljava/lang/String; = "asked_notifications"

.field private static final KEY_ASKED_STORAGE:Ljava/lang/String; = "asked_storage"

.field private static final KEY_NOTIF_DOWNLOAD_COMPLETE:Ljava/lang/String; = "notif_download_complete"

.field private static final KEY_NOTIF_DOWNLOAD_PROGRESS:Ljava/lang/String; = "notif_download_progress"

.field private static final KEY_NOTIF_MASTER:Ljava/lang/String; = "notif_master"

.field private static final KEY_NOTIF_MEDIA_CONTROLS:Ljava/lang/String; = "notif_media_controls"

.field private static final KEY_NOTIF_SUGGESTIONS:Ljava/lang/String; = "notif_suggestions"

.field private static final KEY_NOTIF_WIDGET:Ljava/lang/String; = "notif_widget"

.field private static final OPSTR_PICTURE_IN_PICTURE:Ljava/lang/String; = "android:picture_in_picture"

.field private static final PERM_POST_NOTIFICATIONS:Ljava/lang/String; = "android.permission.POST_NOTIFICATIONS"

.field private static final PERM_READ_EXTERNAL_STORAGE:Ljava/lang/String; = "android.permission.READ_EXTERNAL_STORAGE"

.field private static final PERM_READ_MEDIA_VIDEO:Ljava/lang/String; = "android.permission.READ_MEDIA_VIDEO"

.field private static final PERM_READ_MEDIA_VISUAL_USER_SELECTED:Ljava/lang/String; = "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

.field private static final PERM_WRITE_EXTERNAL_STORAGE:Ljava/lang/String; = "android.permission.WRITE_EXTERNAL_STORAGE"

.field private static final PREFS_NAME:Ljava/lang/String; = "miku_permissions_prefs"

.field public static final STATE_DENIED:I = 0x0

.field public static final STATE_GRANTED:I = 0x2

.field public static final STATE_LIMITED:I = 0x1

.field private static final TOOLBAR_NOTICE_ID:I = 0x2f1bb01e

.field private static volatile sAppContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    return-void
.end method

.method public static allowAnyNotification(Landroid/content/Context;)Z
    .locals 0

    .line 642
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static allowDownloadComplete(Landroid/content/Context;)Z
    .locals 1

    .line 650
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isDownloadCompleteEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static allowDownloadCustomViewStatus(Landroid/content/Context;I)Z
    .locals 1

    .line 683
    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    .line 684
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowDownloadComplete(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 686
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowDownloadProgress(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static allowDownloadProgress(Landroid/content/Context;)Z
    .locals 1

    .line 646
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isDownloadProgressEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static allowDownloadStatusPost(Landroid/content/Context;Z)Z
    .locals 0

    .line 679
    if-eqz p1, :cond_0

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowDownloadComplete(Landroid/content/Context;)Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowSuggestions(Landroid/content/Context;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public static allowMediaControls(Landroid/content/Context;)Z
    .locals 1

    .line 673
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isAutoPipEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 674
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 675
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMediaControlsEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 673
    :goto_0
    return p0
.end method

.method public static allowNotificationWidget(Landroid/content/Context;)Z
    .locals 1

    .line 658
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isNotificationWidgetEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static allowSuggestions(Landroid/content/Context;)Z
    .locals 1

    .line 654
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isSuggestionsEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static applyCardSegmentStyle(Landroid/content/Context;Landroid/view/View;Landroid/view/View;I)V
    .locals 2

    .line 1184
    move-object v1, p2

    if-eqz p2, :cond_0

    .line 1185
    const v0, 0x14ffffff

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1187
    :cond_0
    if-eqz p1, :cond_7

    if-nez p0, :cond_1

    goto :goto_2

    .line 1190
    :cond_1
    nop

    .line 1191
    const/4 p2, 0x2

    if-eqz p3, :cond_6

    .line 1193
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p3

    .line 1194
    if-eqz p3, :cond_5

    .line 1195
    const-string v0, "top"

    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1196
    const/4 p2, 0x1

    goto :goto_0

    .line 1197
    :cond_2
    const-string v0, "bottom"

    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1198
    const/4 p2, 0x3

    goto :goto_0

    .line 1199
    :cond_3
    const-string v0, "bg_radius_6"

    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "bg_radius_9"

    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p3, :cond_5

    .line 1200
    :cond_4
    const/4 p2, 0x0

    .line 1204
    :cond_5
    :goto_0
    goto :goto_1

    .line 1203
    :catchall_0
    move-exception p3

    .line 1206
    :cond_6
    :goto_1
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->resolveCardBgColor(Landroid/content/Context;)I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 1207
    new-instance p3, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;

    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr p0, v0

    invoke-direct {p3, p2, p0}, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;-><init>(IF)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v1, :cond_miku_div_done

    const/4 v0, 0x2

    if-lt p2, v0, :cond_miku_div_hide

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :cond_miku_div_done

    :cond_miku_div_hide
    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_miku_div_done
    .line 1208
    return-void

    .line 1188
    :cond_7
    :goto_2
    return-void
.end method

.method public static applySettingsChrome(Landroid/app/Activity;Landroid/view/View;)V
    .locals 17

    .line 827
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "miku_settings_overlay_host"

    const-string v3, "miku_settings_header"

    const-string v4, "android"

    const-string v5, "dimen"

    if-eqz v1, :cond_10

    instance-of v6, v0, Landroid/view/ViewGroup;

    if-nez v6, :cond_0

    goto/16 :goto_b

    .line 831
    :cond_0
    :try_start_0
    move-object v6, v0

    check-cast v6, Landroid/view/ViewGroup;

    .line 832
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v7, v0, Landroid/util/DisplayMetrics;->density:F

    .line 833
    nop

    .line 834
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v8, "status_bar_height"

    invoke-virtual {v0, v8, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 835
    const/4 v8, 0x0

    if-lez v0, :cond_1

    .line 836
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_0

    .line 835
    :cond_1
    move v0, v8

    .line 838
    :goto_0
    if-gtz v0, :cond_2

    .line 839
    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    move v9, v0

    goto :goto_1

    .line 838
    :cond_2
    move v9, v0

    .line 842
    :goto_1
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v10, 0x2

    const/4 v13, -0x1

    if-eqz v0, :cond_a

    .line 843
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/view/ViewGroup;

    .line 844
    invoke-virtual {v14, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_9

    .line 845
    nop

    .line 846
    move v0, v8

    :goto_2
    invoke-virtual {v14}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v15

    const/high16 p1, 0x42300000    # 44.0f

    if-ge v0, v15, :cond_4

    .line 847
    invoke-virtual {v14, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v15

    .line 848
    if-eqz v15, :cond_3

    if-eq v15, v6, :cond_3

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ScrollView"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 849
    nop

    .line 850
    goto :goto_3

    .line 846
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    const/4 v15, 0x0

    .line 853
    :goto_3
    if-eqz v15, :cond_b

    .line 854
    invoke-virtual {v14, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 855
    invoke-virtual {v14, v15}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 857
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 858
    invoke-virtual {v11, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 859
    invoke-virtual {v11, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 861
    nop

    .line 862
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "navigation_bar_height"

    invoke-virtual {v0, v2, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 863
    if-lez v0, :cond_5

    .line 864
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_4

    .line 863
    :cond_5
    move v0, v8

    .line 866
    :goto_4
    if-gtz v0, :cond_6

    .line 867
    const/high16 v0, 0x41900000    # 18.0f

    mul-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    move v2, v0

    goto :goto_5

    .line 866
    :cond_6
    move v2, v0

    .line 870
    :goto_5
    const-string v0, "miku_blur_target"

    invoke-virtual {v15, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 871
    const v0, -0xf4f4f1

    invoke-virtual {v15, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 872
    const/high16 v0, 0x42700000    # 60.0f

    mul-float/2addr v0, v7

    .line 874
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v0, v9

    mul-float v4, v7, p1

    .line 876
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v4, v2

    .line 872
    invoke-virtual {v15, v8, v0, v8, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 877
    instance-of v0, v15, Landroid/view/ViewGroup;

    if-eqz v0, :cond_7

    .line 878
    move-object v0, v15

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 880
    :cond_7
    invoke-virtual {v15, v10}, Landroid/view/View;->setOverScrollMode(I)V

    .line 881
    invoke-virtual {v15, v8}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    .line 882
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v15, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 887
    const/16 v4, 0x30

    :try_start_1
    const-string v0, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 888
    const/4 v5, 0x1

    new-array v12, v5, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v12, v8

    invoke-virtual {v0, v12}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 889
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 890
    instance-of v5, v0, Landroid/view/View;

    if-eqz v5, :cond_8

    .line 891
    check-cast v0, Landroid/view/View;

    .line 892
    const-string v5, "52"

    invoke-virtual {v0, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 893
    invoke-virtual {v0, v8}, Landroid/view/View;->setClickable(Z)V

    .line 894
    invoke-virtual {v0, v8}, Landroid/view/View;->setFocusable(Z)V

    .line 895
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v12, 0x42b00000    # 88.0f

    mul-float/2addr v12, v7

    .line 897
    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    add-int/2addr v12, v9

    invoke-direct {v5, v13, v12, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 895
    invoke-virtual {v11, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 901
    :cond_8
    goto :goto_6

    .line 900
    :catchall_0
    move-exception v0

    .line 903
    :goto_6
    :try_start_2
    new-instance v0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;

    invoke-direct {v0, v1, v15}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 904
    invoke-virtual {v0, v8}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->setClickable(Z)V

    .line 905
    invoke-virtual {v0, v8}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->setFocusable(Z)V

    .line 906
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v12, 0x42680000    # 58.0f

    mul-float/2addr v12, v7

    .line 908
    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/high16 v15, 0x41e00000    # 28.0f

    mul-float/2addr v15, v7

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    add-int/2addr v2, v15

    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v12, 0x50

    invoke-direct {v5, v13, v2, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 906
    invoke-virtual {v11, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 911
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v13, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v11, v6, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 915
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v13, v13}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v11, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 920
    :try_start_3
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 921
    const-string v2, "applySurface"

    const/4 v5, 0x1

    new-array v4, v5, [Ljava/lang/Class;

    const-class v5, Landroid/view/View;

    aput-object v5, v4, v8

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 922
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 924
    goto :goto_7

    .line 923
    :catchall_1
    move-exception v0

    goto :goto_7

    .line 844
    :cond_9
    const/high16 p1, 0x42300000    # 44.0f

    goto :goto_7

    .line 842
    :cond_a
    const/high16 p1, 0x42300000    # 44.0f

    .line 929
    :cond_b
    :goto_7
    :try_start_4
    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 930
    return-void

    .line 932
    :cond_c
    invoke-virtual {v6, v8}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 933
    invoke-virtual {v6, v8}, Landroid/view/ViewGroup;->setMinimumHeight(I)V

    .line 934
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, v7

    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->setElevation(F)V

    .line 935
    invoke-virtual {v6, v8, v9, v8, v8}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 937
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/16 v16, 0x1

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_e

    .line 938
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 939
    if-eqz v2, :cond_d

    .line 940
    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 941
    invoke-virtual {v2, v8}, Landroid/view/View;->setClickable(Z)V

    .line 942
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 937
    :cond_d
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 946
    :cond_e
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 947
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 948
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 949
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 950
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v7

    .line 951
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v3, v7

    .line 953
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 950
    invoke-virtual {v0, v2, v8, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 956
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 957
    mul-float v11, v7, p1

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 958
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 959
    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 961
    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 962
    new-instance v3, Lapp/patches/ui/PermissionsHelper$1;

    invoke-direct {v3, v1}, Lapp/patches/ui/PermissionsHelper$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 969
    new-instance v3, Lapp/patches/ui/PermissionsHelper$SettingsBackChevronView;

    invoke-direct {v3, v1}, Lapp/patches/ui/PermissionsHelper$SettingsBackChevronView;-><init>(Landroid/content/Context;)V

    .line 970
    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 971
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x11

    invoke-direct {v5, v4, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 972
    invoke-static {v2}, Lapp/patches/ui/PermissionsHelper;->attachBackPressEffect(Landroid/view/View;)V

    .line 973
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 975
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 976
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, "\u0938\u0947\u091f\u093f\u0902\u0917\u094d\u0938"

    goto :goto_9

    :cond_f
    const-string v1, "Settings"

    :goto_9
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 977
    const v1, -0xa0a09

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 978
    const/high16 v1, 0x41980000    # 19.0f

    invoke-virtual {v2, v10, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 979
    const-string v1, "sans-serif-medium"

    const/4 v5, 0x1

    invoke-static {v1, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 980
    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1, v8, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 981
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 983
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/high16 v2, 0x42500000    # 52.0f

    mul-float/2addr v7, v2

    .line 984
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-direct {v1, v13, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 983
    invoke-virtual {v6, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 985
    invoke-virtual {v6}, Landroid/view/ViewGroup;->bringToFront()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 987
    goto :goto_a

    .line 986
    :catchall_2
    move-exception v0

    .line 988
    :goto_a
    return-void

    .line 828
    :cond_10
    :goto_b
    return-void
.end method

.method public static attachBackPressEffect(Landroid/view/View;)V
    .locals 1

    .line 1229
    if-nez p0, :cond_0

    .line 1230
    return-void

    .line 1232
    :cond_0
    new-instance v0, Lapp/patches/ui/PermissionsHelper$2;

    invoke-direct {v0}, Lapp/patches/ui/PermissionsHelper$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1265
    return-void
.end method

.method private static cancelAllAppNotifications(Landroid/content/Context;)V
    .locals 1

    .line 704
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 705
    if-nez p0, :cond_0

    .line 706
    return-void

    .line 709
    :cond_0
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 710
    if-eqz p0, :cond_1

    .line 711
    invoke-virtual {p0}, Landroid/app/NotificationManager;->cancelAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 714
    :cond_1
    goto :goto_0

    .line 713
    :catchall_0
    move-exception p0

    .line 715
    :goto_0
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->dismissMediaNotification()V

    .line 716
    return-void
.end method

.method private static cancelNotificationById(Landroid/content/Context;I)V
    .locals 1

    .line 690
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 691
    if-nez p0, :cond_0

    .line 692
    return-void

    .line 695
    :cond_0
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 696
    if-eqz p0, :cond_1

    .line 697
    invoke-virtual {p0, p1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 700
    :cond_1
    goto :goto_0

    .line 699
    :catchall_0
    move-exception p0

    .line 701
    :goto_0
    return-void
.end method

.method public static dismissMediaNotification()V
    .locals 6

    .line 720
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.transsion.player.mediasession.h"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 721
    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 722
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 723
    if-eqz v2, :cond_0

    .line 724
    const-string v3, "p"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 725
    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 728
    :cond_0
    goto :goto_0

    .line 727
    :catchall_0
    move-exception v1

    .line 730
    :goto_0
    :try_start_1
    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 731
    if-eqz v0, :cond_1

    .line 732
    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 733
    if-eqz v0, :cond_1

    .line 734
    const v1, 0x15e9d

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 738
    :cond_1
    goto :goto_1

    .line 737
    :catchall_1
    move-exception v0

    .line 739
    :goto_1
    return-void
.end method

.method private static findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 1211
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "id"

    invoke-virtual {p1, p3, v0, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1212
    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static findTextById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    .line 1216
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 1217
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static getGrantedCoreCount(Landroid/content/Context;)I
    .locals 2

    .line 750
    nop

    .line 751
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isBackgroundGranted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 752
    const/4 v0, 0x1

    goto :goto_0

    .line 751
    :cond_0
    const/4 v0, 0x0

    .line 754
    :goto_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isStorageGranted(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 755
    add-int/lit8 v0, v0, 0x1

    .line 757
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isPipSupported(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isPipPermissionGranted(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 758
    add-int/lit8 v0, v0, 0x1

    .line 760
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isSystemNotificationsEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 761
    add-int/lit8 v0, v0, 0x1

    .line 763
    :cond_3
    return v0
.end method

.method private static getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 135
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 136
    if-nez p0, :cond_0

    .line 137
    const/4 p0, 0x0

    return-object p0

    .line 139
    :cond_0
    const-string v0, "miku_permissions_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static getRequiredStoragePermissions()[Ljava/lang/String;
    .locals 2

    .line 260
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 261
    const-string v0, "android.permission.READ_MEDIA_VIDEO"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 263
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getStorageState(Landroid/content/Context;)I
    .locals 5

    .line 233
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 234
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 235
    return v0

    .line 237
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-lt v1, v2, :cond_3

    .line 238
    const-string v1, "android.permission.READ_MEDIA_VIDEO"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    .line 239
    return v3

    .line 241
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_2

    .line 242
    const-string v1, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_2

    .line 243
    return v4

    .line 245
    :cond_2
    return v0

    .line 247
    :cond_3
    nop

    .line 248
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_4

    move v1, v4

    goto :goto_0

    :cond_4
    move v1, v0

    .line 249
    :goto_0
    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_5

    goto :goto_1

    :cond_5
    move v4, v0

    .line 250
    :goto_1
    if-eqz v1, :cond_6

    if-eqz v4, :cond_6

    move v0, v3

    :cond_6
    return v0
.end method

.method public static getSummaryLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 767
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getTotalCoreCount(Landroid/content/Context;)I

    move-result v0

    .line 768
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getGrantedCoreCount(Landroid/content/Context;)I

    move-result p0

    .line 769
    const-string v1, "/"

    if-lt p0, v0, :cond_0

    .line 770
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 772
    :cond_0
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, " \u2022 \u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    goto :goto_0

    :cond_1
    const-string v2, " \u2022 Fix"

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTotalCoreCount(Landroid/content/Context;)I
    .locals 0

    .line 746
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isPipSupported(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_0

    :cond_0
    const/4 p0, 0x3

    :goto_0
    return p0
.end method

.method public static handleNotificationRequestResult(Landroid/app/Activity;)V
    .locals 2

    .line 505
    if-eqz p0, :cond_2

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isSystemNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 508
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 509
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->openAppNotificationSettings(Landroid/content/Context;)V

    .line 511
    :cond_1
    return-void

    .line 506
    :cond_2
    :goto_0
    return-void
.end method

.method public static handleStorageRequestResult(Landroid/app/Activity;[I)V
    .locals 4

    .line 301
    if-nez p0, :cond_0

    .line 302
    return-void

    .line 304
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isStorageGranted(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 305
    return-void

    .line 307
    :cond_1
    nop

    .line 308
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->getRequiredStoragePermissions()[Ljava/lang/String;

    move-result-object p1

    .line 309
    nop

    .line 310
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    .line 311
    invoke-virtual {p0, v3}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 312
    nop

    .line 313
    const/4 v1, 0x1

    goto :goto_1

    .line 310
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 316
    :cond_3
    :goto_1
    if-nez v1, :cond_4

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getStorageState(Landroid/content/Context;)I

    move-result p1

    if-nez p1, :cond_4

    .line 317
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->openStorageRecoverySettings(Landroid/content/Context;)V

    .line 320
    :cond_4
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 93
    if-eqz p0, :cond_1

    .line 94
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 95
    if-eqz v0, :cond_0

    move-object p0, v0

    :cond_0
    sput-object p0, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;

    .line 97
    :cond_1
    return-void
.end method

.method private static invokeUpdateStringMethod(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 1321
    const-string v0, ""

    :try_start_0
    const-string v1, "app.patches.ui.MikuUpdateHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1322
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v1, p0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1323
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_0
    return-object v0

    .line 1324
    :catchall_0
    move-exception p0

    .line 1325
    return-object v0
.end method

.method public static isAutoPipEnabled(Landroid/content/Context;)Z
    .locals 6

    .line 396
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->init(Landroid/content/Context;)V

    .line 398
    const/4 p0, 0x0

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.JioPipHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 399
    const-string v2, "isPipEnabled"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 400
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 401
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_0

    .line 402
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 405
    :cond_0
    goto :goto_0

    .line 404
    :catchall_0
    move-exception v1

    .line 407
    :goto_0
    const/4 v1, 0x1

    :try_start_1
    const-string v2, "com.transsion.baselib.report.launch.b"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 408
    const-string v3, "a"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 409
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 410
    const-string v3, "b"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 411
    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 412
    if-eqz p0, :cond_1

    .line 413
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getBoolean"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 414
    const-string v2, "k_pip_enable"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 415
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    .line 416
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return p0

    .line 420
    :cond_1
    goto :goto_1

    .line 419
    :catchall_1
    move-exception p0

    .line 421
    :goto_1
    return v1
.end method

.method public static isBackgroundGranted(Landroid/content/Context;)Z
    .locals 2

    .line 155
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 156
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 160
    :try_start_0
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 161
    if-nez v1, :cond_0

    .line 162
    return v0

    .line 164
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 165
    :catchall_0
    move-exception p0

    .line 166
    const/4 p0, 0x0

    return p0

    .line 157
    :cond_1
    return v0
.end method

.method private static isBatterySaverTitle(Ljava/lang/CharSequence;)Z
    .locals 3

    .line 1268
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1269
    return v0

    .line 1271
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1272
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1273
    const-string v2, "battery saver"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u092c\u0948\u091f\u0930\u0940 \u0938\u0947\u0935\u0930"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static isDownloadCompleteEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 569
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 570
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    const-string v1, "notif_download_complete"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static isDownloadProgressEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 554
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 555
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    const-string v1, "notif_download_progress"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private static isHapticsTitle(Ljava/lang/CharSequence;)Z
    .locals 3

    .line 1277
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1278
    return v0

    .line 1280
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1281
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1282
    const-string v2, "haptics"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0939\u0948\u092a\u094d\u091f\u093f\u0915\u094d\u0938"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static isHindi()Z
    .locals 2

    .line 144
    :try_start_0
    const-string v0, "hi"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 145
    :catchall_0
    move-exception v0

    .line 146
    const/4 v0, 0x0

    return v0
.end method

.method public static isMasterNotificationsEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 539
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 540
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    const-string v1, "notif_master"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static isMediaControlsEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 608
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 609
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    const-string v1, "notif_media_controls"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private static isMediaControlsTitle(Ljava/lang/CharSequence;)Z
    .locals 3

    .line 1286
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1287
    return v0

    .line 1289
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1290
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1291
    const-string v2, "media player"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1292
    const-string v2, "control center"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1293
    const-string v1, "\u092e\u0940\u0921\u093f\u092f\u093e \u092a\u094d\u0932\u0947\u092f\u0930"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1294
    const-string v1, "\u0915\u0902\u091f\u094d\u0930\u094b\u0932 \u0938\u0947\u0902\u091f\u0930"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 1291
    :cond_2
    return v0
.end method

.method public static isMediaNotificationServiceAvailable(Landroid/content/Context;)Z
    .locals 4

    .line 623
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 624
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 625
    return v0

    .line 628
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 629
    new-instance v2, Landroid/content/ComponentName;

    .line 630
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v3, "com.transsion.player.mediasession.MediaService"

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 633
    const/4 p0, 0x1

    return p0

    .line 634
    :catchall_0
    move-exception p0

    .line 635
    return v0
.end method

.method public static isNotificationWidgetEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 593
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 594
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const-string v1, "notif_widget"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static isMikuAppTitle(Ljava/lang/CharSequence;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "miku"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isOfficialWebsiteTitle(Ljava/lang/CharSequence;)Z
    .locals 3

    .line 1298
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1299
    return v0

    .line 1301
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1302
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1303
    const-string v2, "official website"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1304
    const-string v2, "update available"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1305
    const-string v1, "\u0906\u0927\u093f\u0915\u093e\u0930\u093f\u0915 \u0935\u0947\u092c\u0938\u093e\u0907\u091f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1306
    const-string v1, "\u0905\u092a\u0921\u0947\u091f \u0909\u092a\u0932\u092c\u094d\u0927"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 1303
    :cond_2
    return v0
.end method

.method private static isPermissionsTitle(Ljava/lang/CharSequence;)Z
    .locals 2

    .line 1221
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1222
    return v0

    .line 1224
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1225
    const-string v1, "Permissions"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0905\u0928\u0941\u092e\u0924\u093f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static isPipPermissionGranted(Landroid/content/Context;)Z
    .locals 4

    .line 351
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 352
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isPipSupported(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 356
    :cond_0
    :try_start_0
    const-string v1, "appops"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    .line 357
    if-nez v1, :cond_1

    .line 358
    return v0

    .line 360
    :cond_1
    const-string v2, "android:picture_in_picture"

    .line 362
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    .line 363
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 360
    invoke-virtual {v1, v2, v3, p0}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 364
    if-nez p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 365
    :catchall_0
    move-exception p0

    .line 366
    return v0

    .line 353
    :cond_3
    :goto_0
    return v0
.end method

.method public static isPipSupported(Landroid/content/Context;)Z
    .locals 3

    .line 338
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 339
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 343
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 344
    if-eqz p0, :cond_1

    const-string v1, "android.software.picture_in_picture"

    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 345
    :catchall_0
    move-exception p0

    .line 346
    return v0

    .line 340
    :cond_2
    :goto_0
    return v0
.end method

.method public static isStorageGranted(Landroid/content/Context;)Z
    .locals 1

    .line 256
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getStorageState(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSuggestionsEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 581
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 582
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const-string v1, "notif_suggestions"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static isSystemNotificationsEnabled(Landroid/content/Context;)Z
    .locals 3

    .line 458
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 459
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 460
    return v0

    .line 463
    :cond_0
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1

    .line 464
    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 465
    return v0

    .line 468
    :cond_1
    nop

    .line 469
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 470
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_2

    .line 471
    return v0

    .line 474
    :cond_2
    const/4 p0, 0x1

    return p0

    .line 475
    :catchall_0
    move-exception p0

    .line 476
    return v0
.end method

.method private static isUpdateAvailableViaHelper(Landroid/content/Context;)Z
    .locals 5

    .line 1311
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.MikuUpdateHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1312
    const-string v2, "isUpdateAvailable"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1313
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1314
    :catchall_0
    move-exception p0

    .line 1315
    return v0
.end method

.method public static openAppDetailsSettings(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 792
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 793
    if-nez v0, :cond_0

    .line 794
    return-void

    .line 796
    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 797
    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 798
    invoke-static {p0, p1}, Lapp/patches/ui/PermissionsHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 801
    :cond_2
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 802
    const-string v1, "package"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 803
    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_3

    .line 804
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 806
    :cond_3
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 808
    goto :goto_1

    .line 807
    :catchall_0
    move-exception p0

    .line 809
    :goto_1
    return-void
.end method

.method public static openAppNotificationSettings(Landroid/content/Context;)V
    .locals 4

    .line 514
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 515
    if-nez v0, :cond_0

    .line 516
    return-void

    .line 518
    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 519
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_4

    .line 521
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 522
    const-string v2, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 523
    instance-of v2, p0, Landroid/app/Activity;

    if-nez v2, :cond_2

    .line 524
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 526
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 527
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 528
    return-void

    .line 531
    :cond_3
    goto :goto_1

    .line 530
    :catchall_0
    move-exception v0

    .line 533
    :cond_4
    :goto_1
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 534
    const-string v0, "\u0910\u092a \u091c\u093e\u0928\u0915\u093e\u0930\u0940 \u092e\u0947\u0902 \u0938\u0942\u091a\u0928\u093e\u090f\u0902 \u0938\u0915\u094d\u0937\u092e \u0915\u0930\u0947\u0902"

    goto :goto_2

    .line 535
    :cond_5
    const-string v0, "Enable Notifications in App Info"

    .line 533
    :goto_2
    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->openAppDetailsSettings(Landroid/content/Context;Ljava/lang/String;)V

    .line 536
    return-void
.end method

.method public static openBatteryOptimizationSettings(Landroid/content/Context;)V
    .locals 3

    .line 205
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 206
    if-nez v0, :cond_0

    .line 207
    return-void

    .line 209
    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 210
    :goto_0
    nop

    .line 212
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 213
    instance-of v2, p0, Landroid/app/Activity;

    if-nez v2, :cond_2

    .line 214
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 216
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 217
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    return-void

    .line 221
    :cond_3
    goto :goto_1

    .line 220
    :catchall_0
    move-exception v0

    .line 223
    :goto_1
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 224
    const-string v0, "\u0910\u092a \u091c\u093e\u0928\u0915\u093e\u0930\u0940 \u092e\u0947\u0902 \u092c\u0948\u091f\u0930\u0940 \u0915\u094b \'\u092a\u094d\u0930\u0924\u093f\u092c\u0902\u0927\u093f\u0924 \u0928\u0939\u0940\u0902\' \u092a\u0930 \u0938\u0947\u091f \u0915\u0930\u0947\u0902"

    goto :goto_2

    .line 225
    :cond_4
    const-string v0, "Set Battery to Unrestricted in App Info"

    .line 223
    :goto_2
    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->openAppDetailsSettings(Landroid/content/Context;Ljava/lang/String;)V

    .line 226
    return-void
.end method

.method public static openPermissionsActivity(Landroid/content/Context;)V
    .locals 2

    .line 776
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 777
    if-nez v0, :cond_0

    .line 778
    return-void

    .line 780
    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 782
    :goto_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/patches/ui/PermissionsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 783
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_2

    .line 784
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 786
    :cond_2
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 788
    goto :goto_1

    .line 787
    :catchall_0
    move-exception p0

    .line 789
    :goto_1
    return-void
.end method

.method public static openPipSettings(Landroid/content/Context;)V
    .locals 5

    .line 371
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 372
    if-nez v0, :cond_0

    .line 373
    return-void

    .line 375
    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 376
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_4

    .line 378
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.PICTURE_IN_PICTURE_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 379
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 380
    instance-of v2, p0, Landroid/app/Activity;

    if-nez v2, :cond_2

    .line 381
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 383
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 384
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    return-void

    .line 388
    :cond_3
    goto :goto_1

    .line 387
    :catchall_0
    move-exception v0

    .line 390
    :cond_4
    :goto_1
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 391
    const-string v0, "\u0910\u092a \u091c\u093e\u0928\u0915\u093e\u0930\u0940 \u092e\u0947\u0902 \u092a\u093f\u0915\u094d\u091a\u0930-\u0907\u0928-\u092a\u093f\u0915\u094d\u091a\u0930 \u0905\u0928\u0941\u092e\u0924\u093f \u0938\u0915\u094d\u0937\u092e \u0915\u0930\u0947\u0902"

    goto :goto_2

    .line 392
    :cond_5
    const-string v0, "Enable Picture-in-Picture permission in App Info"

    .line 390
    :goto_2
    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->openAppDetailsSettings(Landroid/content/Context;Ljava/lang/String;)V

    .line 393
    return-void
.end method

.method public static openStorageRecoverySettings(Landroid/content/Context;)V
    .locals 2

    .line 323
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 324
    if-nez v0, :cond_0

    .line 325
    return-void

    .line 327
    :cond_0
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 328
    const-string v1, "\u0938\u094d\u091f\u094b\u0930\u0947\u091c \u0905\u0928\u0941\u092e\u0924\u093f \u0905\u0938\u094d\u0935\u0940\u0915\u0943\u0924 \u0939\u0948\u0964 \u0905\u0928\u0941\u092e\u0924\u093f\u092f\u093e\u0901 \u2192 \u092b\u093c\u094b\u091f\u094b \u0914\u0930 \u0935\u0940\u0921\u093f\u092f\u094b / \u092b\u093c\u093e\u0907\u0932\u0947\u0902 \u2192 \u0905\u0928\u0941\u092e\u0924\u093f \u0926\u0947\u0902 \u091a\u0941\u0928\u0947\u0902"

    goto :goto_0

    .line 329
    :cond_1
    const-string v1, "Storage permission denied. Open Permissions \u2192 Photos & videos / Files \u2192 Allow"

    .line 330
    :goto_0
    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move-object p0, v0

    :goto_1
    invoke-static {p0, v1}, Lapp/patches/ui/PermissionsHelper;->openAppDetailsSettings(Landroid/content/Context;Ljava/lang/String;)V

    .line 331
    return-void
.end method

.method public static refreshSettingsSwitchRow(Landroid/view/View;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 7

    .line 1143
    if-nez p0, :cond_0

    .line 1144
    return-void

    .line 1147
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1148
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1149
    nop

    .line 1150
    if-nez p1, :cond_1

    .line 1151
    const-string v2, "tvTitle"

    invoke-static {p0, v0, v1, v2}, Lapp/patches/ui/PermissionsHelper;->findTextById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 1152
    if-eqz v2, :cond_1

    .line 1153
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    .line 1156
    :cond_1
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isMediaControlsTitle(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 1157
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isHapticsTitle(Ljava/lang/CharSequence;)Z

    move-result v3

    .line 1158
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isBatterySaverTitle(Ljava/lang/CharSequence;)Z

    move-result v4

    .line 1159
    const/4 v5, 0x0

    if-eqz v2, :cond_2

    invoke-static {v0}, Lapp/patches/ui/PermissionsHelper;->isAutoPipEnabled(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_3

    :cond_2
    if-eqz v3, :cond_4

    .line 1160
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_0

    :cond_3
    move v6, v5

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v6, 0x1

    .line 1161
    :goto_1
    if-eqz v6, :cond_5

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_5
    const v6, 0x3ee66666    # 0.45f

    :goto_2
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    const-string v3, "tvTitle"

    invoke-static {p0, v0, v1, v3}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_miku_alpha_title_done

    invoke-static {v3, v6}, Lapp/patches/ui/SettingsIconHelper;->applyAlpha(Landroid/view/View;F)V

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_miku_alpha_title_done

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v5, 0x50

    int-to-float v5, v5

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    :cond_miku_alpha_title_done
    const-string v3, "switchBtn"

    invoke-static {p0, v0, v1, v3}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_miku_alpha_sw_done

    invoke-static {v3, v6}, Lapp/patches/ui/SettingsIconHelper;->applyAlpha(Landroid/view/View;F)V

    :cond_miku_alpha_sw_done
    const-string v3, "tvNew"

    invoke-static {p0, v0, v1, v3}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_miku_alpha_new_done

    invoke-static {v3, v6}, Lapp/patches/ui/SettingsIconHelper;->applyAlpha(Landroid/view/View;F)V

    :cond_miku_alpha_new_done
    move v3, v6

    invoke-static {p0, p1, v3}, Lapp/patches/ui/SettingsIconHelper;->applySwitchIcon(Landroid/view/View;Ljava/lang/CharSequence;F)V

    const-string v6, "tvDes"

    invoke-static {p0, v0, v1, v6}, Lapp/patches/ui/PermissionsHelper;->findTextById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_miku_des_alpha_done

    invoke-static {p0, v3}, Lapp/patches/ui/SettingsIconHelper;->applyAlpha(Landroid/view/View;F)V

    const/16 v3, 0x50

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result v6

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {p0, v3, v4, v6, v5}, Landroid/view/View;->setPaddingRelative(IIII)V

    :cond_miku_des_alpha_done
    const/4 v5, 0x0

    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isBatterySaverTitle(Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isHapticsTitle(Ljava/lang/CharSequence;)Z

    move-result v3

    .line 1164
    if-eqz p0, :cond_b

    .line 1165
    if-eqz p2, :cond_6

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_6
    const-string p2, ""

    .line 1166
    :goto_3
    const/4 v1, 0x0

    if-nez v2, :cond_9

    if-nez v3, :cond_9

    if-eqz v4, :cond_7

    goto :goto_4

    .line 1168
    :cond_7
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_5

    :cond_8
    invoke-static {v0, p1, v1}, Lapp/patches/ui/PermissionsHelper;->resolveSettingsSubtitle(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_5

    .line 1167
    :cond_9
    :goto_4
    invoke-static {v0, p1, v1}, Lapp/patches/ui/PermissionsHelper;->resolveSettingsSubtitle(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1169
    :goto_5
    if-eqz p2, :cond_a

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    .line 1170
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1171
    const p1, -0x67675e

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1172
    const/4 p1, 0x2

    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1173
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1174
    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 1176
    :cond_a
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1180
    :cond_b
    :goto_6
    goto :goto_7

    .line 1179
    :catchall_0
    move-exception p0

    .line 1181
    :goto_7
    return-void
.end method

.method public static requestOrOpenBackground(Landroid/app/Activity;)V
    .locals 4

    .line 171
    if-nez p0, :cond_0

    .line 172
    return-void

    .line 174
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->init(Landroid/content/Context;)V

    .line 175
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isBackgroundGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 177
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 178
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 179
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 180
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    return-void

    .line 184
    :cond_1
    goto :goto_0

    .line 183
    :catchall_0
    move-exception v0

    .line 187
    :cond_2
    :goto_0
    nop

    .line 188
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 189
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 190
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 191
    const-string v1, "\u0938\u0942\u091a\u0940 \u092e\u0947\u0902 Miku \u091a\u0941\u0928\u0947\u0902 \u0914\u0930 \'\u092a\u094d\u0930\u0924\u093f\u092c\u0902\u0927\u093f\u0924 \u0928\u0939\u0940\u0902\' (Unrestricted) \u091a\u0941\u0928\u0947\u0902"

    goto :goto_1

    .line 192
    :cond_3
    const-string v1, "Select Miku and choose Unrestricted / Don\'t optimize"

    .line 190
    :goto_1
    invoke-static {p0, v1}, Lapp/patches/ui/PermissionsHelper;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 193
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 194
    return-void

    .line 198
    :cond_4
    goto :goto_2

    .line 197
    :catchall_1
    move-exception v0

    .line 199
    :goto_2
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 200
    const-string v0, "\u0910\u092a \u091c\u093e\u0928\u0915\u093e\u0930\u0940 \u092e\u0947\u0902 \u092c\u0948\u091f\u0930\u0940 \u0915\u094b \'\u092a\u094d\u0930\u0924\u093f\u092c\u0902\u0927\u093f\u0924 \u0928\u0939\u0940\u0902\' \u092a\u0930 \u0938\u0947\u091f \u0915\u0930\u0947\u0902"

    goto :goto_3

    .line 201
    :cond_5
    const-string v0, "Set Battery to Unrestricted in App Info"

    .line 199
    :goto_3
    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->openAppDetailsSettings(Landroid/content/Context;Ljava/lang/String;)V

    .line 202
    return-void
.end method

.method public static requestOrOpenNotifications(Landroid/app/Activity;I)V
    .locals 6

    .line 481
    if-nez p0, :cond_0

    .line 482
    return-void

    .line 484
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->init(Landroid/content/Context;)V

    .line 485
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isSystemNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 486
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->openAppNotificationSettings(Landroid/content/Context;)V

    .line 487
    return-void

    .line 489
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_5

    .line 490
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 491
    const/4 v1, 0x1

    const-string v2, "asked_notifications"

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2

    move v3, v1

    .line 492
    :cond_2
    const-string v4, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v4}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v5

    .line 493
    if-eqz v3, :cond_3

    if-eqz v5, :cond_5

    .line 494
    :cond_3
    if-eqz v0, :cond_4

    .line 495
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 497
    :cond_4
    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 498
    return-void

    .line 501
    :cond_5
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->openAppNotificationSettings(Landroid/content/Context;)V

    .line 502
    return-void
.end method

.method public static requestOrOpenStorage(Landroid/app/Activity;I)V
    .locals 9

    .line 267
    if-nez p0, :cond_0

    .line 268
    return-void

    .line 270
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->init(Landroid/content/Context;)V

    .line 271
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isStorageGranted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 272
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 273
    const-string p1, "\u0905\u0928\u0941\u092e\u0924\u093f\u092f\u093e\u0901 \u2192 \u092b\u093c\u094b\u091f\u094b \u0914\u0930 \u0935\u0940\u0921\u093f\u092f\u094b / \u0938\u0902\u0917\u094d\u0930\u0939\u0923 \u092e\u0947\u0902 \u092a\u094d\u0930\u092c\u0902\u0927\u0928 \u0915\u0930\u0947\u0902"

    goto :goto_0

    .line 274
    :cond_1
    const-string p1, "Manage under Permissions \u2192 Photos and videos / Storage"

    .line 272
    :goto_0
    invoke-static {p0, p1}, Lapp/patches/ui/PermissionsHelper;->openAppDetailsSettings(Landroid/content/Context;Ljava/lang/String;)V

    .line 275
    return-void

    .line 277
    :cond_2
    nop

    .line 280
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->getRequiredStoragePermissions()[Ljava/lang/String;

    move-result-object v0

    .line 281
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 282
    const-string v2, "asked_storage"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v4

    goto :goto_1

    :cond_3
    move v5, v3

    .line 283
    :goto_1
    nop

    .line 284
    array-length v6, v0

    move v7, v3

    :goto_2
    if-ge v7, v6, :cond_5

    aget-object v8, v0, v7

    .line 285
    invoke-virtual {p0, v8}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 286
    nop

    .line 287
    move v3, v4

    goto :goto_3

    .line 284
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 290
    :cond_5
    :goto_3
    if-eqz v5, :cond_7

    if-nez v3, :cond_7

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getStorageState(Landroid/content/Context;)I

    move-result v3

    if-ne v3, v4, :cond_6

    goto :goto_4

    .line 296
    :cond_6
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->openStorageRecoverySettings(Landroid/content/Context;)V

    goto :goto_5

    .line 291
    :cond_7
    :goto_4
    if-eqz v1, :cond_8

    .line 292
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 294
    :cond_8
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 298
    :goto_5
    return-void
.end method

.method public static resolveContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 4

    .line 100
    if-eqz p0, :cond_1

    .line 101
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 102
    if-eqz v0, :cond_0

    .line 103
    sput-object v0, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;

    .line 104
    return-object v0

    .line 106
    :cond_0
    return-object p0

    .line 108
    :cond_1
    sget-object p0, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;

    if-eqz p0, :cond_2

    .line 109
    sget-object p0, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;

    return-object p0

    .line 112
    :cond_2
    const/4 p0, 0x0

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.blankj.utilcode.util.Utils"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 113
    const-string v2, "a"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 114
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 115
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_3

    .line 116
    check-cast v1, Landroid/content/Context;

    sput-object v1, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;

    .line 117
    sget-object p0, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 120
    :cond_3
    goto :goto_0

    .line 119
    :catchall_0
    move-exception v1

    .line 122
    :goto_0
    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 123
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 124
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 125
    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_4

    .line 126
    check-cast v0, Landroid/content/Context;

    sput-object v0, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;

    .line 127
    sget-object p0, Lapp/patches/ui/PermissionsHelper;->sAppContext:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 130
    :cond_4
    goto :goto_1

    .line 129
    :catchall_1
    move-exception v0

    .line 131
    :goto_1
    return-object p0
.end method

.method private static resolveSettingsSubtitle(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1330
    if-nez p1, :cond_0

    .line 1331
    return-object p2

    .line 1333
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1334
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v1

    .line 1335
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isMikuAppTitle(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_miku_not_app_sub

    if-eqz v1, :cond_miku_app_sub_en

    const-string p0, "\u0930\u093f\u0932\u0940\u091c\u093c \u092a\u0947\u091c \u0926\u0947\u0916\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u091f\u0948\u092a \u0915\u0930\u0947\u0902"

    return-object p0

    :cond_miku_app_sub_en
    const-string p0, "Tap to view release page"

    return-object p0

    :cond_miku_not_app_sub
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isOfficialWebsiteTitle(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1336
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isUpdateAvailableViaHelper(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1337
    const-string v0, "getCachedRemoteVersion"

    invoke-static {v0, p0}, Lapp/patches/ui/PermissionsHelper;->invokeUpdateStringMethod(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1338
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 1339
    if-eqz v1, :cond_1

    .line 1340
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0935\u0930\u094d\u091c\u093c\u0928 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0924\u0948\u092f\u093e\u0930 \u0939\u0948"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 1341
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Version "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " is ready"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1339
    :goto_0
    return-object p0

    .line 1343
    :cond_2
    if-eqz v1, :cond_3

    .line 1344
    const-string p0, "\u0928\u092f\u093e Miku \u0905\u092a\u0921\u0947\u091f \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0915\u0947 \u0932\u093f\u090f \u0924\u0948\u092f\u093e\u0930 \u0939\u0948"

    goto :goto_1

    .line 1345
    :cond_3
    const-string p0, "New Miku update is ready to download"

    .line 1343
    :goto_1
    return-object p0

    .line 1347
    :cond_4
    if-eqz v1, :cond_5

    const-string p0, "\u0930\u093f\u0932\u0940\u091c\u093c, \u092a\u0948\u091a \u0928\u094b\u091f\u094d\u0938 \u0914\u0930 \u0905\u092a\u0921\u0947\u091f"

    goto :goto_2

    :cond_5
    const-string p0, "Releases, patch notes & updates"

    :goto_2
    return-object p0

    .line 1349
    :cond_6
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isBatterySaverTitle(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1350
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 1351
    if-eqz v1, :cond_7

    .line 1352
    const-string p0, "\u092c\u094d\u0932\u0930 \u0914\u0930 \u092d\u093e\u0930\u0940 \u0907\u092b\u093c\u0947\u0915\u094d\u091f \u0915\u092e \u0915\u0930\u0947\u0902"

    goto :goto_3

    .line 1353
    :cond_7
    const-string p0, "Reduce blur and heavy effects"

    .line 1351
    :goto_3
    return-object p0

    .line 1355
    :cond_8
    if-eqz v1, :cond_9

    .line 1356
    const-string p0, "\u092c\u094d\u0932\u0930 \u0914\u0930 \u092d\u093e\u0930\u0940 \u0907\u092b\u093c\u0947\u0915\u094d\u091f \u0915\u092e \u0915\u0930\u0947\u0902"

    goto :goto_4

    .line 1357
    :cond_9
    const-string p0, "Reduce blur and heavy effects"

    .line 1355
    :goto_4
    return-object p0

    .line 1359
    :cond_a
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isHapticsTitle(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 1360
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 1361
    if-eqz v1, :cond_b

    .line 1362
    const-string p0, "\u091f\u0948\u092a \u0914\u0930 \u0938\u094d\u0935\u093f\u091a \u092a\u0930 \u0939\u0948\u092a\u094d\u091f\u093f\u0915 \u092b\u093c\u0940\u0921\u092c\u0948\u0915"

    goto :goto_5

    .line 1363
    :cond_b
    const-string p0, "Tactile feedback on taps and switches"

    .line 1361
    :goto_5
    return-object p0

    .line 1365
    :cond_c
    if-eqz v1, :cond_d

    .line 1366
    const-string p0, "\u091f\u0948\u092a \u0914\u0930 \u0938\u094d\u0935\u093f\u091a \u092a\u0930 \u0939\u0948\u092a\u094d\u091f\u093f\u0915 \u092b\u093c\u0940\u0921\u092c\u0948\u0915"

    goto :goto_6

    .line 1367
    :cond_d
    const-string p0, "Tactile feedback on taps and switches"

    .line 1365
    :goto_6
    return-object p0

    .line 1369
    :cond_e
    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isMediaControlsTitle(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1370
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isAutoPipEnabled(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_10

    .line 1371
    if-eqz v1, :cond_f

    .line 1372
    const-string p0, "\u0915\u0902\u091f\u094d\u0930\u094b\u0932 \u0938\u0947\u0902\u091f\u0930 \u0915\u0902\u091f\u094d\u0930\u094b\u0932 \u0915\u0947 \u0932\u093f\u090f \u092a\u093f\u0915\u094d\u091a\u0930-\u0907\u0928-\u092a\u093f\u0915\u094d\u091a\u0930 \u091a\u093e\u0932\u0942 \u0915\u0930\u0947\u0902"

    goto :goto_7

    .line 1373
    :cond_f
    const-string p0, "Needs Picture-in-Picture"

    .line 1371
    :goto_7
    return-object p0

    .line 1375
    :cond_10
    if-eqz v1, :cond_11

    .line 1376
    const-string p0, "\u0928\u094b\u091f\u093f\u092b\u093f\u0915\u0947\u0936\u0928 \u0914\u0930 \u0915\u0902\u091f\u094d\u0930\u094b\u0932 \u0938\u0947\u0902\u091f\u0930 \u092e\u0947\u0902 \u092a\u094d\u0932\u0947\u092c\u0948\u0915 \u0915\u0902\u091f\u094d\u0930\u094b\u0932 \u0926\u093f\u0916\u093e\u090f\u0902"

    goto :goto_8

    .line 1377
    :cond_11
    const-string p0, "Controls in notification shade"

    .line 1375
    :goto_8
    return-object p0

    .line 1379
    :cond_12
    const-string p0, "permission"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_21

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "\u0905\u0928\u0941\u092e\u0924\u093f"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto/16 :goto_11

    .line 1384
    :cond_13
    const-string p0, "language"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1f

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "\u092d\u093e\u0937\u093e"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_14

    goto/16 :goto_f

    .line 1389
    :cond_14
    const-string p0, "oled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 1390
    if-eqz v1, :cond_15

    .line 1391
    const-string p0, "OLED \u0938\u094d\u0915\u094d\u0930\u0940\u0928 \u0915\u0947 \u0932\u093f\u090f \u0917\u0939\u0930\u093e \u0915\u093e\u0932\u093e \u0921\u093e\u0930\u094d\u0915 \u092e\u094b\u0921"

    goto :goto_9

    .line 1392
    :cond_15
    const-string p0, "Pure black dark mode for OLED screens"

    .line 1390
    :goto_9
    return-object p0

    .line 1394
    :cond_16
    const-string p0, "nsfw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 1395
    if-eqz v1, :cond_17

    .line 1396
    const-string p0, "\u0916\u094b\u091c \u0914\u0930 \u092b\u093c\u0940\u0921 \u0938\u0947 \u0935\u092f\u0938\u094d\u0915 \u0938\u093e\u092e\u0917\u094d\u0930\u0940 \u091b\u093f\u092a\u093e\u090f\u0902"

    goto :goto_a

    .line 1397
    :cond_17
    const-string p0, "Hide adult content from search and feeds"

    .line 1395
    :goto_a
    return-object p0

    .line 1399
    :cond_18
    const-string p0, "picture-in-picture"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1d

    const-string p0, "pip"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1d

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "\u092a\u093f\u0915\u094d\u091a\u0930"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_d

    .line 1404
    :cond_19
    const-string p0, "cache"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1b

    const-string p0, "clear"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1b

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u0915\u0948\u0936"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1a

    goto :goto_b

    .line 1409
    :cond_1a
    const-string p0, "notification"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_notif_sub

    const-string p0, "\u0938\u0942\u091a\u0928\u093e"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_not_notif_sub

    :cond_notif_sub
    if-eqz v1, :cond_notif_sub_en

    const-string p0, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0905\u0932\u0930\u094d\u091f \u0914\u0930 \u0930\u093f\u092e\u093e\u0907\u0902\u0921\u0930"

    return-object p0

    :cond_notif_sub_en
    const-string p0, "Download alerts and reminders"

    return-object p0

    :cond_not_notif_sub
    const-string p0, "report an issue"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_rep_sub

    const-string p0, "\u0938\u092e\u0938\u094d\u092f\u093e"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_not_rep_sub

    :cond_rep_sub
    if-eqz v1, :cond_rep_sub_en

    const-string p0, "GitHub \u092a\u0930 \u092c\u0917 \u0915\u0940 \u0930\u093f\u092a\u094b\u0930\u094d\u091f \u0915\u0930\u0947\u0902"

    return-object p0

    :cond_rep_sub_en
    const-string p0, "Report bugs on GitHub"

    return-object p0

    :cond_not_rep_sub
    const-string p0, "support group"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_sup_sub

    const-string p0, "\u0938\u092a\u094b\u0930\u094d\u091f"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_not_sup_sub

    :cond_sup_sub
    if-eqz v1, :cond_sup_sub_en

    const-string p0, "\u0938\u0935\u093e\u0932 \u092a\u0942\u091b\u0947\u0902 \u0914\u0930 \u092e\u0926\u0926 \u092a\u093e\u090f\u0902"

    return-object p0

    :cond_sup_sub_en
    const-string p0, "Ask questions and get help"

    return-object p0

    :cond_not_sup_sub
    const-string p0, "community"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_com_sub

    const-string p0, "\u0938\u092e\u0941\u0926\u093e\u092f"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_not_com_sub

    :cond_com_sub
    if-eqz v1, :cond_com_sub_en

    const-string p0, "\u0930\u093f\u0932\u0940\u091c\u093c \u0914\u0930 \u0918\u094b\u0937\u0923\u093e\u090f\u0902"

    return-object p0

    :cond_com_sub_en
    const-string p0, "Releases and announcements"

    return-object p0

    :cond_not_com_sub
    return-object p2

    .line 1405
    :cond_1b
    :goto_b
    if-eqz v1, :cond_1c

    .line 1406
    const-string p0, "\u0905\u0938\u094d\u0925\u093e\u092f\u0940 \u092b\u093c\u093e\u0907\u0932\u0947\u0902 \u0939\u091f\u093e\u0915\u0930 \u0938\u094d\u091f\u094b\u0930\u0947\u091c \u0916\u093e\u0932\u0940 \u0915\u0930\u0947\u0902"

    goto :goto_c

    .line 1407
    :cond_1c
    const-string p0, "Remove temporary files"

    .line 1405
    :goto_c
    return-object p0

    .line 1400
    :cond_1d
    :goto_d
    if-eqz v1, :cond_1e

    .line 1401
    const-string p0, "\u0905\u0928\u094d\u092f \u0910\u092a\u094d\u0938 \u0907\u0938\u094d\u0924\u0947\u092e\u093e\u0932 \u0915\u0930\u0924\u0947 \u0938\u092e\u092f \u0935\u0940\u0921\u093f\u092f\u094b \u091b\u094b\u091f\u0947 \u0935\u093f\u0902\u0921\u094b \u092e\u0947\u0902 \u0926\u0947\u0916\u0947\u0902"

    goto :goto_e

    .line 1402
    :cond_1e
    const-string p0, "Play videos in a floating window"

    .line 1400
    :goto_e
    return-object p0

    .line 1385
    :cond_1f
    :goto_f
    if-eqz v1, :cond_20

    .line 1386
    const-string p0, "\u0910\u092a \u0915\u0940 \u092d\u093e\u0937\u093e \u092c\u0926\u0932\u0947\u0902"

    goto :goto_10

    .line 1387
    :cond_20
    const-string p0, "Change display language"

    .line 1385
    :goto_10
    return-object p0

    .line 1380
    :cond_21
    :goto_11
    if-eqz v1, :cond_22

    .line 1381
    const-string p0, "\u0910\u092a \u0905\u0928\u0941\u092e\u0924\u093f\u092f\u093e\u0901 \u0914\u0930 \u0938\u0942\u091a\u0928\u093e\u090f\u0902 \u092a\u094d\u0930\u092c\u0902\u0927\u093f\u0924 \u0915\u0930\u0947\u0902"

    goto :goto_12

    .line 1382
    :cond_22
    const-string p0, "Background, storage and Picture-in-Picture access"

    .line 1380
    :goto_12
    return-object p0
.end method

.method public static setAutoPipEnabled(Landroid/content/Context;Z)V
    .locals 6

    .line 425
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->init(Landroid/content/Context;)V

    .line 426
    nop

    .line 428
    const/4 p0, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "app.patches.ui.JioPipHelper"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 429
    const-string v3, "setPipEnabled"

    new-array v4, v0, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 430
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 431
    nop

    .line 433
    move v2, v0

    goto :goto_0

    .line 432
    :catchall_0
    move-exception v2

    move v2, v1

    .line 434
    :goto_0
    if-nez v2, :cond_1

    .line 436
    :try_start_1
    const-string v2, "com.transsion.baselib.report.launch.b"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 437
    const-string v3, "a"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 438
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 439
    const-string v3, "b"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 440
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 441
    if-eqz p0, :cond_0

    .line 442
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "putBoolean"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v1

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 443
    const-string v1, "k_pip_enable"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 446
    :cond_0
    goto :goto_1

    .line 445
    :catchall_1
    move-exception p0

    .line 448
    :cond_1
    :goto_1
    if-nez p1, :cond_2

    .line 449
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->dismissMediaNotification()V

    .line 451
    :cond_2
    return-void
.end method

.method public static setDownloadCompleteEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 574
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 575
    if-eqz p0, :cond_0

    .line 576
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "notif_download_complete"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 578
    :cond_0
    return-void
.end method

.method public static setDownloadProgressEnabled(Landroid/content/Context;Z)V
    .locals 2

    .line 559
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 560
    if-eqz v0, :cond_0

    .line 561
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "notif_download_progress"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 563
    :cond_0
    if-nez p1, :cond_1

    .line 564
    const/16 p1, 0x2766

    invoke-static {p0, p1}, Lapp/patches/ui/PermissionsHelper;->cancelNotificationById(Landroid/content/Context;I)V

    .line 566
    :cond_1
    return-void
.end method

.method public static setMasterNotificationsEnabled(Landroid/content/Context;Z)V
    .locals 2

    .line 544
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 545
    if-eqz v0, :cond_0

    .line 546
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "notif_master"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 548
    :cond_0
    if-nez p1, :cond_1

    .line 549
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->cancelAllAppNotifications(Landroid/content/Context;)V

    .line 551
    :cond_1
    return-void
.end method

.method public static setMediaControlsEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 613
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 614
    if-eqz p0, :cond_0

    .line 615
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "notif_media_controls"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 617
    :cond_0
    if-nez p1, :cond_1

    .line 618
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->dismissMediaNotification()V

    .line 620
    :cond_1
    return-void
.end method

.method public static setNotificationWidgetEnabled(Landroid/content/Context;Z)V
    .locals 2

    .line 598
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 599
    if-eqz v0, :cond_0

    .line 600
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "notif_widget"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 602
    :cond_0
    if-nez p1, :cond_1

    .line 603
    const p1, 0x2f1bb01e

    invoke-static {p0, p1}, Lapp/patches/ui/PermissionsHelper;->cancelNotificationById(Landroid/content/Context;I)V

    .line 605
    :cond_1
    return-void
.end method

.method public static setSuggestionsEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 586
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 587
    if-eqz p0, :cond_0

    .line 588
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "notif_suggestions"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 590
    :cond_0
    return-void
.end method

.method public static styleSettingsArrowRow(Landroid/view/View;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V
    .locals 18

    .line 992
    move-object/from16 v0, p0

    if-nez v0, :cond_0

    .line 993
    return-void

    .line 996
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 997
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 998
    const-string v3, "bgView"

    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 999
    const-string v4, "divider"

    invoke-static {v0, v1, v2, v4}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 1000
    move/from16 v5, p3

    invoke-static {v1, v3, v4, v5}, Lapp/patches/ui/PermissionsHelper;->applyCardSegmentStyle(Landroid/content/Context;Landroid/view/View;Landroid/view/View;I)V

    .line 1002
    const-string v3, "tv_title"

    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/PermissionsHelper;->findTextById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1003
    const-string v4, "sans-serif-medium"

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz v3, :cond_1

    .line 1004
    const v7, -0xa0a09

    :try_start_1
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1005
    const/high16 v7, 0x41680000    # 14.5f

    invoke-virtual {v3, v5, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1006
    invoke-static {v4, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object/from16 v7, p1

    invoke-static {v7}, Lapp/patches/ui/PermissionsHelper;->isOfficialWebsiteTitle(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v7, "getSettingTitleText"

    invoke-static {v7, v1}, Lapp/patches/ui/PermissionsHelper;->invokeUpdateStringMethod(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1009
    :cond_1
    const-string v3, "miku_row_logo"

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_miku_logo_done

    move-object/from16 v7, p1

    invoke-static {v7}, Lapp/patches/ui/PermissionsHelper;->isMikuAppTitle(Ljava/lang/CharSequence;)Z

    move-result v8

    invoke-static {v7}, Lapp/patches/ui/PermissionsHelper;->isOfficialWebsiteTitle(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v8, :cond_miku_logo_show

    if-eqz v7, :cond_miku_logo_hide

    :cond_miku_logo_show
    move-object/from16 v7, p1

    const/4 v9, 0x1

    invoke-static {v3, v7, v9}, Lapp/patches/ui/SettingsIconHelper;->applyArrowRowIcon(Landroid/view/View;Ljava/lang/CharSequence;Z)V

    const-string v7, "miku_row_app_icon"

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_miku_app_ic_done

    if-eqz v8, :cond_miku_app_ic_hide

    move v9, v6

    goto :goto_miku_app_ic

    :cond_miku_app_ic_hide
    const/16 v9, 0x8

    :goto_miku_app_ic
    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_miku_app_ic_done
    const-string v7, "miku_row_upd_icon"

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_miku_logo_done

    if-eqz v8, :cond_miku_upd_ic_show

    const/16 v9, 0x8

    goto :goto_miku_upd_ic

    :cond_miku_upd_ic_show
    move v9, v6

    :goto_miku_upd_ic
    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    goto :cond_miku_logo_done

    :cond_miku_logo_hide
    const/16 v8, 0x8

    const-string v7, "miku_row_app_icon"

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_miku_hide_app_done

    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_miku_hide_app_done
    const-string v7, "miku_row_upd_icon"

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_miku_hide_upd_done

    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_miku_hide_upd_done
    move-object/from16 v7, p1

    invoke-static {v3, v7, v6}, Lapp/patches/ui/SettingsIconHelper;->applyArrowRowIcon(Landroid/view/View;Ljava/lang/CharSequence;Z)V

    :cond_miku_logo_done
    const-string v3, "miku_sub"

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 1010
    instance-of v7, v3, Landroid/widget/TextView;

    const/16 v8, 0x8

    const/high16 v9, 0x41400000    # 12.0f

    const/4 v10, 0x0

    if-eqz v7, :cond_3

    .line 1011
    check-cast v3, Landroid/widget/TextView;

    .line 1012
    move-object/from16 v7, p1

    invoke-static {v1, v7, v10}, Lapp/patches/ui/PermissionsHelper;->resolveSettingsSubtitle(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1013
    if-eqz v11, :cond_2

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_2

    .line 1014
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1015
    const v11, -0x67675e

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1016
    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1017
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1019
    :cond_2
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1010
    :cond_3
    move-object/from16 v7, p1

    .line 1023
    :goto_0
    const-string v3, "tv_content"

    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/PermissionsHelper;->findTextById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 1024
    if-eqz v3, :cond_12

    .line 1025
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    iget v11, v11, Landroid/util/DisplayMetrics;->density:F

    .line 1026
    if-eqz p2, :cond_4

    invoke-interface/range {p2 .. p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    goto :goto_1

    :cond_4
    const-string v12, ""

    .line 1027
    :goto_1
    invoke-virtual {v3, v10, v10, v10, v10}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1028
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1029
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    const v14, -0xbac6

    const v15, 0x26e50914

    const/high16 v16, 0x40800000    # 4.0f

    const/high16 v17, 0x41200000    # 10.0f

    move/from16 p3, v9

    const/high16 v9, 0x41380000    # 11.5f

    const/4 v8, 0x1

    if-nez v13, :cond_9

    invoke-static {v7}, Lapp/patches/ui/PermissionsHelper;->isPermissionsTitle(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_9

    .line 1030
    const-string v7, "Fix"

    invoke-virtual {v12, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    const-string v7, "\u0920\u0940\u0915"

    invoke-virtual {v12, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_6

    :cond_5
    move v6, v8

    .line 1031
    :cond_6
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1032
    mul-float v10, v11, p3

    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1033
    if-eqz v6, :cond_7

    goto :goto_2

    :cond_7
    const v15, 0x2234c759    # 2.4500083E-18f

    :goto_2
    invoke-virtual {v7, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1034
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1035
    if-eqz v6, :cond_8

    goto :goto_3

    :cond_8
    const v14, -0xcb38a7

    :goto_3
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1036
    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1037
    invoke-static {v4, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1038
    mul-float v17, v17, v11

    .line 1039
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v4

    mul-float v11, v11, v16

    .line 1040
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1041
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 1042
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 1038
    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1043
    goto/16 :goto_8

    :cond_9
    invoke-static {v7}, Lapp/patches/ui/PermissionsHelper;->isMikuAppTitle(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_miku_check_upd_pill

    goto/16 :cond_e

    :cond_miku_check_upd_pill
    invoke-static {v7}, Lapp/patches/ui/PermissionsHelper;->isOfficialWebsiteTitle(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_10

    .line 1044
    invoke-static {v1}, Lapp/patches/ui/PermissionsHelper;->isUpdateAvailableViaHelper(Landroid/content/Context;)Z

    move-result v7

    if-nez v7, :cond_b

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1045
    invoke-virtual {v12, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v13, "update"

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    const-string v7, "\u0905\u092a\u0921\u0947\u091f"

    .line 1046
    invoke-virtual {v12, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_4

    :cond_a
    move v7, v6

    goto :goto_5

    :cond_b
    :goto_4
    move v7, v8

    .line 1047
    :goto_5
    if-eqz v7, :cond_e

    .line 1048
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1049
    mul-float v13, v11, p3

    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1050
    invoke-virtual {v7, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1051
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1052
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1053
    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1054
    invoke-static {v4, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1055
    mul-float v4, v17, v11

    .line 1056
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    mul-float v16, v16, v11

    .line 1057
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v5

    mul-float v17, v17, v11

    .line 1058
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 1059
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 1055
    invoke-virtual {v3, v4, v5, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1067
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1068
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v4

    if-eqz v4, :cond_c

    const-string v4, "\u0905\u092a\u0921\u0947\u091f"

    goto :goto_6

    :cond_c
    const-string v4, "Update"

    :goto_6
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1070
    :cond_d
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1071
    goto :goto_7

    :cond_e
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_f

    .line 1072
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1073
    mul-float v7, v11, p3

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1074
    const v7, 0x18ffffff

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1075
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1076
    const v6, -0x2f2f26

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1077
    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1078
    invoke-static {v4, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1079
    mul-float v17, v17, v11

    .line 1080
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v4

    mul-float v11, v11, v16

    .line 1081
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1082
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 1083
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 1079
    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1084
    goto :goto_7

    .line 1085
    :cond_f
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1086
    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1087
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1089
    :goto_7
    goto :goto_8

    :cond_10
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_11

    .line 1090
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1091
    mul-float v7, v11, p3

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1092
    const v7, 0x18ffffff

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1093
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1094
    const v6, -0x2f2f26

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1095
    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1096
    invoke-static {v4, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1097
    mul-float v17, v17, v11

    .line 1098
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v4

    mul-float v11, v11, v16

    .line 1099
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1100
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 1101
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 1097
    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1102
    goto :goto_8

    .line 1103
    :cond_11
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1104
    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1105
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1109
    :cond_12
    :goto_8
    const-string v3, "iv_arrow"

    invoke-static {v0, v1, v2, v3}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1110
    instance-of v1, v0, Landroid/widget/ImageView;

    if-eqz v1, :cond_13

    .line 1111
    check-cast v0, Landroid/widget/ImageView;

    const v1, -0x85857b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1114
    :cond_13
    goto :goto_9

    .line 1113
    :catchall_0
    move-exception v0

    .line 1115
    :goto_9
    return-void
.end method

.method public static styleSettingsSwitchRow(Landroid/view/View;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V
    .locals 4

    .line 1119
    if-nez p0, :cond_0

    .line 1120
    return-void

    .line 1123
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1124
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1125
    const-string v2, "bgView"

    invoke-static {p0, v0, v1, v2}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1126
    const-string v3, "divider"

    invoke-static {p0, v0, v1, v3}, Lapp/patches/ui/PermissionsHelper;->findById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1127
    invoke-static {v0, v2, v3, p3}, Lapp/patches/ui/PermissionsHelper;->applyCardSegmentStyle(Landroid/content/Context;Landroid/view/View;Landroid/view/View;I)V

    .line 1129
    const-string p3, "tvTitle"

    invoke-static {p0, v0, v1, p3}, Lapp/patches/ui/PermissionsHelper;->findTextById(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p3

    .line 1130
    if-eqz p3, :cond_1

    .line 1131
    const v0, -0xa0a09

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1132
    const/4 v0, 0x2

    const/high16 v1, 0x41680000    # 14.5f

    invoke-virtual {p3, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1133
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1136
    :cond_1
    invoke-static {p0, p1, p2}, Lapp/patches/ui/PermissionsHelper;->refreshSettingsSwitchRow(Landroid/view/View;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1138
    goto :goto_0

    .line 1137
    :catchall_0
    move-exception p0

    .line 1139
    :goto_0
    return-void
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 812
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->resolveContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 813
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 817
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 819
    goto :goto_0

    .line 818
    :catchall_0
    move-exception p0

    .line 820
    :goto_0
    return-void

    .line 814
    :cond_1
    :goto_1
    return-void
.end method

.method public static toggleMediaControlsEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 662
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->init(Landroid/content/Context;)V

    .line 663
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isAutoPipEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 664
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->dismissMediaNotification()V

    .line 665
    const/4 p0, 0x0

    return p0

    .line 667
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMediaControlsEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 668
    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->setMediaControlsEnabled(Landroid/content/Context;Z)V

    .line 669
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->allowMediaControls(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method
