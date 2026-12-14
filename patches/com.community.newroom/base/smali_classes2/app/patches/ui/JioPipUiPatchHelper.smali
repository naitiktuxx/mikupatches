.class public final Lapp/patches/ui/JioPipUiPatchHelper;
.super Ljava/lang/Object;
.source "JioPipUiPatchHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/JioPipUiPatchHelper$PipState;,
        Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;,
        Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;,
        Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;
    }
.end annotation


# static fields
.field private static final CHROME_HIDE_NAMES:[Ljava/lang/String;

.field private static final LAYOUT_GATED_OVERLAYS:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field private static final OVERLAY_HIDE_NAMES:[Ljava/lang/String;

.field private static final OVERLAY_TAGS:[Ljava/lang/String;

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lapp/patches/ui/JioPipUiPatchHelper$PipState;",
            ">;"
        }
    .end annotation
.end field

.field private static final WATCHERS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLandscapeExitGuardUntilMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 27
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->STATES:Ljava/util/WeakHashMap;

    .line 28
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->WATCHERS:Ljava/util/WeakHashMap;

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->MAIN:Landroid/os/Handler;

    .line 31
    const-wide/16 v0, 0x0

    sput-wide v0, Lapp/patches/ui/JioPipUiPatchHelper;->sLandscapeExitGuardUntilMs:J

    .line 33
    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "jio_player_settings_overlay"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "jio_v2_gesture_indicator"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "v_player_controls_dim"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "tv_skip_backward_badge"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "tv_skip_forward_badge"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "jio_pip_dim"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    sput-object v1, Lapp/patches/ui/JioPipUiPatchHelper;->OVERLAY_TAGS:[Ljava/lang/String;

    .line 42
    const/16 v1, 0x37

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "or_long_vod_player_bg"

    aput-object v2, v1, v3

    const-string v2, "video_middle_player_bg"

    aput-object v2, v1, v4

    const-string v2, "or_long_vod_iv_bg"

    aput-object v2, v1, v5

    const-string v2, "flRootSubtitle"

    aput-object v2, v1, v6

    const-string v2, "flSubtitle"

    aput-object v2, v1, v7

    const-string v2, "vSubtitleTop"

    aput-object v2, v1, v8

    const-string v2, "vSubtitleBottom"

    aput-object v2, v1, v0

    const-string v2, "layout_middle"

    const/4 v9, 0x7

    aput-object v2, v1, v9

    const-string v2, "layout_land"

    const/16 v10, 0x8

    aput-object v2, v1, v10

    const-string v2, "layout_top_tool_bar"

    const/16 v11, 0x9

    aput-object v2, v1, v11

    const-string v2, "tv_center_progress"

    const/16 v12, 0xa

    aput-object v2, v1, v12

    const-string v2, "tvPressSpeed"

    const/16 v13, 0xb

    aput-object v2, v1, v13

    const-string v2, "startInterceptView"

    const/16 v14, 0xc

    aput-object v2, v1, v14

    const-string v2, "playbackInterceptView"

    const/16 v15, 0xd

    aput-object v2, v1, v15

    const-string v2, "premiumTipView"

    const/16 v15, 0xe

    aput-object v2, v1, v15

    const/16 v2, 0xf

    const-string v16, "layout_loading"

    aput-object v16, v1, v2

    const/16 v2, 0x10

    const-string v16, "centerControlLayout"

    aput-object v16, v1, v2

    const/16 v2, 0x11

    const-string v16, "ll_middle_bottom_controller"

    aput-object v16, v1, v2

    const/16 v2, 0x12

    const-string v16, "cl_bottom_control"

    aput-object v16, v1, v2

    const/16 v2, 0x13

    const-string v16, "ivBack"

    aput-object v16, v1, v2

    const/16 v2, 0x14

    const-string v16, "iv_back"

    aput-object v16, v1, v2

    const/16 v2, 0x15

    const-string v16, "v_player_bottom_space"

    aput-object v16, v1, v2

    const/16 v2, 0x16

    const-string v16, "vd_land_bottom_controller"

    aput-object v16, v1, v2

    const/16 v2, 0x17

    const-string v16, "vd_land_iv_back"

    aput-object v16, v1, v2

    const/16 v2, 0x18

    const-string v16, "vd_title"

    aput-object v16, v1, v2

    const/16 v2, 0x19

    const-string v16, "vd_surface_loading"

    aput-object v16, v1, v2

    const/16 v2, 0x1a

    const-string v16, "vd_include_load"

    aput-object v16, v1, v2

    const/16 v2, 0x1b

    const-string v16, "land_view1"

    aput-object v16, v1, v2

    const/16 v2, 0x1c

    const-string v16, "land_view2"

    aput-object v16, v1, v2

    const/16 v2, 0x1d

    const-string v16, "land_phone_bar"

    aput-object v16, v1, v2

    const/16 v2, 0x1e

    const-string v16, "iv_lock"

    aput-object v16, v1, v2

    const/16 v2, 0x1f

    const-string v16, "iv_play"

    aput-object v16, v1, v2

    const/16 v2, 0x20

    const-string v16, "iv_brand_ad_logo"

    aput-object v16, v1, v2

    const/16 v2, 0x21

    const-string v16, "fl_native_ad"

    aput-object v16, v1, v2

    const/16 v2, 0x22

    const-string v16, "game_container"

    aput-object v16, v1, v2

    const/16 v2, 0x23

    const-string v16, "land_gradient_top"

    aput-object v16, v1, v2

    const/16 v2, 0x24

    const-string v16, "land_gradient_bottom"

    aput-object v16, v1, v2

    const/16 v2, 0x25

    const-string v16, "v_gesture"

    aput-object v16, v1, v2

    const/16 v2, 0x26

    const-string v16, "layout_bv"

    aput-object v16, v1, v2

    const/16 v2, 0x27

    const-string v16, "layout_sync_adjust"

    aput-object v16, v1, v2

    const/16 v2, 0x28

    const-string v16, "flPauseAdGroup"

    aput-object v16, v1, v2

    const/16 v2, 0x29

    const-string v16, "flLandAdGroup"

    aput-object v16, v1, v2

    const/16 v2, 0x2a

    const-string v16, "enter_ad_tip"

    aput-object v16, v1, v2

    const/16 v2, 0x2b

    const-string v16, "tv_toast_1"

    aput-object v16, v1, v2

    const/16 v2, 0x2c

    const-string v16, "tv_toast_2"

    aput-object v16, v1, v2

    const/16 v2, 0x2d

    const-string v16, "vd_land_center_progress"

    aput-object v16, v1, v2

    const/16 v2, 0x2e

    const-string v16, "vd_iv_back"

    aput-object v16, v1, v2

    const/16 v2, 0x2f

    const-string v16, "v_space_start"

    aput-object v16, v1, v2

    const/16 v2, 0x30

    const-string v16, "v_space_end"

    aput-object v16, v1, v2

    const/16 v2, 0x31

    const-string v16, "v_land_space_start"

    aput-object v16, v1, v2

    const/16 v2, 0x32

    const-string v16, "v_land_space_end"

    aput-object v16, v1, v2

    const/16 v2, 0x33

    const-string v16, "memberTip"

    aput-object v16, v1, v2

    const/16 v2, 0x34

    const-string v16, "operatorLayout"

    aput-object v16, v1, v2

    const/16 v2, 0x35

    const-string v16, "fl_playing_10_ad_group"

    aput-object v16, v1, v2

    const/16 v2, 0x36

    const-string v16, "flPlaying10AdGroup"

    aput-object v16, v1, v2

    sput-object v1, Lapp/patches/ui/JioPipUiPatchHelper;->OVERLAY_HIDE_NAMES:[Ljava/lang/String;

    .line 100
    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "flResolution"

    aput-object v2, v1, v3

    const-string v2, "flLandscapePremium"

    aput-object v2, v1, v4

    sput-object v1, Lapp/patches/ui/JioPipUiPatchHelper;->LAYOUT_GATED_OVERLAYS:[Ljava/lang/String;

    .line 105
    new-array v1, v15, [Ljava/lang/String;

    const-string v2, "v_top_space"

    aput-object v2, v1, v3

    const-string v2, "cdl"

    aput-object v2, v1, v4

    const-string v2, "fl_bottom_dialog_container"

    aput-object v2, v1, v5

    const-string v2, "btn_download"

    aput-object v2, v1, v6

    const-string v2, "activity_tip"

    aput-object v2, v1, v7

    const-string v2, "iv_publish"

    aput-object v2, v1, v8

    const-string v2, "flPortraitPremium"

    aput-object v2, v1, v0

    const-string v0, "fl_series_list_container"

    aput-object v0, v1, v9

    const-string v0, "fl_content_loading"

    aput-object v0, v1, v10

    const-string v0, "fl_download_tips"

    aput-object v0, v1, v11

    const-string v0, "resourceHeaderView"

    aput-object v0, v1, v12

    const-string v0, "subjectDetailLayout"

    aput-object v0, v1, v13

    const-string v0, "flPremiumGroup"

    aput-object v0, v1, v14

    const-string v0, "nativeSlideshowView"

    const/16 v2, 0xd

    aput-object v0, v1, v2

    sput-object v1, Lapp/patches/ui/JioPipUiPatchHelper;->CHROME_HIDE_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 283
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 25
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->isConstraintParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/String;I)I
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->getIntField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1000()Landroid/os/Handler;
    .locals 1

    .line 25
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/Object;Ljava/lang/String;F)F
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F

    move-result p0

    return p0
.end method

.method static synthetic access$300(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    invoke-static {p0, p1}, Lapp/patches/ui/JioPipUiPatchHelper;->getStrField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/Object;Ljava/lang/String;F)V
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->setFloatField(Ljava/lang/Object;Ljava/lang/String;F)V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->setBoolField(Ljava/lang/Object;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$800(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->setStrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Ljava/lang/Object;)V
    .locals 0

    .line 25
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->validateConstraintParams(Ljava/lang/Object;)V

    return-void
.end method

.method public static attachLayoutWatcher(Landroid/app/Activity;)V
    .locals 3

    .line 291
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 294
    :cond_0
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->WATCHERS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 295
    return-void

    .line 297
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 298
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 301
    :cond_2
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 302
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->getOrCreateState(Landroid/app/Activity;)Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    move-result-object v1

    .line 303
    iget-object v2, v1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->syncRunnable:Ljava/lang/Runnable;

    if-nez v2, :cond_3

    .line 304
    new-instance v2, Lapp/patches/ui/JioPipUiPatchHelper$1;

    invoke-direct {v2, p0, v1}, Lapp/patches/ui/JioPipUiPatchHelper$1;-><init>(Landroid/app/Activity;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)V

    iput-object v2, v1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->syncRunnable:Ljava/lang/Runnable;

    .line 324
    :cond_3
    new-instance v2, Lapp/patches/ui/JioPipUiPatchHelper$2;

    invoke-direct {v2, p0, v1}, Lapp/patches/ui/JioPipUiPatchHelper$2;-><init>(Landroid/app/Activity;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)V

    .line 335
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 336
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->WATCHERS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 337
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 338
    return-void

    .line 299
    :cond_4
    :goto_1
    return-void

    .line 292
    :cond_5
    :goto_2
    return-void
.end method

.method private static captureLandscapeState(Landroid/app/Activity;Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)V
    .locals 1

    .line 737
    invoke-static {p0, p1}, Lapp/patches/ui/JioPipUiPatchHelper;->detectLandscapePlayer(Landroid/app/Activity;Landroid/view/View;)Z

    move-result p1

    .line 738
    iput-boolean p1, p2, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->wasLandscape:Z

    .line 739
    const/4 v0, -0x1

    if-eqz p1, :cond_1

    .line 740
    nop

    .line 742
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 743
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 744
    :goto_1
    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->isLandscapeReqOrientation(I)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 745
    goto :goto_2

    .line 746
    :cond_0
    const/4 v0, 0x6

    :goto_2
    iput v0, p2, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLandOrientation:I

    .line 747
    goto :goto_3

    .line 748
    :cond_1
    iput v0, p2, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLandOrientation:I

    .line 750
    :goto_3
    return-void
.end method

.method public static computeSourceRectHint(Landroid/app/Activity;)Landroid/graphics/Rect;
    .locals 4

    .line 659
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 662
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->getContentRoot(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    .line 663
    if-nez v1, :cond_1

    .line 664
    return-object v0

    .line 666
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, v2, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->findPreferredVideoLeaf(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 667
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 670
    :cond_2
    nop

    .line 671
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->findRenderView(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 672
    const/16 v2, 0x14

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lt v3, v2, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lt v3, v2, :cond_3

    .line 673
    move-object p0, v1

    .line 675
    :cond_3
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 676
    invoke-virtual {p0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 677
    return-object v0

    .line 679
    :cond_4
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result p0

    if-lt p0, v2, :cond_6

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-ge p0, v2, :cond_5

    goto :goto_0

    .line 682
    :cond_5
    return-object v1

    .line 680
    :cond_6
    :goto_0
    return-object v0

    .line 668
    :cond_7
    :goto_1
    return-object v0

    .line 660
    :cond_8
    :goto_2
    return-object v0
.end method

.method public static detachLayoutWatcher(Landroid/app/Activity;)V
    .locals 2

    .line 341
    if-nez p0, :cond_0

    .line 342
    return-void

    .line 344
    :cond_0
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    .line 345
    if-eqz v0, :cond_1

    iget-object v1, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->syncRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    .line 346
    sget-object v1, Lapp/patches/ui/JioPipUiPatchHelper;->MAIN:Landroid/os/Handler;

    iget-object v0, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->syncRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 348
    :cond_1
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->WATCHERS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 349
    if-eqz v0, :cond_2

    .line 350
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 351
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 353
    :try_start_0
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 354
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 357
    :cond_2
    return-void
.end method

.method private static detectLandscapePlayer(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 4

    .line 754
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v1

    invoke-static {v1}, Lapp/patches/ui/JioPipUiPatchHelper;->isLandscapeReqOrientation(I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 755
    return v0

    .line 757
    :catchall_0
    move-exception v1

    :cond_0
    nop

    .line 758
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 760
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v2

    if-nez v2, :cond_1

    .line 761
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 762
    return v0

    .line 764
    :catchall_1
    move-exception v2

    :cond_1
    nop

    .line 765
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 766
    const-string v2, "land_root"

    invoke-static {v1, p0, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 767
    if-eqz v2, :cond_2

    invoke-static {p1, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 768
    return v0

    .line 770
    :cond_2
    const-string v2, "fl_full_player_container"

    invoke-static {v1, p0, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 771
    if-eqz p0, :cond_3

    .line 772
    invoke-static {p1, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    .line 773
    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_3

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-lez p0, :cond_3

    .line 774
    return v0

    .line 777
    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static dismissCustomSettings(Landroid/view/View;)V
    .locals 1

    .line 781
    const-string v0, "com.transsion.player.longvideo.ui.LongVodPlayerView"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->findAnyByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 782
    if-eqz p0, :cond_0

    .line 784
    :try_start_0
    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->dismissOverlay(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 785
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 787
    :cond_0
    :goto_1
    return-void
.end method

.method public static enforcePipUiForView(Landroid/view/View;)V
    .locals 1

    .line 575
    if-nez p0, :cond_0

    .line 576
    return-void

    .line 578
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 579
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_1

    .line 580
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 582
    :cond_1
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    .line 583
    check-cast p0, Landroid/app/Activity;

    .line 584
    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 585
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->enterPipUi(Landroid/app/Activity;)V

    .line 588
    :cond_2
    return-void
.end method

.method private static ensureVideoRenderChainVisible(Landroid/view/View;)V
    .locals 4

    .line 933
    if-nez p0, :cond_0

    .line 934
    return-void

    .line 936
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 937
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 939
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_2

    .line 940
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 942
    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    .line 943
    check-cast p0, Landroid/view/ViewGroup;

    .line 944
    nop

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_5

    .line 945
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 946
    instance-of v2, v0, Landroid/view/SurfaceView;

    if-nez v2, :cond_3

    instance-of v2, v0, Landroid/view/TextureView;

    if-nez v2, :cond_3

    .line 948
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.transsion.player.ui.ORPlayerView"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 949
    :cond_3
    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->ensureVideoRenderChainVisible(Landroid/view/View;)V

    .line 944
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 953
    :cond_5
    return-void
.end method

.method public static enterPipUi(Landroid/app/Activity;)V
    .locals 22

    .line 404
    move-object/from16 v0, p0

    if-eqz v0, :cond_22

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_22

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_d

    .line 407
    :cond_0
    invoke-static/range {p0 .. p0}, Lapp/patches/ui/JioPipUiPatchHelper;->getContentRoot(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    .line 408
    if-nez v1, :cond_1

    .line 409
    return-void

    .line 411
    :cond_1
    invoke-static/range {p0 .. p0}, Lapp/patches/ui/JioPipUiPatchHelper;->getOrCreateState(Landroid/app/Activity;)Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    move-result-object v8

    .line 412
    iget-boolean v2, v8, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->prepared:Z

    if-nez v2, :cond_2

    iget-boolean v2, v8, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->inPipUi:Z

    if-nez v2, :cond_2

    .line 413
    invoke-static {v0, v1, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->captureLandscapeState(Landroid/app/Activity;Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)V

    .line 415
    :cond_2
    const/4 v9, 0x1

    iput-boolean v9, v8, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->prepared:Z

    .line 416
    iput-boolean v9, v8, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->inPipUi:Z

    .line 418
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 419
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 421
    const-string v2, "clPlayer"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 422
    const-string v2, "guideline"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 423
    const-string v2, "or_long_vod_view"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    .line 424
    const-string v2, "video_land_surface"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    .line 425
    const-string v2, "video_portrait_surface"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v15

    .line 426
    const-string v2, "fl_player"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 427
    const-string v2, "fl_full_player_container"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 428
    const-string v2, "middle_root"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 429
    const-string v2, "land_root"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 430
    const-string v2, "portrait_root"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 431
    const-string v2, "v_top_space"

    invoke-static {v0, v10, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 433
    invoke-static {v1}, Lapp/patches/ui/JioPipUiPatchHelper;->dismissCustomSettings(Landroid/view/View;)V

    .line 436
    sget-object v16, Lapp/patches/ui/JioPipUiPatchHelper;->OVERLAY_HIDE_NAMES:[Ljava/lang/String;

    const/16 v17, 0x0

    move v9, v2

    move-object v2, v1

    move/from16 v18, v3

    move-object v3, v0

    move/from16 v19, v4

    move-object v4, v10

    move/from16 v20, v5

    move-object v5, v8

    move/from16 p0, v13

    move v13, v6

    move-object/from16 v6, v16

    move/from16 v16, v15

    move v15, v7

    move/from16 v7, v17

    invoke-static/range {v2 .. v7}, Lapp/patches/ui/JioPipUiPatchHelper;->hideIdList(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Lapp/patches/ui/JioPipUiPatchHelper$PipState;[Ljava/lang/String;Z)V

    .line 437
    sget-object v6, Lapp/patches/ui/JioPipUiPatchHelper;->LAYOUT_GATED_OVERLAYS:[Ljava/lang/String;

    const/4 v7, 0x1

    invoke-static/range {v2 .. v7}, Lapp/patches/ui/JioPipUiPatchHelper;->hideIdList(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Lapp/patches/ui/JioPipUiPatchHelper$PipState;[Ljava/lang/String;Z)V

    .line 438
    sget-object v6, Lapp/patches/ui/JioPipUiPatchHelper;->CHROME_HIDE_NAMES:[Ljava/lang/String;

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lapp/patches/ui/JioPipUiPatchHelper;->hideIdList(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Lapp/patches/ui/JioPipUiPatchHelper$PipState;[Ljava/lang/String;Z)V

    .line 439
    if-eqz v9, :cond_3

    .line 440
    const/4 v2, 0x1

    invoke-static {v1, v9, v8, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->hideAllById(Landroid/view/View;ILapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    goto :goto_0

    .line 439
    :cond_3
    const/4 v2, 0x1

    .line 442
    :goto_0
    const/4 v3, 0x0

    invoke-static {v1, v8, v3}, Lapp/patches/ui/JioPipUiPatchHelper;->hideAllByTags(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 444
    const-string v4, "com.transsion.player.longvideo.ui.LongVodPlayerView"

    invoke-static {v1, v4}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 445
    if-nez v5, :cond_4

    .line 446
    invoke-static {v1, v4}, Lapp/patches/ui/JioPipUiPatchHelper;->findAnyByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 449
    :cond_4
    invoke-static {v1, v0, v10}, Lapp/patches/ui/JioPipUiPatchHelper;->findPreferredVideoLeaf(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 450
    if-nez v0, :cond_5

    if-eqz v5, :cond_5

    .line 451
    move-object v0, v5

    .line 453
    :cond_5
    if-nez v0, :cond_8

    .line 454
    if-eqz v13, :cond_7

    .line 455
    invoke-static {v1, v13}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v4

    .line 456
    if-eqz v4, :cond_7

    instance-of v6, v4, Landroid/view/ViewGroup;

    if-eqz v6, :cond_6

    move-object v6, v4

    check-cast v6, Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-lez v6, :cond_7

    .line 457
    :cond_6
    move-object v0, v4

    .line 460
    :cond_7
    if-nez v0, :cond_8

    if-eqz v15, :cond_8

    .line 461
    invoke-static {v1, v15}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    .line 464
    :cond_8
    if-nez v0, :cond_9

    .line 465
    return-void

    .line 468
    :cond_9
    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->ensureVideoRenderChainVisible(Landroid/view/View;)V

    .line 470
    nop

    .line 471
    nop

    .line 472
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    move-object v7, v0

    move v6, v3

    .line 473
    :goto_1
    instance-of v10, v4, Landroid/view/ViewGroup;

    if-eqz v10, :cond_1e

    .line 474
    check-cast v4, Landroid/view/ViewGroup;

    .line 475
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    .line 476
    move v2, v3

    :goto_2
    if-ge v2, v10, :cond_f

    .line 477
    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 478
    if-ne v3, v7, :cond_a

    .line 479
    move/from16 v21, v10

    goto :goto_4

    .line 481
    :cond_a
    invoke-static {v4, v3, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->isLongVodRootBlackBg(Landroid/view/ViewGroup;Landroid/view/View;I)Z

    move-result v21

    if-eqz v21, :cond_b

    .line 482
    move/from16 v21, v10

    goto :goto_4

    .line 484
    :cond_b
    move/from16 v21, v10

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v10

    .line 485
    if-eqz v9, :cond_c

    if-eq v10, v9, :cond_d

    :cond_c
    if-eqz v12, :cond_e

    if-ne v10, v12, :cond_e

    :cond_d
    const/4 v10, 0x1

    goto :goto_3

    :cond_e
    const/4 v10, 0x0

    .line 487
    :goto_3
    invoke-static {v3, v8, v10}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndHide(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 476
    :goto_4
    add-int/lit8 v2, v2, 0x1

    move/from16 v10, v21

    const/4 v3, 0x0

    goto :goto_2

    .line 490
    :cond_f
    if-ne v4, v1, :cond_10

    .line 491
    invoke-static {v7, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->expandViewToMatchParentIfNeeded(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v1

    or-int/2addr v1, v6

    .line 492
    invoke-static {v7, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndClearPadding(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v2

    or-int v6, v1, v2

    .line 493
    goto/16 :goto_b

    .line 496
    :cond_10
    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v2

    .line 497
    if-eq v7, v0, :cond_1a

    if-eq v7, v5, :cond_1a

    if-eqz v11, :cond_13

    if-eq v2, v11, :cond_11

    goto :goto_6

    :cond_11
    move/from16 v10, v19

    move/from16 v3, v20

    :cond_12
    :goto_5
    move-object/from16 v19, v1

    move/from16 v1, v18

    goto :goto_8

    :cond_13
    :goto_6
    if-eqz v15, :cond_14

    if-eq v2, v15, :cond_11

    :cond_14
    if-eqz v13, :cond_15

    if-eq v2, v13, :cond_11

    :cond_15
    move/from16 v3, v20

    if-eqz v3, :cond_17

    if-eq v2, v3, :cond_16

    goto :goto_7

    :cond_16
    move/from16 v10, v19

    goto :goto_5

    :cond_17
    :goto_7
    move/from16 v10, v19

    if-eqz v10, :cond_18

    if-eq v2, v10, :cond_12

    :cond_18
    move-object/from16 v19, v1

    move/from16 v1, v18

    if-eqz v1, :cond_19

    if-ne v2, v1, :cond_19

    goto :goto_8

    :cond_19
    const/4 v2, 0x0

    goto :goto_9

    :cond_1a
    move/from16 v10, v19

    move/from16 v3, v20

    move-object/from16 v19, v1

    move/from16 v1, v18

    :goto_8
    const/4 v2, 0x1

    .line 507
    :goto_9
    if-eqz v2, :cond_1b

    .line 508
    invoke-static {v7, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->expandViewToMatchParentIfNeeded(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v2

    or-int/2addr v2, v6

    .line 509
    invoke-static {v7, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndClearPadding(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v6

    or-int/2addr v6, v2

    .line 512
    :cond_1b
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getId()I

    move-result v2

    .line 513
    if-eq v4, v5, :cond_1c

    if-eq v2, v11, :cond_1c

    if-eq v2, v15, :cond_1c

    if-eq v2, v13, :cond_1c

    if-eq v2, v3, :cond_1c

    if-eq v2, v10, :cond_1c

    if-eq v2, v1, :cond_1c

    if-eq v2, v14, :cond_1c

    move/from16 v7, v16

    if-ne v2, v7, :cond_1d

    goto :goto_a

    :cond_1c
    move/from16 v7, v16

    .line 522
    :goto_a
    invoke-static {v4, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndClearPadding(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v2

    or-int/2addr v2, v6

    move v6, v2

    .line 525
    :cond_1d
    nop

    .line 526
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 527
    move/from16 v18, v1

    move/from16 v20, v3

    move/from16 v16, v7

    move-object/from16 v1, v19

    const/4 v3, 0x0

    move-object v7, v4

    move/from16 v19, v10

    move-object v4, v2

    const/4 v2, 0x1

    goto/16 :goto_1

    .line 529
    :cond_1e
    :goto_b
    instance-of v1, v5, Landroid/view/ViewGroup;

    if-eqz v1, :cond_20

    invoke-static {v5}, Lapp/patches/ui/JioPipUiPatchHelper;->isHierarchyVisible(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 530
    invoke-static {v5, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndClearPadding(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v1

    or-int/2addr v1, v6

    .line 531
    invoke-static {v5, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->expandViewToMatchParentIfNeeded(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v2

    or-int/2addr v1, v2

    .line 532
    if-eqz v11, :cond_1f

    .line 533
    invoke-virtual {v5, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 534
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1f

    .line 535
    invoke-static {v2, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndClearPadding(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v3

    or-int/2addr v1, v3

    .line 536
    invoke-static {v2, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->expandViewToMatchParentIfNeeded(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v2

    or-int/2addr v1, v2

    move v6, v1

    goto :goto_c

    .line 539
    :cond_1f
    move v6, v1

    :goto_c
    if-eqz p0, :cond_20

    .line 540
    move/from16 v1, p0

    invoke-virtual {v5, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 541
    if-eqz v1, :cond_20

    .line 542
    invoke-static {v1, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndClearPadding(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v2

    or-int/2addr v2, v6

    .line 543
    invoke-static {v1, v8}, Lapp/patches/ui/JioPipUiPatchHelper;->expandViewToMatchParentIfNeeded(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z

    move-result v1

    or-int v6, v2, v1

    .line 548
    :cond_20
    if-eqz v6, :cond_21

    .line 549
    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->requestRenderLayout(Landroid/view/View;)V

    .line 551
    :cond_21
    return-void

    .line 405
    :cond_22
    :goto_d
    return-void
.end method

.method public static exitPipUi(Landroid/app/Activity;)V
    .locals 8

    .line 591
    if-nez p0, :cond_0

    .line 592
    return-void

    .line 594
    :cond_0
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    .line 595
    if-nez v0, :cond_1

    .line 596
    return-void

    .line 598
    :cond_1
    iget-object v1, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLayouts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-ltz v1, :cond_2

    .line 599
    iget-object v3, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLayouts:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;

    invoke-virtual {v3}, Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;->restore()V

    .line 598
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 601
    :cond_2
    iget-object v1, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedPads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    :goto_1
    if-ltz v1, :cond_4

    .line 602
    iget-object v3, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedPads:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;

    .line 603
    iget-object v4, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 604
    if-eqz v4, :cond_3

    .line 605
    iget v5, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->l:I

    iget v6, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->t:I

    iget v7, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->r:I

    iget v3, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->b:I

    invoke-virtual {v4, v5, v6, v7, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 601
    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 608
    :cond_4
    iget-object v1, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedVis:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    :goto_2
    if-ltz v1, :cond_6

    .line 609
    iget-object v3, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedVis:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;

    .line 610
    iget-object v4, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;->ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 611
    if-eqz v4, :cond_5

    .line 612
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 613
    iget v5, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;->alpha:F

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 614
    iget v3, v3, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;->visibility:I

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 608
    :cond_5
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 617
    :cond_6
    iget-boolean v1, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->wasLandscape:Z

    .line 618
    iget v3, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLandOrientation:I

    .line 619
    iget-object v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLayouts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 620
    iget-object v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedPads:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 621
    iget-object v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedVis:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 622
    const/4 v4, 0x0

    iput-boolean v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->prepared:Z

    .line 623
    iput-boolean v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->inPipUi:Z

    .line 624
    iput-boolean v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->wasLandscape:Z

    .line 625
    const/4 v4, -0x1

    iput v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLandOrientation:I

    .line 626
    const/4 v4, 0x0

    iput-object v4, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->lastSyncedRect:Landroid/graphics/Rect;

    .line 628
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_b

    .line 629
    if-eqz v1, :cond_9

    .line 630
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x9c4

    add-long/2addr v0, v4

    sput-wide v0, Lapp/patches/ui/JioPipUiPatchHelper;->sLandscapeExitGuardUntilMs:J

    .line 632
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0

    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->isLandscapeReqOrientation(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 633
    invoke-static {v3}, Lapp/patches/ui/JioPipUiPatchHelper;->isLandscapeReqOrientation(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 634
    goto :goto_3

    .line 635
    :cond_7
    const/4 v3, 0x6

    .line 636
    :goto_3
    invoke-virtual {p0, v3}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 638
    :catchall_0
    move-exception v0

    :cond_8
    :goto_4
    goto :goto_6

    .line 640
    :cond_9
    const-wide/16 v0, 0x0

    sput-wide v0, Lapp/patches/ui/JioPipUiPatchHelper;->sLandscapeExitGuardUntilMs:J

    .line 642
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0

    if-eq v0, v2, :cond_a

    .line 643
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    .line 645
    :catchall_1
    move-exception v0

    :cond_a
    :goto_5
    nop

    .line 648
    :cond_b
    :goto_6
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 649
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 650
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 651
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->findRenderView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 652
    if-eqz p0, :cond_c

    .line 653
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 656
    :cond_c
    return-void
.end method

.method private static expandViewToMatchParentIfNeeded(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z
    .locals 5

    .line 1079
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1080
    return v0

    .line 1082
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1083
    if-nez v1, :cond_1

    .line 1084
    return v0

    .line 1086
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 1087
    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_2

    .line 1088
    check-cast v2, Landroid/view/View;

    .line 1089
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    .line 1090
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 1091
    if-lez v3, :cond_2

    if-lez v2, :cond_2

    .line 1092
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v4

    if-nez v4, :cond_2

    .line 1093
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    if-ne v4, v3, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    if-ne v3, v2, :cond_2

    .line 1094
    invoke-static {p1, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->hasSavedLayout(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1095
    return v0

    .line 1098
    :cond_2
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v2, v3, :cond_3

    .line 1100
    invoke-static {p1, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->hasSavedLayout(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1101
    return v0

    .line 1103
    :cond_3
    invoke-static {p1, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->hasSavedLayout(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1104
    iget-object p1, p1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLayouts:Ljava/util/List;

    new-instance v2, Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;

    invoke-direct {v2, p0}, Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;-><init>(Landroid/view/View;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1106
    :cond_4
    instance-of p1, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_5

    .line 1107
    move-object p1, v1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1108
    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1109
    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1110
    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1111
    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1112
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 1113
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 1115
    :cond_5
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1116
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1117
    invoke-static {v1}, Lapp/patches/ui/JioPipUiPatchHelper;->isConstraintParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1118
    const-string p1, "e"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1119
    const-string p1, "h"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1120
    const-string p1, "i"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1121
    const-string p1, "l"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1122
    const-string p1, "s"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1123
    const-string p1, "v"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1124
    const-string p1, "f"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1125
    const-string p1, "g"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1126
    const-string p1, "j"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1127
    const-string p1, "k"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1128
    const-string p1, "t"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1129
    const-string p1, "u"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1130
    const-string p1, "P"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1131
    const-string p1, "Q"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 1132
    const-string p1, "G"

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v1, p1, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->setFloatField(Ljava/lang/Object;Ljava/lang/String;F)V

    .line 1133
    const-string p1, "H"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->setFloatField(Ljava/lang/Object;Ljava/lang/String;F)V

    .line 1134
    const-string p1, "a0"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setBoolField(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1135
    const-string p1, "b0"

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setBoolField(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1136
    const-string p1, "I"

    const/4 v0, 0x0

    invoke-static {v1, p1, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->setStrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 1137
    invoke-static {v1}, Lapp/patches/ui/JioPipUiPatchHelper;->validateConstraintParams(Ljava/lang/Object;)V

    .line 1139
    :cond_6
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1140
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 1141
    const/4 p0, 0x1

    return p0
.end method

.method private static findAnyByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 1024
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1025
    return-object v0

    .line 1027
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1028
    return-object p0

    .line 1030
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 1031
    check-cast p0, Landroid/view/ViewGroup;

    .line 1032
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1033
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lapp/patches/ui/JioPipUiPatchHelper;->findAnyByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1034
    if-eqz v2, :cond_2

    .line 1035
    return-object v2

    .line 1032
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1039
    :cond_3
    return-object v0
.end method

.method private static findHierarchyVisibleByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 1005
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1008
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->isHierarchyVisible(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1009
    return-object p0

    .line 1011
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 1012
    check-cast p0, Landroid/view/ViewGroup;

    .line 1013
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1014
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1015
    if-eqz v2, :cond_2

    .line 1016
    return-object v2

    .line 1013
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1020
    :cond_3
    return-object v0

    .line 1006
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;
    .locals 3

    .line 986
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 989
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_1

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->isHierarchyVisible(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 990
    return-object p0

    .line 992
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 993
    check-cast p0, Landroid/view/ViewGroup;

    .line 994
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 995
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 996
    if-eqz v2, :cond_2

    .line 997
    return-object v2

    .line 994
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1001
    :cond_3
    return-object v0

    .line 987
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static findPreferredVideoLeaf(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 850
    const-string v0, "or_long_vod_view"

    invoke-static {p1, p2, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 851
    if-eqz v0, :cond_0

    .line 852
    invoke-static {p0, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    .line 853
    if-eqz v0, :cond_0

    .line 854
    return-object v0

    .line 857
    :cond_0
    const-string v0, "com.transsion.player.ui.longvideo.ORLongVodPlayerView"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 858
    if-eqz v0, :cond_1

    .line 859
    return-object v0

    .line 862
    :cond_1
    const-string v0, "video_land_surface"

    invoke-static {p1, p2, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 863
    const-string v1, "video_portrait_surface"

    invoke-static {p1, p2, v1}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 865
    const-string v2, "land_root"

    invoke-static {p1, p2, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 866
    if-eqz v2, :cond_2

    .line 867
    invoke-static {p0, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 868
    if-eqz v2, :cond_2

    if-eqz v0, :cond_2

    .line 869
    invoke-static {v2, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 870
    if-eqz v2, :cond_2

    .line 871
    return-object v2

    .line 876
    :cond_2
    const-string v2, "middle_root"

    invoke-static {p1, p2, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 877
    if-eqz v2, :cond_3

    .line 878
    invoke-static {p0, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 879
    if-eqz v2, :cond_3

    if-eqz v0, :cond_3

    .line 880
    invoke-static {v2, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 881
    if-eqz v2, :cond_3

    .line 882
    return-object v2

    .line 887
    :cond_3
    const-string v2, "portrait_root"

    invoke-static {p1, p2, v2}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 888
    if-eqz p1, :cond_4

    .line 889
    invoke-static {p0, p1}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    .line 890
    if-eqz p1, :cond_4

    if-eqz v1, :cond_4

    .line 891
    invoke-static {p1, v1}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    .line 892
    if-eqz p1, :cond_4

    .line 893
    return-object p1

    .line 898
    :cond_4
    if-eqz v0, :cond_5

    .line 899
    invoke-static {p0, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    .line 900
    if-eqz p1, :cond_5

    .line 901
    return-object p1

    .line 904
    :cond_5
    if-eqz v1, :cond_6

    .line 905
    invoke-static {p0, v1}, Lapp/patches/ui/JioPipUiPatchHelper;->findHierarchyVisibleById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    .line 906
    if-eqz p0, :cond_6

    .line 907
    return-object p0

    .line 910
    :cond_6
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findRenderView(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 914
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 915
    return-object v0

    .line 917
    :cond_0
    instance-of v1, p0, Landroid/view/SurfaceView;

    if-nez v1, :cond_1

    instance-of v1, p0, Landroid/view/TextureView;

    if-eqz v1, :cond_2

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->isHierarchyVisible(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 918
    return-object p0

    .line 920
    :cond_2
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    .line 921
    check-cast p0, Landroid/view/ViewGroup;

    .line 922
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 923
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/JioPipUiPatchHelper;->findRenderView(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 924
    if-eqz v2, :cond_3

    .line 925
    return-object v2

    .line 922
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 929
    :cond_4
    return-object v0
.end method

.method private static getBoolField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 1

    .line 1226
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1227
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1228
    :catchall_0
    move-exception p0

    .line 1229
    return p2
.end method

.method private static getContentRoot(Landroid/app/Activity;)Landroid/view/View;
    .locals 1

    .line 713
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 714
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 717
    :cond_0
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 718
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 719
    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    return-object p0

    .line 715
    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getFloatField(Ljava/lang/Object;Ljava/lang/String;F)F
    .locals 1

    .line 1210
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1211
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1212
    :catchall_0
    move-exception p0

    .line 1213
    return p2
.end method

.method private static getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 1172
    const-string v0, "id"

    invoke-virtual {p0, p2, v0, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static getIntField(Ljava/lang/Object;Ljava/lang/String;I)I
    .locals 1

    .line 1194
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1195
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1196
    :catchall_0
    move-exception p0

    .line 1197
    return p2
.end method

.method private static getOrCreateState(Landroid/app/Activity;)Lapp/patches/ui/JioPipUiPatchHelper$PipState;
    .locals 2

    .line 704
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    .line 705
    if-nez v0, :cond_0

    .line 706
    new-instance v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lapp/patches/ui/JioPipUiPatchHelper$PipState;-><init>(Lapp/patches/ui/JioPipUiPatchHelper$1;)V

    .line 707
    sget-object v1, Lapp/patches/ui/JioPipUiPatchHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    :cond_0
    return-object v0
.end method

.method private static getStrField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1242
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1243
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1244
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_0
    return-object v0

    .line 1245
    :catchall_0
    move-exception p0

    .line 1246
    return-object v0
.end method

.method private static hasSavedLayout(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z
    .locals 3

    .line 1163
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLayouts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1164
    iget-object v2, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLayouts:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;

    iget-object v2, v2, Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;->ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_0

    .line 1165
    const/4 p0, 0x1

    return p0

    .line 1163
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1168
    :cond_1
    return v0
.end method

.method private static hasSavedPad(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z
    .locals 3

    .line 1154
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedPads:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1155
    iget-object v2, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedPads:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;

    iget-object v2, v2, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_0

    .line 1156
    const/4 p0, 0x1

    return p0

    .line 1154
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1159
    :cond_1
    return v0
.end method

.method private static hasSavedVis(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z
    .locals 3

    .line 1145
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedVis:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1146
    iget-object v2, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedVis:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;

    iget-object v2, v2, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;->ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_0

    .line 1147
    const/4 p0, 0x1

    return p0

    .line 1145
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1150
    :cond_1
    return v0
.end method

.method private static hideAllById(Landroid/view/View;ILapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V
    .locals 2

    .line 812
    if-nez p0, :cond_0

    .line 813
    return-void

    .line 815
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p1, :cond_1

    .line 816
    invoke-static {p0, p2, p3}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndHide(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 817
    return-void

    .line 819
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 820
    check-cast p0, Landroid/view/ViewGroup;

    .line 821
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 822
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2, p3}, Lapp/patches/ui/JioPipUiPatchHelper;->hideAllById(Landroid/view/View;ILapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 821
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 825
    :cond_2
    return-void
.end method

.method private static hideAllByTags(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V
    .locals 4

    .line 828
    if-nez p0, :cond_0

    .line 829
    return-void

    .line 831
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 832
    instance-of v1, v0, Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 833
    check-cast v0, Ljava/lang/String;

    .line 834
    move v1, v2

    :goto_0
    sget-object v3, Lapp/patches/ui/JioPipUiPatchHelper;->OVERLAY_TAGS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_2

    .line 835
    sget-object v3, Lapp/patches/ui/JioPipUiPatchHelper;->OVERLAY_TAGS:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 836
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->saveAndHide(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 837
    return-void

    .line 834
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 841
    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 842
    check-cast p0, Landroid/view/ViewGroup;

    .line 843
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_3

    .line 844
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lapp/patches/ui/JioPipUiPatchHelper;->hideAllByTags(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 843
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 847
    :cond_3
    return-void
.end method

.method private static hideIdList(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Lapp/patches/ui/JioPipUiPatchHelper$PipState;[Ljava/lang/String;Z)V
    .locals 2

    .line 803
    const/4 v0, 0x0

    :goto_0
    array-length v1, p4

    if-ge v0, v1, :cond_1

    .line 804
    aget-object v1, p4, v0

    invoke-static {p1, p2, v1}, Lapp/patches/ui/JioPipUiPatchHelper;->getId(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 805
    if-eqz v1, :cond_0

    .line 806
    invoke-static {p0, v1, p3, p5}, Lapp/patches/ui/JioPipUiPatchHelper;->hideAllById(Landroid/view/View;ILapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 803
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 809
    :cond_1
    return-void
.end method

.method private static isConstraintParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 2

    .line 1176
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "androidx.constraintlayout.widget.ConstraintLayout$b"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1177
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "androidx.constraintlayout.widget.ConstraintLayout$LayoutParams"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 1176
    :goto_1
    return p0
.end method

.method private static isHierarchyVisible(Landroid/view/View;)Z
    .locals 1

    .line 974
    nop

    .line 975
    :goto_0
    if-eqz p0, :cond_2

    .line 976
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 977
    const/4 p0, 0x0

    return p0

    .line 979
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 980
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/View;

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    .line 981
    :goto_1
    goto :goto_0

    .line 982
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static isLandscapeReqOrientation(I)Z
    .locals 1

    .line 730
    if-eqz p0, :cond_1

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static isLongVodRootBlackBg(Landroid/view/ViewGroup;Landroid/view/View;I)Z
    .locals 2

    .line 790
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 791
    return v0

    .line 793
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p2

    const/4 v1, -0x1

    if-eq p2, v1, :cond_1

    .line 794
    return v0

    .line 796
    :cond_1
    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    .line 797
    return v0

    .line 799
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "com.transsion.player.longvideo.ui.LongVodPlayerView"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static prepareForPip(Landroid/app/Activity;)V
    .locals 9

    .line 375
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 378
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->getContentRoot(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    .line 379
    if-nez v0, :cond_1

    .line 380
    return-void

    .line 382
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->getOrCreateState(Landroid/app/Activity;)Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    move-result-object v7

    .line 383
    iget-boolean v1, v7, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->prepared:Z

    if-nez v1, :cond_2

    iget-boolean v1, v7, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->inPipUi:Z

    if-nez v1, :cond_2

    .line 384
    invoke-static {p0, v0, v7}, Lapp/patches/ui/JioPipUiPatchHelper;->captureLandscapeState(Landroid/app/Activity;Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)V

    .line 385
    const/4 v1, 0x1

    iput-boolean v1, v7, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->prepared:Z

    .line 386
    iget-boolean v1, v7, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->wasLandscape:Z

    if-eqz v1, :cond_2

    .line 387
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x5dc

    add-long/2addr v1, v3

    sput-wide v1, Lapp/patches/ui/JioPipUiPatchHelper;->sLandscapeExitGuardUntilMs:J

    .line 390
    :cond_2
    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->dismissCustomSettings(Landroid/view/View;)V

    .line 391
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 392
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 393
    sget-object v5, Lapp/patches/ui/JioPipUiPatchHelper;->OVERLAY_HIDE_NAMES:[Ljava/lang/String;

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v3, v8

    move-object v4, v7

    invoke-static/range {v1 .. v6}, Lapp/patches/ui/JioPipUiPatchHelper;->hideIdList(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Lapp/patches/ui/JioPipUiPatchHelper$PipState;[Ljava/lang/String;Z)V

    .line 394
    sget-object v5, Lapp/patches/ui/JioPipUiPatchHelper;->LAYOUT_GATED_OVERLAYS:[Ljava/lang/String;

    invoke-static/range {v1 .. v6}, Lapp/patches/ui/JioPipUiPatchHelper;->hideIdList(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Lapp/patches/ui/JioPipUiPatchHelper$PipState;[Ljava/lang/String;Z)V

    .line 395
    const/4 p0, 0x0

    invoke-static {v0, v7, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->hideAllByTags(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V

    .line 396
    return-void

    .line 376
    :cond_3
    :goto_0
    return-void
.end method

.method private static requestRenderLayout(Landroid/view/View;)V
    .locals 4

    .line 956
    if-nez p0, :cond_0

    .line 957
    return-void

    .line 959
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 960
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 961
    check-cast p0, Landroid/view/ViewGroup;

    .line 962
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 963
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 964
    instance-of v2, v1, Landroid/view/SurfaceView;

    if-nez v2, :cond_1

    instance-of v2, v1, Landroid/view/TextureView;

    if-nez v2, :cond_1

    .line 966
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.transsion.player.ui.ORPlayerView"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 967
    :cond_1
    invoke-static {v1}, Lapp/patches/ui/JioPipUiPatchHelper;->requestRenderLayout(Landroid/view/View;)V

    .line 962
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 971
    :cond_3
    return-void
.end method

.method public static restorePreparedIfCanceled(Landroid/app/Activity;)V
    .locals 2

    .line 360
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 363
    :cond_0
    sget-object v0, Lapp/patches/ui/JioPipUiPatchHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    .line 364
    if-eqz v0, :cond_1

    iget-boolean v1, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->prepared:Z

    if-eqz v1, :cond_1

    iget-boolean v0, v0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->inPipUi:Z

    if-nez v0, :cond_1

    .line 365
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->exitPipUi(Landroid/app/Activity;)V

    .line 367
    :cond_1
    return-void

    .line 361
    :cond_2
    :goto_0
    return-void
.end method

.method private static saveAndClearPadding(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)Z
    .locals 2

    .line 1064
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1065
    return v0

    .line 1067
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    if-nez v1, :cond_1

    .line 1068
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    if-nez v1, :cond_1

    .line 1069
    return v0

    .line 1071
    :cond_1
    invoke-static {p1, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->hasSavedPad(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1072
    iget-object p1, p1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedPads:Ljava/util/List;

    new-instance v1, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;

    invoke-direct {v1, p0}, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;-><init>(Landroid/view/View;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1074
    :cond_2
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 1075
    const/4 p0, 0x1

    return p0
.end method

.method private static saveAndHide(Landroid/view/View;Lapp/patches/ui/JioPipUiPatchHelper$PipState;Z)V
    .locals 1

    .line 1043
    if-nez p0, :cond_0

    .line 1044
    return-void

    .line 1046
    :cond_0
    invoke-static {p1, p0}, Lapp/patches/ui/JioPipUiPatchHelper;->hasSavedVis(Lapp/patches/ui/JioPipUiPatchHelper$PipState;Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1047
    iget-object p1, p1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedVis:Ljava/util/List;

    new-instance v0, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;

    invoke-direct {v0, p0}, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;-><init>(Landroid/view/View;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1049
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1050
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p1

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_2

    .line 1051
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1053
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    .line 1054
    const/16 v0, 0x8

    if-eqz p2, :cond_3

    move p2, v0

    goto :goto_0

    :cond_3
    const/4 p2, 0x4

    .line 1055
    :goto_0
    if-ne p1, v0, :cond_4

    .line 1056
    return-void

    .line 1058
    :cond_4
    if-eq p1, p2, :cond_5

    .line 1059
    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 1061
    :cond_5
    return-void
.end method

.method public static scheduleEnforce(Landroid/app/Activity;)V
    .locals 4

    .line 554
    if-nez p0, :cond_0

    .line 555
    return-void

    .line 557
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 558
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 561
    :cond_1
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 562
    new-instance v1, Lapp/patches/ui/JioPipUiPatchHelper$3;

    invoke-direct {v1, p0}, Lapp/patches/ui/JioPipUiPatchHelper$3;-><init>(Landroid/app/Activity;)V

    .line 570
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 571
    sget-object p0, Lapp/patches/ui/JioPipUiPatchHelper;->MAIN:Landroid/os/Handler;

    const-wide/16 v2, 0x8c

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 572
    return-void

    .line 559
    :cond_2
    :goto_0
    return-void
.end method

.method private static setBoolField(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 1

    .line 1235
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1236
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1237
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1238
    return-void
.end method

.method private static setFloatField(Ljava/lang/Object;Ljava/lang/String;F)V
    .locals 1

    .line 1219
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1220
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1221
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1222
    return-void
.end method

.method private static setIntField(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1

    .line 1203
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1204
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1205
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1206
    return-void
.end method

.method private static setStrField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1252
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1253
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1254
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1255
    return-void
.end method

.method public static shouldSuppressAutoRotation()Z
    .locals 6

    .line 723
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActiveActivityInPip()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 724
    return v1

    .line 726
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lapp/patches/ui/JioPipUiPatchHelper;->sLandscapeExitGuardUntilMs:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static syncUserPausedFlag(Landroid/app/Activity;Z)V
    .locals 2

    .line 686
    if-nez p0, :cond_0

    .line 687
    return-void

    .line 689
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 690
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 693
    :cond_1
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const-string v0, "com.transsion.player.longvideo.ui.LongVodPlayerView"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->findAnyByClassName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 694
    if-eqz p0, :cond_2

    .line 696
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "y"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 697
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 698
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 699
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 701
    :cond_2
    return-void

    .line 691
    :cond_3
    :goto_1
    return-void
.end method

.method private static validateConstraintParams(Ljava/lang/Object;)V
    .locals 4

    .line 1182
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "c"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1183
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1184
    return-void

    .line 1185
    :catchall_0
    move-exception v1

    .line 1187
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "validate"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1188
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 1189
    :catchall_1
    move-exception p0

    :goto_0
    nop

    .line 1190
    return-void
.end method
