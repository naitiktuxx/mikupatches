.class public final Lapp/patches/ui/PlayerV2FixesHelper;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;,
        Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;,
        Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;
    }
.end annotation


# static fields
.field private static final HIDE_LOCAL_SKIP_RUNNABLE:Ljava/lang/Runnable;

.field private static final MAIN:Landroid/os/Handler;

.field private static final SEEK_SAFETY_TIMEOUT_MS:J = 0x898L

.field private static final SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

.field private static final STALL_TIMEOUT_MS:J = 0x514L

.field private static final STALL_WATCHDOG:Ljava/lang/Runnable;

.field private static final TAG_CONTROL_HIDING:I = 0x7f0a9834

.field private static final TAG_DISABLED_GRAYED:I = 0x7f0a9842

.field private static final TAG_FEED_SCROLL_ATTACHED:I = 0x7f0a9841

.field private static final TAG_MORPH_INIT_KEY:I = 0x7f0a9824

.field private static final TAG_PORTRAIT_BV_WIDGET:Ljava/lang/String; = "jio_bv_portrait_horiz_widget"

.field private static final TAG_SKIP_DRAWABLE:I = 0x7f0a9830

.field private static final TAG_SKIP_ONLY_ACTIVE:I = 0x7f0a9832

.field private static sActivePlayerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sAutoStallActive:Z

.field private static sExplicitLoading:Z

.field private static sFetchLoadingActive:Z

.field private static sLastPosMs:J

.field private static sLocalSkipAccum:I

.field private static sLocalSkipForward:Z

.field private static sLocalSkipRootRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sPreSeekPosMs:J

.field private static sSeekLoadingActive:Z

.field private static sSeekStartedAtMs:J

.field private static sSeekTargetMs:J

.field private static sUserPaused:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    .line 55
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipForward:Z

    .line 56
    sput v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    .line 58
    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$1;

    invoke-direct {v1}, Lapp/patches/ui/PlayerV2FixesHelper$1;-><init>()V

    sput-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->HIDE_LOCAL_SKIP_RUNNABLE:Ljava/lang/Runnable;

    .line 71
    const-wide/16 v1, -0x1

    sput-wide v1, Lapp/patches/ui/PlayerV2FixesHelper;->sLastPosMs:J

    .line 72
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 73
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    .line 74
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 75
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    .line 76
    const-wide/16 v3, 0x0

    sput-wide v3, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekStartedAtMs:J

    .line 77
    sput-wide v1, Lapp/patches/ui/PlayerV2FixesHelper;->sPreSeekPosMs:J

    .line 78
    sput-wide v1, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekTargetMs:J

    .line 81
    new-instance v0, Lapp/patches/ui/PlayerV2FixesHelper$2;

    invoke-direct {v0}, Lapp/patches/ui/PlayerV2FixesHelper$2;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

    .line 92
    new-instance v0, Lapp/patches/ui/PlayerV2FixesHelper$3;

    invoke-direct {v0}, Lapp/patches/ui/PlayerV2FixesHelper$3;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 44
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipRootRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 44
    sput p0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    return p0
.end method

.method static synthetic access$1100(Landroid/view/View;)V
    .locals 0

    .line 44
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/view/View;)Z
    .locals 0

    .line 44
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->areLocalControlsVisible(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Ljava/lang/Object;I)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->stepLocalEpisode(Ljava/lang/Object;I)V

    return-void
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 44
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipForward:Z

    return v0
.end method

.method static synthetic access$300(Landroid/view/View;Z)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->hideLocalSkipVisuals(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 44
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    return v0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 44
    sput-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    return p0
.end method

.method static synthetic access$500()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 44
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 44
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    return v0
.end method

.method static synthetic access$700()Z
    .locals 1

    .line 44
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    return v0
.end method

.method static synthetic access$702(Z)Z
    .locals 0

    .line 44
    sput-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    return p0
.end method

.method static synthetic access$800()Z
    .locals 1

    .line 44
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    return v0
.end method

.method static synthetic access$900(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 0

    .line 44
    invoke-static {p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static applyDownloadedBadge(Landroid/view/View;)V
    .locals 5

    .line 1956
    if-nez p0, :cond_0

    return-void

    .line 1958
    :cond_0
    :try_start_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1959
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 1960
    const-string v1, "Downloaded"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1961
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1962
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1963
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "ic_downloaded_completed"

    const-string v4, "drawable"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1964
    if-eqz v1, :cond_1

    .line 1965
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 1969
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1970
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1971
    return-void
.end method

.method public static applyLoadingUi(Landroid/view/View;Z)V
    .locals 12

    .line 593
    if-nez p0, :cond_0

    return-void

    .line 594
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result v0

    .line 595
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findPortraitLoadingContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 596
    const-string v2, "vd_include_load"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 597
    const-string v3, "progressBar"

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 598
    const-string v4, "iv_middle_pause"

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 599
    if-nez v4, :cond_1

    const-string v4, "vd_pause"

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 600
    :cond_1
    const-string v5, "ivCenterPause"

    invoke-static {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 601
    const-string v6, "ll_middle_bottom_controller"

    invoke-static {p0, v6}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 602
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v7, v7, Landroid/view/View;

    if-eqz v7, :cond_2

    .line 603
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    goto :goto_0

    .line 604
    :cond_2
    const/4 v7, 0x0

    .line 606
    :goto_0
    const/4 v8, 0x4

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    if-eqz p1, :cond_b

    .line 607
    if-eqz v4, :cond_3

    .line 608
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 609
    invoke-virtual {v4, v8}, Landroid/view/View;->setVisibility(I)V

    .line 611
    :cond_3
    if-eqz v5, :cond_4

    .line 612
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 613
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    .line 615
    :cond_4
    if-eqz v0, :cond_7

    .line 616
    if-eqz v2, :cond_5

    .line 617
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 618
    invoke-virtual {v2, v9}, Landroid/view/View;->setVisibility(I)V

    .line 620
    :cond_5
    if-eqz v1, :cond_6

    .line 621
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 622
    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 624
    :cond_6
    if-eqz v3, :cond_a

    .line 625
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 626
    invoke-virtual {v3, v11}, Landroid/view/View;->setAlpha(F)V

    .line 627
    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 630
    :cond_7
    if-eqz v3, :cond_8

    .line 631
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 632
    invoke-virtual {v3, v9}, Landroid/view/View;->setVisibility(I)V

    .line 634
    :cond_8
    if-eqz v2, :cond_9

    .line 635
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 636
    invoke-virtual {v2, v11}, Landroid/view/View;->setAlpha(F)V

    .line 637
    invoke-virtual {v2, v10}, Landroid/view/View;->setVisibility(I)V

    .line 639
    :cond_9
    if-eqz v1, :cond_a

    .line 640
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 641
    invoke-virtual {v1, v11}, Landroid/view/View;->setAlpha(F)V

    .line 642
    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    .line 643
    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->ensureSpinnerChildVisible(Landroid/view/View;)V

    .line 646
    :cond_a
    :goto_1
    return-void

    .line 649
    :cond_b
    if-eqz v2, :cond_c

    .line 650
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 651
    invoke-virtual {v2, v9}, Landroid/view/View;->setVisibility(I)V

    .line 653
    :cond_c
    if-eqz v1, :cond_d

    .line 654
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 655
    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 657
    :cond_d
    if-eqz v3, :cond_e

    .line 658
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 659
    invoke-virtual {v3, v9}, Landroid/view/View;->setVisibility(I)V

    .line 661
    :cond_e
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncPlayPauseState(Landroid/view/View;)V

    .line 662
    const-string p1, "cl_bottom_control"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 663
    if-nez p1, :cond_f

    const-string p1, "vd_land_bottom_controller"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 664
    :cond_f
    const/4 p0, 0x1

    if-eqz v0, :cond_10

    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->areControlsVisibleCompat(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_10

    move p1, p0

    goto :goto_2

    :cond_10
    move p1, v10

    .line 665
    :goto_2
    const/4 v1, 0x0

    if-eqz v5, :cond_12

    .line 666
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 667
    invoke-virtual {v5, v11}, Landroid/view/View;->setAlpha(F)V

    .line 668
    invoke-virtual {v5, v11}, Landroid/view/View;->setScaleX(F)V

    .line 669
    invoke-virtual {v5, v11}, Landroid/view/View;->setScaleY(F)V

    .line 670
    invoke-virtual {v5, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 671
    if-eqz p1, :cond_11

    move v2, v10

    goto :goto_3

    :cond_11
    move v2, v8

    :goto_3
    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    .line 673
    :cond_12
    if-eqz v0, :cond_16

    if-eqz v7, :cond_16

    if-nez p1, :cond_16

    .line 674
    const-string p1, "ivBackward"

    invoke-static {v7, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 675
    const-string v2, "ivForward"

    invoke-static {v7, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 676
    const v3, 0x7f0a9832

    if-eqz p1, :cond_13

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14

    :cond_13
    if-eqz v2, :cond_15

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 677
    invoke-virtual {v2, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    :cond_14
    move p1, p0

    goto :goto_4

    :cond_15
    move p1, v10

    .line 678
    :goto_4
    if-nez p1, :cond_16

    .line 679
    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    .line 682
    :cond_16
    if-eqz v4, :cond_1a

    .line 683
    if-nez v0, :cond_18

    if-eqz v6, :cond_17

    invoke-static {v6}, Lapp/patches/ui/PlayerV2FixesHelper;->areControlsVisibleCompat(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_18

    :cond_17
    goto :goto_5

    :cond_18
    move p0, v10

    .line 684
    :goto_5
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 685
    invoke-virtual {v4, v11}, Landroid/view/View;->setAlpha(F)V

    .line 686
    invoke-virtual {v4, v11}, Landroid/view/View;->setScaleX(F)V

    .line 687
    invoke-virtual {v4, v11}, Landroid/view/View;->setScaleY(F)V

    .line 688
    invoke-virtual {v4, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 689
    if-eqz p0, :cond_19

    move v8, v10

    :cond_19
    invoke-virtual {v4, v8}, Landroid/view/View;->setVisibility(I)V

    .line 691
    :cond_1a
    return-void
.end method

.method private static varargs applyPressFeedbackCompat([Landroid/view/View;)V
    .locals 5

    .line 2335
    if-eqz p0, :cond_4

    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_3

    .line 2336
    :cond_0
    nop

    .line 2337
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v0, :cond_2

    aget-object v4, p0, v2

    .line 2338
    if-eqz v4, :cond_1

    goto :goto_1

    .line 2337
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move-object v4, v3

    .line 2340
    :goto_1
    if-nez v4, :cond_3

    return-void

    .line 2342
    :cond_3
    :try_start_0
    const-string v0, "app.patches.ui.JioPlayerSettingsHelper"

    .line 2343
    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 2342
    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2344
    const-string v1, "applyPressFeedback"

    const-class v2, [Landroid/view/View;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2345
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 2346
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 2347
    return-void

    .line 2335
    :cond_4
    :goto_3
    return-void
.end method

.method private static areControlsVisibleCompat(Landroid/view/View;)Z
    .locals 3

    .line 536
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 537
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v2, 0x7f0a9834

    invoke-virtual {p0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 539
    :cond_1
    :try_start_0
    const-string v1, "com.transsion.player.longvideo.ui.PlayerAnimationHelper"

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 540
    const-string v1, "areControlsVisible"

    const-class v2, Landroid/view/View;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 541
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 542
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    .line 543
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 545
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 546
    const/4 p0, 0x1

    return p0

    .line 536
    :cond_3
    :goto_0
    return v0
.end method

.method private static areLocalControlsVisible(Landroid/view/View;)Z
    .locals 6

    .line 2082
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2083
    :cond_0
    const-string v1, "vd_land_bottom_controller"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 2084
    const-string v2, "land_view1"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 2085
    const v2, 0x7f0a9834

    const v3, 0x3d4ccccd    # 0.05f

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 2086
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_1

    .line 2087
    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v5

    cmpl-float v5, v5, v3

    if-lez v5, :cond_1

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2088
    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v0

    .line 2089
    :goto_0
    if-eqz p0, :cond_2

    .line 2090
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_2

    .line 2091
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v5

    cmpl-float v3, v5, v3

    if-lez v3, :cond_2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2092
    invoke-virtual {p0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    move p0, v4

    goto :goto_1

    :cond_2
    move p0, v0

    .line 2093
    :goto_1
    if-nez v1, :cond_3

    if-eqz p0, :cond_4

    :cond_3
    move v0, v4

    :cond_4
    return v0
.end method

.method public static attachFeedScroll(Ljava/lang/Object;)V
    .locals 4

    .line 928
    if-nez p0, :cond_0

    return-void

    .line 930
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getView"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 931
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 932
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_1

    return-void

    .line 933
    :cond_1
    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findDetailRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 934
    if-nez p0, :cond_2

    return-void

    .line 935
    :cond_2
    const-string v0, "extension_container"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 936
    if-nez p0, :cond_3

    return-void

    .line 937
    :cond_3
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 938
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 939
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 940
    if-eqz v0, :cond_4

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v3, -0x2

    if-eq v1, v3, :cond_4

    .line 941
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 942
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 944
    :cond_4
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_5

    .line 945
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 947
    :catchall_0
    move-exception p0

    :cond_5
    :goto_0
    nop

    .line 948
    return-void
.end method

.method public static attachLocalMiddleControls(Ljava/lang/Object;Landroid/view/View;)V
    .locals 8

    .line 1484
    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    .line 1485
    :cond_0
    const-string v0, "local_btn_rewind"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 1486
    const-string v1, "local_btn_forward"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 1487
    const-string v2, "local_btn_settings"

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 1488
    const-string v3, "vd_pause"

    invoke-static {p1, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1489
    const-string v4, "vd_land_iv_back"

    invoke-static {p1, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 1490
    const-string v5, "vd_screen_change"

    invoke-static {p1, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 1492
    const/4 v6, 0x0

    invoke-static {v0, v6}, Lapp/patches/ui/PlayerV2FixesHelper;->installSkipDrawableV2(Landroid/view/View;Z)V

    .line 1493
    const/4 v7, 0x1

    invoke-static {v1, v7}, Lapp/patches/ui/PlayerV2FixesHelper;->installSkipDrawableV2(Landroid/view/View;Z)V

    .line 1494
    if-eqz v3, :cond_1

    .line 1495
    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalPauseFromPlayer(Ljava/lang/Object;Landroid/view/View;)V

    .line 1499
    :cond_1
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    .line 1501
    new-instance v2, Lapp/patches/ui/PlayerV2FixesHelper$7;

    invoke-direct {v2, p0}, Lapp/patches/ui/PlayerV2FixesHelper$7;-><init>(Ljava/lang/Object;)V

    .line 1508
    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1509
    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1511
    :cond_3
    filled-new-array {v0, v1, v3, v4, v5}, [Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyPressFeedbackCompat([Landroid/view/View;)V

    .line 1512
    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->areLocalControlsVisible(Landroid/view/View;)Z

    move-result p0

    invoke-static {p1, p0, v6}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlay(Landroid/view/View;ZZ)V

    .line 1514
    new-instance p0, Lapp/patches/ui/PlayerV2FixesHelper$8;

    invoke-direct {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper$8;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 1521
    return-void

    .line 1484
    :cond_4
    :goto_0
    return-void
.end method

.method public static bindLocalLandControls(Ljava/lang/Object;Landroid/view/View;)V
    .locals 14

    .line 1524
    if-eqz p0, :cond_c

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 1525
    :cond_0
    const-string v0, "vd_land_toolbar"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1526
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 1528
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "setReferencedIds"

    const-class v4, [I

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v2, [I

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1529
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 1530
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1532
    :cond_1
    const-string v0, "ivBackward"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1533
    const-string v0, "ivForward"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 1534
    const-string v0, "ivCenterPause"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 1535
    const-string v0, "vd_land_iv_back"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 1536
    const-string v0, "tvPlaySpeed"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 1537
    const-string v0, "ll_play_scale"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    .line 1539
    invoke-static {v3, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->installSkipDrawableV2(Landroid/view/View;Z)V

    .line 1540
    const/4 v0, 0x1

    invoke-static {v4, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->installSkipDrawableV2(Landroid/view/View;Z)V

    .line 1541
    if-eqz v5, :cond_2

    .line 1542
    invoke-static {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalLandPauseFromPlayer(Ljava/lang/Object;Landroid/view/View;)V

    .line 1546
    :cond_2
    const-string v1, "tv_language"

    invoke-static {p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1547
    instance-of v7, v1, Landroid/widget/TextView;

    const-string v8, "string"

    if-eqz v7, :cond_4

    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 1548
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "language"

    invoke-virtual {v11, v13, v8, v12}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 1549
    if-eqz v11, :cond_3

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 1550
    :cond_3
    const-string v11, "Language"

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1552
    :cond_4
    :goto_1
    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    .line 1554
    const-string v1, "tvSubtitleSetting"

    invoke-static {p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1555
    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    .line 1556
    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->areLocalControlsVisible(Landroid/view/View;)Z

    move-result v1

    invoke-static {p1, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlay(Landroid/view/View;ZZ)V

    .line 1559
    const-string v1, "iv_play_scale"

    invoke-static {p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1560
    instance-of v7, v1, Landroid/widget/ImageView;

    if-eqz v7, :cond_7

    .line 1561
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 1562
    const/high16 v11, 0x41c00000    # 24.0f

    invoke-static {v7, v11}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 1563
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    .line 1564
    if-eqz v12, :cond_6

    iget v13, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v13, v11, :cond_5

    iget v13, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v13, v11, :cond_6

    .line 1565
    :cond_5
    iput v11, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1566
    iput v11, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1567
    invoke-virtual {v1, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1569
    :cond_6
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 1570
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "drawable"

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const-string v13, "ic_player_fit_v2"

    invoke-virtual {v11, v13, v12, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 1571
    if-eqz v7, :cond_7

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1573
    :cond_7
    const-string v1, "tv_play_scale"

    invoke-static {p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1574
    instance-of v7, v1, Landroid/widget/TextView;

    if-eqz v7, :cond_9

    .line 1575
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1576
    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_9

    .line 1577
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v12, "fit"

    invoke-virtual {v11, v12, v8, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1578
    if-eqz v1, :cond_8

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_2

    .line 1579
    :cond_8
    const-string v1, "Fit"

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1584
    :cond_9
    :goto_2
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalEpisodeNav(Ljava/lang/Object;Landroid/view/View;)V

    .line 1587
    const-string p0, "iv_lock"

    invoke-static {p1, p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 1588
    instance-of p0, v8, Landroid/widget/TextView;

    const-string v1, ""

    if-eqz p0, :cond_a

    .line 1590
    :try_start_1
    const-string p0, "app.patches.ui.JioPlayerUiV2Helper"

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-static {p0, v2, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1591
    const-string v7, "syncLockPill"

    const-class v11, Landroid/view/View;

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v11, v12}, [Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {p0, v7, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 1592
    invoke-virtual {v8}, Landroid/view/View;->isSelected()Z

    move-result v11

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v8, v11}, [Ljava/lang/Object;

    move-result-object v11

    const/4 v12, 0x0

    invoke-virtual {v7, v12, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1593
    const-string v7, "attachLockGuard"

    const-class v11, Landroid/view/View;

    filled-new-array {v11}, [Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {p0, v7, v11}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 1594
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1595
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v12, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1598
    goto :goto_3

    .line 1596
    :catchall_1
    move-exception v0

    .line 1597
    move-object p0, v8

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1600
    :cond_a
    :goto_3
    const-string p0, "tvRotate"

    invoke-static {p1, p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 1601
    instance-of p0, v7, Landroid/widget/TextView;

    if-eqz p0, :cond_b

    .line 1602
    move-object p0, v7

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1603
    invoke-virtual {v7, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1606
    :cond_b
    filled-new-array/range {v3 .. v10}, [Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyPressFeedbackCompat([Landroid/view/View;)V

    .line 1607
    return-void

    .line 1524
    :cond_c
    :goto_4
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 1

    .line 2589
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2590
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 2589
    :cond_1
    :goto_0
    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static enforceDisabledEpAlpha(Landroid/view/View;)V
    .locals 1

    .line 738
    if-nez p0, :cond_0

    return-void

    .line 739
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 740
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 741
    const v0, 0x3ec28f5c    # 0.38f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 743
    :cond_1
    return-void
.end method

.method private static ensureSpinnerChildVisible(Landroid/view/View;)V
    .locals 5

    .line 573
    instance-of v0, p0, Landroid/widget/ProgressBar;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 574
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 575
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 576
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 577
    return-void

    .line 579
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 580
    check-cast p0, Landroid/view/ViewGroup;

    .line 581
    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 582
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 583
    instance-of v4, v3, Landroid/widget/ProgressBar;

    if-eqz v4, :cond_1

    .line 584
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 585
    invoke-virtual {v3, v1}, Landroid/view/View;->setAlpha(F)V

    .line 586
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 581
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 590
    :cond_2
    return-void
.end method

.method public static findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 2566
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2567
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 2568
    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_1
    return-object v0

    .line 2566
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static findDetailRoot(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 1312
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1313
    :goto_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 1314
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    .line 1315
    const-string v2, "subjectDetailLayout"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v2, "cdl"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1316
    return-object v1

    .line 1318
    :cond_0
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1319
    goto :goto_0

    .line 1320
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 1867
    nop

    .line 1868
    :goto_0
    if-eqz p0, :cond_0

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    .line 1870
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 1871
    :catch_0
    move-exception v0

    .line 1872
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 1873
    goto :goto_0

    .line 1875
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static findFirstRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 2

    .line 1324
    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    return-object p0

    .line 1325
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 1326
    check-cast p0, Landroid/view/ViewGroup;

    .line 1327
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 1328
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findFirstRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    .line 1329
    if-eqz v1, :cond_1

    return-object v1

    .line 1327
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1332
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findLocalEpisodeIndex(Ljava/util/List;Ljava/lang/Object;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/Object;",
            ")I"
        }
    .end annotation

    .line 2451
    const/4 v0, -0x1

    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    if-nez p1, :cond_0

    goto :goto_3

    .line 2452
    :cond_0
    const-string v1, "getResourceId"

    invoke-static {p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->readStringProp(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2453
    const-string v3, "getUrl"

    invoke-static {p1, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->readStringProp(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2454
    const/4 v5, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 2455
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 2456
    if-nez v6, :cond_1

    goto :goto_1

    .line 2457
    :cond_1
    if-eq v6, p1, :cond_5

    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    .line 2458
    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    invoke-static {v6, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->readStringProp(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2459
    return v5

    .line 2461
    :cond_3
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    invoke-static {v6, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->readStringProp(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 2462
    return v5

    .line 2454
    :cond_4
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 2457
    :cond_5
    :goto_2
    return v5

    .line 2465
    :cond_6
    return v0

    .line 2451
    :cond_7
    :goto_3
    return v0
.end method

.method private static findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 2385
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 2386
    :cond_0
    move-object v1, p0

    .line 2387
    :goto_0
    if-eqz v1, :cond_5

    .line 2388
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v2

    .line 2389
    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 2391
    :try_start_0
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v2

    .line 2392
    const-string v3, "middle_root"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "land_root"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    .line 2393
    :cond_1
    return-object v1

    .line 2395
    :catchall_0
    move-exception v2

    :cond_2
    nop

    .line 2397
    :cond_3
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 2398
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_4

    check-cast v1, Landroid/view/View;

    goto :goto_1

    :cond_4
    move-object v1, v0

    .line 2399
    :goto_1
    goto :goto_0

    .line 2400
    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    :cond_6
    return-object p0
.end method

.method private static findLocalSkipArrow(Landroid/view/View;ZZ)Landroid/view/View;
    .locals 0

    .line 2410
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 2411
    :cond_0
    if-eqz p2, :cond_2

    .line 2412
    if-eqz p1, :cond_1

    const-string p1, "ivForward"

    goto :goto_0

    :cond_1
    const-string p1, "ivBackward"

    :goto_0
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 2414
    :cond_2
    if-eqz p1, :cond_3

    const-string p1, "local_btn_forward"

    goto :goto_1

    :cond_3
    const-string p1, "local_btn_rewind"

    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 1284
    move-object v0, p0

    .line 1285
    :goto_0
    const/4 v1, 0x0

    const-string v2, "LongVodPlayerView"

    if-eqz v0, :cond_2

    .line 1286
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1287
    return-object v0

    .line 1289
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1290
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/view/View;

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 1291
    :goto_1
    goto :goto_0

    .line 1292
    :cond_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1293
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findViewByClassSuffix(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 1295
    :cond_3
    return-object v1
.end method

.method private static findMethodByNameAndArity(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 2524
    nop

    .line 2525
    :goto_0
    if-eqz p0, :cond_2

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_2

    .line 2526
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2527
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2528
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, p2, :cond_0

    .line 2529
    const/4 p0, 0x1

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2530
    return-object v3

    .line 2527
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2533
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 2534
    goto :goto_0

    .line 2535
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static varargs findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 2510
    nop

    .line 2511
    :goto_0
    if-eqz p0, :cond_0

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    .line 2513
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2514
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2515
    return-object v0

    .line 2516
    :catch_0
    move-exception v0

    .line 2517
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 2518
    goto :goto_0

    .line 2520
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findPlayerOverlayContainerForDim(Landroid/view/View;)Landroid/view/View;
    .locals 6

    .line 1927
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1928
    :cond_0
    nop

    .line 1929
    move-object v0, p0

    .line 1930
    :goto_0
    const-string v1, "v_player_controls_dim"

    if-eqz v0, :cond_4

    .line 1931
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    .line 1932
    move-object v2, v0

    check-cast v2, Landroid/view/ViewGroup;

    .line 1933
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 1934
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1935
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1936
    return-object v4

    .line 1933
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1940
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1941
    instance-of v2, v0, Landroid/view/View;

    if-nez v2, :cond_3

    goto :goto_2

    .line 1942
    :cond_3
    check-cast v0, Landroid/view/View;

    .line 1943
    goto :goto_0

    .line 1944
    :cond_4
    :goto_2
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static findPortraitLoadingContainer(Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 339
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 340
    :cond_0
    const-string v0, "layout_loading"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 341
    if-eqz v0, :cond_1

    return-object v0

    .line 342
    :cond_1
    const-string v0, "vd_surface_loading"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static findViewByClassSuffix(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 1299
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1300
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 1301
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 1302
    check-cast p0, Landroid/view/ViewGroup;

    .line 1303
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1304
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findViewByClassSuffix(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1305
    if-eqz v2, :cond_2

    return-object v2

    .line 1303
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1308
    :cond_3
    return-object v0
.end method

.method public static formatLocalRemainingTime(Landroid/widget/TextView;Landroid/widget/TextView;JJ)V
    .locals 2

    .line 2540
    const-wide/16 v0, 0x0

    cmp-long v0, p4, v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    move-wide p4, p2

    .line 2541
    :goto_0
    :try_start_0
    invoke-static {p2, p3, p4, p5}, Lapp/patches/ui/PlayerV2FixesHelper;->formatRemainingClock(JJ)Ljava/lang/String;

    move-result-object p2

    .line 2542
    if-eqz p0, :cond_1

    .line 2543
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2544
    if-eqz p1, :cond_2

    .line 2545
    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 2547
    :cond_1
    if-eqz p1, :cond_2

    .line 2548
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2549
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 2551
    :catchall_0
    move-exception p0

    :cond_2
    :goto_1
    nop

    .line 2552
    return-void
.end method

.method private static formatRemainingClock(JJ)Ljava/lang/String;
    .locals 6

    .line 2555
    sub-long/2addr p2, p0

    const-wide/16 p0, 0x3e8

    div-long/2addr p2, p0

    const-wide/16 p0, 0x0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 2556
    const-wide/16 v0, 0xe10

    div-long v2, p2, v0

    .line 2557
    rem-long v0, p2, v0

    const-wide/16 v4, 0x3c

    div-long/2addr v0, v4

    .line 2558
    rem-long/2addr p2, v4

    .line 2559
    cmp-long p0, v2, p0

    if-lez p0, :cond_0

    .line 2560
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p1, v0, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%d:%02d:%02d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2562
    :cond_0
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 1

    .line 2580
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 2581
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2582
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 2583
    :catchall_0
    move-exception p0

    .line 2584
    return p2
.end method

.method private static getFieldContext(Ljava/lang/Object;Ljava/lang/String;)Landroid/content/Context;
    .locals 2

    .line 1368
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1369
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1370
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1371
    instance-of p1, p0, Landroid/content/Context;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_0
    return-object v0

    .line 1372
    :catchall_0
    move-exception p0

    .line 1373
    return-object v0
.end method

.method private static getFieldView(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 1357
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1358
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1359
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1360
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_0
    return-object v0

    .line 1361
    :catchall_0
    move-exception p0

    .line 1362
    return-object v0
.end method

.method private static getLocalCurrentBean(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 2418
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 2420
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "S0"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-static {v1, v2, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2421
    if-eqz v1, :cond_1

    .line 2422
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2423
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2425
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 2426
    return-object v0
.end method

.method private static getLocalEpisodeList(Ljava/lang/Object;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 2430
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 2432
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "o1"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-static {v1, v2, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2433
    if-eqz v1, :cond_1

    .line 2434
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2435
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2436
    if-eqz p0, :cond_1

    .line 2437
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "i"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2438
    if-eqz p0, :cond_1

    .line 2439
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "f"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2440
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_1

    .line 2441
    check-cast p0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2446
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 2447
    return-object v0
.end method

.method private static getLocalRootView(Ljava/lang/Object;)Landroid/view/View;
    .locals 5

    .line 2366
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 2368
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "n2"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 2369
    if-eqz v2, :cond_1

    .line 2370
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2371
    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 2373
    :catchall_0
    move-exception v2

    :cond_1
    nop

    .line 2375
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "D0"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 2376
    if-eqz v2, :cond_2

    .line 2377
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2378
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 2380
    :catchall_1
    move-exception p0

    :cond_2
    nop

    .line 2381
    return-object v0
.end method

.method private static grayOutButton(Landroid/view/View;)V
    .locals 2

    .line 1378
    if-nez p0, :cond_0

    return-void

    .line 1379
    :cond_0
    const v0, 0x7f0a9842

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1380
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1381
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1382
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1383
    invoke-virtual {p0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1384
    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 1385
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 1386
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 1387
    const v0, 0x3eb33333    # 0.35f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1388
    return-void
.end method

.method public static handleCenterHideIfLoading(Landroid/view/View;)Z
    .locals 9

    .line 355
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 356
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 357
    const/4 v2, -0x1

    if-eq v1, v2, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_6

    .line 360
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 363
    nop

    .line 364
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_local_hide_root

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    :cond_local_hide_root

    .line 365
    const-string v3, "centerControlLayout"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ivCenterPause"

    const-string v5, "progressBar"

    const/4 v6, 0x1

    const/4 v7, 0x4

    if-eqz v3, :cond_8

    .line 366
    invoke-static {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 367
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 393
    :cond_2
    return v0

    .line 368
    :cond_3
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 369
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 370
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 371
    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 372
    if-eqz v3, :cond_4

    .line 373
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 374
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 376
    :cond_4
    const-string v3, "ivBackward"

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 377
    const v4, 0x7f0a9832

    if-eqz v3, :cond_5

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 378
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 379
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 381
    :cond_5
    const-string v3, "ivForward"

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 382
    if-eqz p0, :cond_6

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 383
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 384
    invoke-virtual {p0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 386
    :cond_6
    if-eqz v1, :cond_7

    .line 387
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 388
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 389
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 391
    :cond_7
    return v6

    .line 395
    :cond_8
    const-string v3, "iv_middle_pause"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    const-string v3, "vd_pause"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_3

    .line 404
    :cond_9
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 405
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_1

    :cond_a
    move-object v1, v2

    .line 406
    :goto_1
    invoke-static {v1, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 407
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_c

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_2

    .line 412
    :cond_b
    return v0

    .line 408
    :cond_c
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 409
    invoke-virtual {p0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 410
    return v6

    .line 414
    :cond_d
    return v0

    .line 396
    :cond_e
    :goto_3
    if-eqz v2, :cond_f

    move-object v1, v2

    goto :goto_4

    :cond_f
    move-object v1, p0

    :goto_4
    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findPortraitLoadingContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 397
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_11

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_10

    goto :goto_5

    .line 402
    :cond_10
    return v0

    .line 398
    :cond_11
    :goto_5
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 399
    invoke-virtual {p0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 400
    return v6

    .line 361
    :catchall_0
    move-exception p0

    .line 362
    return v0

    .line 357
    :cond_12
    :goto_6
    return v0
.end method

.method public static handleLocalDoubleTap(Ljava/lang/Object;Landroid/view/MotionEvent;)V
    .locals 7

    .line 1697
    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_9

    .line 1699
    :cond_0
    nop

    .line 1701
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "b1"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1702
    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    move-object v2, v0

    .line 1703
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v2

    move-object v2, v0

    .line 1705
    :goto_1
    const/4 v3, 0x1

    if-eqz v2, :cond_2

    :try_start_1
    invoke-virtual {v2}, Landroid/view/View;->isSelected()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1706
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1707
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v2, p0}, Landroid/view/View;->setAlpha(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 1709
    :try_start_2
    const-string p0, "app.patches.ui.JioPlayerUiV2Helper"

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-static {p0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1710
    const-string p1, "onLockToggleV2"

    const-class v1, Landroid/view/View;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v4}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 1711
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 1712
    :catchall_1
    move-exception p0

    :goto_2
    nop

    .line 1713
    return-void

    .line 1716
    :cond_2
    nop

    .line 1718
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "Q0"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1719
    instance-of v4, v2, Landroid/view/View;

    if-eqz v4, :cond_3

    check-cast v2, Landroid/view/View;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :cond_3
    move-object v2, v0

    .line 1720
    :goto_3
    goto :goto_4

    :catchall_2
    move-exception v2

    move-object v2, v0

    .line 1721
    :goto_4
    if-nez v2, :cond_4

    .line 1722
    :try_start_4
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 1725
    :cond_4
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    .line 1726
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    .line 1727
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_5

    .line 1728
    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 1729
    invoke-virtual {v2, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1730
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 1731
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    aget v4, v4, v1

    int-to-float v4, v4

    sub-float/2addr v5, v4

    move v4, v2

    .line 1734
    :cond_5
    const/4 v2, 0x0

    cmpl-float v2, v4, v2

    if-lez v2, :cond_6

    div-float/2addr v5, v4

    goto :goto_5

    :cond_6
    const/high16 v5, 0x3f000000    # 0.5f

    .line 1735
    :goto_5
    const v2, 0x3eb851ec    # 0.36f

    cmpg-float v2, v5, v2

    const v4, 0x3f23d70a    # 0.64f

    if-ltz v2, :cond_8

    cmpl-float v2, v5, v4

    if-lez v2, :cond_7

    goto :goto_6

    .line 1742
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "d2"

    const-class v4, Landroid/view/MotionEvent;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-static {v0, v2, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1743
    if-eqz v0, :cond_a

    .line 1744
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1745
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 1736
    :cond_8
    :goto_6
    cmpl-float p1, v5, v4

    if-lez p1, :cond_9

    move p1, v3

    goto :goto_7

    :cond_9
    move p1, v1

    .line 1737
    :goto_7
    const-string v2, "com.transsion.player.longvideo.ui.DoubleTapHelper"

    .line 1738
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    .line 1737
    invoke-static {v2, v1, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1739
    const-string v2, "onDoubleTapSkip"

    const-class v4, Ljava/lang/Object;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1740
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p0, p1, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1741
    goto :goto_8

    .line 1748
    :catchall_3
    move-exception p0

    :cond_a
    :goto_8
    nop

    .line 1749
    return-void

    .line 1697
    :cond_b
    :goto_9
    return-void
.end method

.method private static hideLocalSkipVisuals(Landroid/view/View;Z)V
    .locals 5

    .line 2262
    if-nez p0, :cond_0

    return-void

    .line 2263
    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "tv_skip_forward_badge"

    goto :goto_0

    :cond_1
    const-string v0, "tv_skip_backward_badge"

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 2264
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_2

    .line 2265
    nop

    .line 2266
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2267
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x8c

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v3, Lapp/patches/ui/PlayerV2FixesHelper$13;

    invoke-direct {v3, v0}, Lapp/patches/ui/PlayerV2FixesHelper$13;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2273
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2275
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalLandRoot(Landroid/view/View;)Z

    move-result v0

    .line 2276
    invoke-static {p0, p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalSkipArrow(Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object p1

    .line 2277
    if-eqz p1, :cond_3

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v3, 0x7f0a9832

    invoke-virtual {p1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2278
    const/4 v2, 0x0

    invoke-virtual {p1, v3, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2279
    nop

    .line 2280
    nop

    .line 2281
    nop

    .line 2282
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2283
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xa0

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lapp/patches/ui/PlayerV2FixesHelper$14;

    invoke-direct {v2, p1, v0, p0}, Lapp/patches/ui/PlayerV2FixesHelper$14;-><init>(Landroid/view/View;ZLandroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 2297
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2299
    :cond_3
    return-void
.end method

.method private static installSkipDrawableV2(Landroid/view/View;Z)V
    .locals 5

    .line 2302
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 2303
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->shouldBlockShowForLoading(Landroid/view/View;)Z

    check-cast p0, Landroid/widget/ImageView;

    .line 2304
    const v0, 0x7f0a9830

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2305
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 2304
    :goto_0
    const-string v2, "SkipArrowDrawable"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2306
    return-void

    .line 2309
    :cond_2
    :try_start_0
    const-string v1, "app.patches.ui.JioPlayerUiV2Helper$SkipArrowDrawable"

    .line 2310
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 2309
    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 2311
    const-class v2, Landroid/content/Context;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v4}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 2312
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 2313
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 2314
    invoke-virtual {p0, v0, p1}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 2315
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 2316
    invoke-virtual {p0, v3, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 2317
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 2318
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 2319
    return-void
.end method

.method public static isAnyLoadingActive(Landroid/view/View;)Z
    .locals 3

    .line 346
    const/4 v1, 0x1

    if-eqz p0, :cond_online_flags

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_check_local_tree

    move-object p0, v0

    goto :cond_0

    :cond_check_local_tree
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_online_flags

    const-string v0, "land_root"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_check_middle_tree

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_check_middle_tree

    move-object p0, v0

    goto :cond_0

    :cond_check_middle_tree
    const-string v2, "middle_root"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_local_marker

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object p0, v2

    goto :cond_0

    :cond_local_marker
    if-eqz v0, :cond_online_flags

    goto :goto_local_spinner

    :goto_local_spinner
    goto :cond_0

    :cond_online_flags
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    if-nez v0, :cond_4

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-nez v0, :cond_4

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    if-nez v0, :cond_4

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sFetchLoadingActive:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 347
    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    .line 348
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnySpinnerViewVisible(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    :cond_2
    return v0

    .line 346
    :cond_4
    :goto_1
    return v1
.end method

.method public static isPlayPauseBlockedByLoading(Landroid/view/View;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    if-eq v1, p0, :cond_2

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string v1, "w"

    invoke-static {p0, v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method private static hideLegacyFetchSpinner(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    const-string v0, "miku_fetch_loading"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public static setStreamFetchLoading(Ljava/lang/Object;Landroid/view/ViewGroup;Z)Z
    .locals 2

    sput-boolean p2, Lapp/patches/ui/PlayerV2FixesHelper;->sFetchLoadingActive:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-string v1, "miku_fetch_loading"

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_1

    :cond_0
    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_5

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_5

    const/4 p1, 0x1

    if-nez p2, :cond_2

    sget-boolean p2, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    if-nez p2, :cond_2

    sget-boolean p2, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-nez p2, :cond_2

    sget-boolean p2, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    if-eqz p2, :cond_3

    :cond_2
    move v0, p1

    :cond_3
    if-eqz v0, :cond_4

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->hideLegacyFetchSpinner(Landroid/view/View;)V

    :cond_4
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    return p1

    :cond_5
    return v0
.end method

.method private static isAnySpinnerViewVisible(Landroid/view/View;)Z
    .locals 3

    .line 527
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findPortraitLoadingContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 528
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 529
    return v1

    .line 531
    :cond_0
    const-string v0, "progressBar"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 532
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object p0, v0

    :cond_2
    const-string v0, "miku_fetch_loading"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isLandscape(Landroid/view/View;)Z
    .locals 5

    .line 116
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 118
    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 119
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 120
    if-eqz v1, :cond_1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 121
    return v2

    .line 125
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 126
    if-eqz v1, :cond_3

    .line 128
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "n"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 129
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 130
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 131
    if-eqz v1, :cond_2

    const-string v3, "LAND"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 132
    return v2

    .line 134
    :catchall_0
    move-exception v1

    :cond_2
    nop

    .line 136
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 137
    if-eqz p0, :cond_4

    .line 138
    const-string v1, "fl_full_player_container"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 139
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_4

    .line 140
    return v2

    .line 143
    :cond_4
    return v0

    .line 116
    :cond_5
    :goto_0
    return v0
.end method

.method public static isLocalDetailScreen(Landroid/view/View;)Z
    .locals 2

    .line 1391
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1393
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 1394
    if-eqz p0, :cond_1

    const-string v1, "resourceHeaderView"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 1395
    :catchall_0
    move-exception p0

    .line 1396
    return v0
.end method

.method private static isLocalLandRoot(Landroid/view/View;)Z
    .locals 3

    .line 2404
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2405
    :cond_0
    const-string v1, "centerControlLayout"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 2406
    :cond_1
    const-string v1, "local_btn_rewind"

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    move v0, v2

    :cond_2
    return v0
.end method

.method private static isLocalLayerPlaying(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "H"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isPlaying"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    :cond_1
    nop

    return v0
.end method

.method private static getLocalPauseButton(Ljava/lang/Object;Landroid/view/View;)Landroid/view/View;
    .locals 4

    if-nez p1, :cond_0

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalLandRoot(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ivCenterPause"

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    if-eqz p0, :cond_3

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "f2"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-static {v0, v1, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_2

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_2
    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_3
    :goto_0
    if-eqz p1, :cond_4

    const-string p0, "vd_pause"

    invoke-static {p1, p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    goto :goto_1

    :cond_4
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private static getMorphPlayingState(Landroid/view/View;)Ljava/lang/Boolean;
    .locals 5

    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PlayPauseMorphDrawable"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isPlaying"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    check-cast p0, Ljava/lang/Boolean;

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasRecentMorphTransition(Landroid/view/View;)Z
    .locals 6

    const v0, 0x7f0a9836

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Long;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-ltz p0, :cond_1

    const-wide/16 v4, 0x1f4

    cmp-long p0, v2, v4

    if-gez p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static resolveLocalLoadingEndPlaying(Ljava/lang/Object;Landroid/view/View;)Z
    .locals 1

    if-eqz p1, :cond_0

    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->hasRecentMorphTransition(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0a9837

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalLayerPlaying(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static syncLocalPauseFromPlayer(Ljava/lang/Object;Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->resolveLocalLoadingEndPlaying(Ljava/lang/Object;Landroid/view/View;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v1, 0x7f0a9837

    invoke-virtual {p1, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    return-void
.end method

.method private static applyLocalLandPauseIcon(Landroid/view/View;ZZ)V
    .locals 2

    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v1, 0x7f0a9837

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-static {p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    return-void
.end method

.method private static syncLocalLandPauseFromPlayer(Ljava/lang/Object;Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->resolveLocalLoadingEndPlaying(Ljava/lang/Object;Landroid/view/View;)Z

    move-result p0

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLocalLandPauseIcon(Landroid/view/View;ZZ)V

    return-void
.end method

.method public static onLocalLandPlayPauseChanged(Ljava/lang/Object;Landroid/view/View;Z)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const v1, 0x7f0a9836

    invoke-virtual {p1, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLocalLandPauseIcon(Landroid/view/View;ZZ)V

    if-eqz p0, :cond_1

    const-string p1, "z"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p0, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalLoadingChanged(Ljava/lang/Object;Z)V

    :cond_1
    return-void
.end method

.method public static isPlayerActuallyPlaying(Landroid/view/View;)Z
    .locals 5

    .line 216
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 217
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 218
    :cond_0
    const-string v1, "y"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 219
    return v2

    .line 222
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "e"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 223
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 224
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 225
    if-eqz p0, :cond_2

    .line 226
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "isPlaying"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 227
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 228
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_2

    .line 229
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 232
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 233
    sget-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    xor-int/2addr p0, v0

    return p0
.end method

.method public static isVerticalGestureHostLandscape(Ljava/lang/Object;)Z
    .locals 3

    .line 1336
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 1337
    :cond_0
    const-string v1, "b"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->getFieldView(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1338
    if-nez v2, :cond_1

    const-string v2, "c"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->getFieldView(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1339
    :cond_1
    if-nez v2, :cond_2

    const-string v2, "j"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->getFieldView(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1340
    :cond_2
    if-nez v2, :cond_3

    const-string v2, "k"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->getFieldView(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1341
    :cond_3
    if-eqz v2, :cond_4

    .line 1342
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result p0

    return p0

    .line 1344
    :cond_4
    const-string v2, "a"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->getFieldContext(Ljava/lang/Object;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v2

    .line 1345
    if-nez v2, :cond_5

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->getFieldContext(Ljava/lang/Object;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v2

    .line 1346
    :cond_5
    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 1347
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    .line 1348
    if-eqz p0, :cond_7

    .line 1349
    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne p0, v1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1352
    :cond_7
    return v0
.end method

.method public static neutralizeLocalHeaderDescription(Landroid/view/View;)V
    .locals 7

    .line 1401
    const-string v0, "iv_title_chevron"

    if-nez p0, :cond_0

    return-void

    .line 1403
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 1404
    if-eqz p0, :cond_5

    const-string v1, "resourceHeaderView"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 1406
    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 1407
    if-nez v1, :cond_2

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1408
    :cond_2
    const/4 v0, 0x0

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 1409
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1410
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1411
    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V

    .line 1414
    :cond_3
    const-string v1, "v_detail_hot_zone"

    const-string v3, "tvMovieTitle"

    const-string v4, "tvMovieInfo"

    const-string v5, "ll_score"

    const-string v6, "tv_score"

    filled-new-array {v1, v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v1

    .line 1415
    move v3, v2

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_6

    aget-object v4, v1, v3

    .line 1416
    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 1417
    if-eqz v4, :cond_4

    .line 1418
    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1419
    invoke-virtual {v4, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1420
    invoke-virtual {v4, v2}, Landroid/view/View;->setClickable(Z)V

    .line 1421
    invoke-virtual {v4, v2}, Landroid/view/View;->setFocusable(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1415
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1404
    :cond_5
    :goto_1
    return-void

    .line 1424
    :catchall_0
    move-exception p0

    :cond_6
    nop

    .line 1425
    return-void
.end method

.method public static onLoadingStateChangedV2(Landroid/view/View;Z)V
    .locals 3

    .line 479
    if-nez p0, :cond_0

    return-void

    .line 480
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 481
    sput-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    .line 482
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 483
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 484
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sFetchLoadingActive:Z

    .line 485
    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v2, Lapp/patches/ui/PlayerV2FixesHelper;->SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 486
    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v2, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 488
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->hideLegacyFetchSpinner(Landroid/view/View;)V

    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v2, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 490
    :goto_0
    if-nez p1, :cond_2

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-nez p1, :cond_2

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    if-nez p1, :cond_2

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sFetchLoadingActive:Z

    if-eqz p1, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 491
    return-void
.end method

.method public static onLocalDoubleTapSkipVisual(Ljava/lang/Object;ZI)V
    .locals 2

    .line 1752
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, p2, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->triggerLocalSkipVisual(Ljava/lang/Object;Landroid/view/View;ZIZ)V

    .line 1753
    return-void
.end method

.method public static onLocalLoadingChanged(Ljava/lang/Object;Z)V
    .locals 8

    .line 1817
    if-nez p0, :cond_0

    return-void

    .line 1818
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 1819
    if-eqz v0, :cond_c

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalLandRoot(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_2

    .line 1820
    :cond_1
    const-string v1, "progressBar"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1821
    const-string v2, "ivCenterPause"

    invoke-static {v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1822
    const-string v3, "centerControlLayout"

    invoke-static {v0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1823
    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->areLocalControlsVisible(Landroid/view/View;)Z

    move-result v0

    .line 1825
    const/4 v4, 0x4

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz p1, :cond_4

    .line 1826
    if-eqz v2, :cond_2

    .line 1827
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1828
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1830
    :cond_2
    if-eqz v3, :cond_3

    .line 1831
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1832
    invoke-virtual {v3, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1833
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1835
    :cond_3
    if-eqz v1, :cond_b

    .line 1836
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1837
    invoke-virtual {v1, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1838
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 1841
    :cond_4
    const/16 p1, 0x8

    if-eqz v1, :cond_5

    .line 1842
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1843
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    .line 1845
    :cond_5
    if-eqz v2, :cond_7

    .line 1846
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1847
    invoke-virtual {v2, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1848
    invoke-virtual {v2, v6}, Landroid/view/View;->setScaleX(F)V

    .line 1849
    invoke-virtual {v2, v6}, Landroid/view/View;->setScaleY(F)V

    .line 1850
    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 1851
    if-eqz v0, :cond_6

    move v4, v5

    :cond_6
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1852
    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalLandPauseFromPlayer(Ljava/lang/Object;Landroid/view/View;)V

    .line 1854
    :cond_7
    if-nez v0, :cond_b

    if-eqz v3, :cond_b

    .line 1855
    const-string p0, "ivBackward"

    invoke-static {v3, p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 1856
    const-string v0, "ivForward"

    invoke-static {v3, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1857
    const v1, 0x7f0a9832

    if-eqz p0, :cond_8

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    :cond_8
    if-eqz v0, :cond_a

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1858
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    :cond_9
    const/4 v5, 0x1

    goto :goto_0

    :cond_a
    nop

    .line 1859
    :goto_0
    if-nez v5, :cond_b

    .line 1860
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 1864
    :cond_b
    :goto_1
    return-void

    .line 1819
    :cond_c
    :goto_2
    return-void
.end method

.method public static onLocalProgressTick(Ljava/lang/Object;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalLandRoot(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "progressBar"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_skip_clear_spinner

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_skip_clear_spinner

    const-string v1, "z"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_skip_clear_spinner

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalLoadingChanged(Ljava/lang/Object;Z)V

    :cond_skip_clear_spinner
    const-string v1, "ivCenterPause"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->hasRecentMorphTransition(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    :cond_3
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalLayerPlaying(Ljava/lang/Object;)Z

    move-result p0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_4

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v1, p0, :cond_5

    :cond_4
    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLocalLandPauseIcon(Landroid/view/View;ZZ)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static onLocalSkipButtonClick(Ljava/lang/Object;Landroid/view/View;Z)V
    .locals 5

    .line 1756
    if-nez p0, :cond_0

    return-void

    .line 1758
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "v1"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1759
    if-eqz v1, :cond_1

    .line 1760
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1761
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1763
    :catchall_0
    move-exception v1

    :cond_1
    :goto_0
    nop

    .line 1764
    invoke-static {p0, p1, p2, v0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->triggerLocalSkipVisual(Ljava/lang/Object;Landroid/view/View;ZIZ)V

    .line 1766
    :try_start_1
    const-string p1, "com.transsion.player.longvideo.ui.DoubleTapHelper"

    .line 1767
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 1766
    invoke-static {p1, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 1768
    const-string v1, "onDoubleTapSkip"

    const-class v2, Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1769
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {p0, p2, v0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1770
    :catchall_1
    move-exception p0

    :goto_1
    nop

    .line 1771
    return-void
.end method

.method public static onNativeIsPlayingChanged(Landroid/view/View;Z)V
    .locals 2

    .line 327
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 328
    if-nez p0, :cond_0

    return-void

    .line 329
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "w"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 332
    :cond_1
    const/4 v0, 0x1

    if-eqz p1, :cond_2

    const-string p1, "y"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2

    move v1, v0

    .line 333
    :cond_2
    xor-int/lit8 p1, v1, 0x1

    sput-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 334
    const-string p1, "iv_middle_pause"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 335
    const-string p1, "ivCenterPause"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 336
    return-void

    .line 330
    :cond_3
    :goto_0
    return-void
.end method

.method public static onPlayerPausedOrStopped(Landroid/view/View;)V
    .locals 2

    .line 560
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 561
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 562
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    if-eqz v0, :cond_1

    .line 563
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 564
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    .line 565
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 566
    if-eqz p0, :cond_1

    .line 567
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 570
    :cond_1
    return-void
.end method

.method public static onPlayerProgressTick(Landroid/view/View;J)V
    .locals 9

    .line 494
    if-nez p0, :cond_0

    return-void

    .line 495
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 496
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-eqz v0, :cond_3

    sget-wide v5, Lapp/patches/ui/PlayerV2FixesHelper;->sPreSeekPosMs:J

    cmp-long v0, p1, v5

    if-eqz v0, :cond_3

    sget-wide v5, Lapp/patches/ui/PlayerV2FixesHelper;->sPreSeekPosMs:J

    sub-long v5, p1, v5

    .line 498
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/16 v7, 0x384

    cmp-long v0, v5, v7

    if-gtz v0, :cond_2

    sget-wide v5, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekTargetMs:J

    cmp-long v0, v5, v2

    if-ltz v0, :cond_1

    sget-wide v5, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekTargetMs:J

    sub-long v5, p1, v5

    .line 499
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/16 v7, 0xfa0

    cmp-long v0, v5, v7

    if-lez v0, :cond_2

    .line 500
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sget-wide v7, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekStartedAtMs:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0xb4

    cmp-long v0, v5, v7

    if-ltz v0, :cond_3

    :cond_2
    move v0, v1

    goto :goto_0

    :cond_3
    move v0, v4

    .line 501
    :goto_0
    if-eqz v0, :cond_4

    .line 502
    sput-boolean v4, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    .line 503
    sget-object v5, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v6, Lapp/patches/ui/PlayerV2FixesHelper;->SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 505
    :cond_4
    cmp-long v2, p1, v2

    if-lez v2, :cond_6

    sget-wide v2, Lapp/patches/ui/PlayerV2FixesHelper;->sLastPosMs:J

    cmp-long v2, p1, v2

    if-eqz v2, :cond_6

    .line 506
    sput-wide p1, Lapp/patches/ui/PlayerV2FixesHelper;->sLastPosMs:J

    .line 507
    sput-boolean v4, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    sput-boolean v4, Lapp/patches/ui/PlayerV2FixesHelper;->sFetchLoadingActive:Z

    .line 508
    sget-object p1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object p2, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 509
    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-eqz p1, :cond_5

    .line 510
    sput-boolean v4, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 512
    :cond_5
    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    if-nez p1, :cond_6

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    if-nez p1, :cond_6

    .line 513
    sget-object p1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object p2, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    const-wide/16 v2, 0x514

    invoke-virtual {p1, p2, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 516
    :cond_6
    if-nez v0, :cond_7

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-nez p1, :cond_b

    .line 517
    :cond_7
    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    if-nez p1, :cond_9

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-nez p1, :cond_9

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    if-nez p1, :cond_9

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sFetchLoadingActive:Z

    if-eqz p1, :cond_8

    goto :goto_1

    :cond_8
    move v1, v4

    .line 518
    :cond_9
    :goto_1
    if-nez v1, :cond_a

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnySpinnerViewVisible(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 519
    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    goto :goto_2

    .line 520
    :cond_a
    if-eqz v0, :cond_b

    .line 521
    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 524
    :cond_b
    :goto_2
    return-void
.end method

.method public static onPlayerResumed(Landroid/view/View;)V
    .locals 3

    .line 550
    if-nez p0, :cond_0

    return-void

    .line 551
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 552
    const/4 p0, 0x0

    sput-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 553
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 554
    sget-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    if-nez p0, :cond_1

    sget-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    if-nez p0, :cond_1

    .line 555
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    const-wide/16 v1, 0x514

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 557
    :cond_1
    return-void
.end method

.method public static onSeekReleased(Landroid/view/View;J)V
    .locals 3

    .line 464
    if-nez p0, :cond_0

    return-void

    .line 465
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 466
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 467
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 468
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    .line 469
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekStartedAtMs:J

    .line 470
    sget-wide v1, Lapp/patches/ui/PlayerV2FixesHelper;->sLastPosMs:J

    sput-wide v1, Lapp/patches/ui/PlayerV2FixesHelper;->sPreSeekPosMs:J

    .line 471
    sput-wide p1, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekTargetMs:J

    .line 472
    sget-object p1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object p2, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 473
    sget-object p1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object p2, Lapp/patches/ui/PlayerV2FixesHelper;->SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 474
    sget-object p1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object p2, Lapp/patches/ui/PlayerV2FixesHelper;->SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

    const-wide/16 v1, 0x898

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 475
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 476
    return-void
.end method

.method public static onSeekScrubbing(Landroid/view/View;)V
    .locals 1

    .line 455
    if-nez p0, :cond_0

    return-void

    .line 456
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 457
    const/4 p0, 0x0

    sput-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sSeekLoadingActive:Z

    .line 458
    sput-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 459
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->SEEK_SAFETY_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 460
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 461
    return-void
.end method

.method private static pulseSkipDrawableV2(Landroid/view/View;Z)V
    .locals 3

    .line 2322
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 2323
    :cond_0
    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->installSkipDrawableV2(Landroid/view/View;Z)V

    .line 2324
    const p1, 0x7f0a9830

    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    .line 2325
    if-eqz p0, :cond_1

    .line 2327
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "playPulse"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 2328
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2329
    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2330
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 2332
    :cond_1
    return-void
.end method

.method private static readStringProp(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2469
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 2471
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2472
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    .line 2473
    :catchall_0
    move-exception p0

    .line 2474
    return-object v0
.end method

.method public static refreshLocalEpisodeNav(Ljava/lang/Object;)V
    .locals 2

    .line 1684
    if-nez p0, :cond_0

    return-void

    .line 1685
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 1686
    if-nez v0, :cond_1

    return-void

    .line 1687
    :cond_1
    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$11;

    invoke-direct {v1, p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$11;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 1694
    return-void
.end method

.method public static renderPortraitBrightnessVolume(Landroid/view/View;Landroid/view/ViewGroup;ZI)V
    .locals 5

    .line 746
    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 747
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 748
    const/16 v0, 0xc8

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 750
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 751
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v4, -0x2

    if-eqz v2, :cond_1

    .line 752
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 753
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 754
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 755
    const/16 v2, 0x31

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 756
    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 757
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 758
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 759
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 760
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 761
    :cond_1
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_2

    .line 762
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 763
    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 764
    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 765
    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 766
    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 767
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 768
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 769
    const-string v2, "i"

    invoke-static {v1, v2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 770
    const-string v2, "l"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 771
    const-string v2, "t"

    invoke-static {v1, v2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 772
    const-string v2, "v"

    invoke-static {v1, v2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 773
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 761
    :cond_2
    :goto_0
    nop

    .line 776
    :goto_1
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 777
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 778
    move v1, v0

    :goto_2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const-string v3, "jio_bv_portrait_horiz_widget"

    if-ge v1, v2, :cond_4

    .line 779
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 780
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 781
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 778
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 785
    :cond_4
    nop

    .line 786
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 787
    instance-of v2, v1, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;

    if-eqz v2, :cond_5

    .line 788
    check-cast v1, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;

    goto :goto_3

    .line 790
    :cond_5
    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;

    invoke-direct {v1, p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;-><init>(Landroid/content/Context;)V

    .line 791
    invoke-virtual {v1, v3}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->setTag(Ljava/lang/Object;)V

    .line 792
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/high16 v3, 0x43280000    # 168.0f

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {v2, v3, p0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    :goto_3
    invoke-virtual {v1, p2, p3}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->updateState(ZI)V

    .line 795
    invoke-virtual {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->setVisibility(I)V

    .line 796
    return-void

    .line 746
    :cond_6
    :goto_4
    return-void
.end method

.method public static resolveControlShowAlpha(Landroid/view/View;)F
    .locals 3

    .line 2067
    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p0, :cond_0

    return v0

    .line 2068
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v2, 0x7f0a9842

    invoke-virtual {p0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 2069
    :goto_1
    if-nez v1, :cond_3

    return v0

    .line 2071
    :cond_3
    :try_start_0
    const-string v0, "btn_prev_episode"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x3ec28f5c    # 0.38f

    if-eqz v0, :cond_4

    return v1

    .line 2072
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    .line 2073
    const/4 v2, -0x1

    if-eq v0, v2, :cond_5

    .line 2074
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    .line 2075
    const-string v0, "tvPlayNext"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_5

    return v1

    .line 2077
    :catchall_0
    move-exception p0

    :cond_5
    nop

    .line 2078
    const p0, 0x3eb33333    # 0.35f

    return p0
.end method

.method private static scheduleMorphSettleCheck(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V
    .locals 2

    .line 285
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$4;

    invoke-direct {v1, p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper$4;-><init>(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V

    const-wide/16 p0, 0xfa

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 300
    return-void
.end method

.method private static setIntField(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1

    .line 2573
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 2574
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2575
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 2576
    return-void
.end method

.method public static setupAllEpisodesSheet(Ljava/lang/Object;)V
    .locals 28

    .line 951
    move-object/from16 v1, p0

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-static/range {p0 .. p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncAllEpisodesLoading(Ljava/lang/Object;)V

    .line 953
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getView"

    const/4 v6, 0x0

    new-array v3, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 954
    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 955
    instance-of v2, v0, Landroid/view/View;

    if-nez v2, :cond_1

    return-void

    .line 956
    :cond_1
    check-cast v0, Landroid/view/View;

    .line 958
    const-string v2, "tv_title"

    invoke-static {v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 959
    if-eqz v2, :cond_2

    .line 960
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 962
    :cond_2
    const-string v2, "tv_all_episodes"

    invoke-static {v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 963
    if-eqz v2, :cond_3

    .line 964
    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    .line 967
    :cond_3
    const-string v2, "jio_all_episodes_tabs_scroll"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 968
    instance-of v3, v2, Landroid/widget/HorizontalScrollView;

    if-nez v3, :cond_4

    return-void

    .line 969
    :cond_4
    move-object v7, v2

    check-cast v7, Landroid/widget/HorizontalScrollView;

    .line 970
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 972
    nop

    .line 974
    const/4 v9, 0x1

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "c"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 975
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 976
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 977
    goto :goto_0

    :catchall_0
    move-exception v0

    move v0, v9

    .line 978
    :goto_0
    if-gtz v0, :cond_5

    move v2, v9

    goto :goto_1

    :cond_5
    move v2, v0

    .line 980
    :goto_1
    nop

    .line 981
    nop

    .line 983
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "b"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 984
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 985
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 986
    if-eqz v3, :cond_8

    .line 988
    :try_start_3
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "getSubjectType"

    new-array v5, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 989
    instance-of v4, v0, Ljava/lang/Number;

    if-eqz v4, :cond_6

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v4, 0x6

    if-ne v0, v4, :cond_6

    .line 990
    move v0, v9

    goto :goto_2

    .line 992
    :cond_6
    move v0, v6

    :goto_2
    move v4, v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move v4, v6

    .line 994
    :goto_3
    :try_start_4
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v5, "getSeNum"

    new-array v10, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v5, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 995
    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_7

    .line 996
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    .line 995
    :cond_7
    move v0, v6

    .line 998
    :goto_4
    goto :goto_5

    :catchall_2
    move-exception v0

    move v0, v6

    goto :goto_5

    .line 986
    :cond_8
    move v0, v6

    move v4, v0

    .line 1000
    :goto_5
    move v3, v0

    goto :goto_6

    :catchall_3
    move-exception v0

    move v3, v6

    move v4, v3

    .line 1002
    :goto_6
    :try_start_5
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 1004
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v5, "d"

    invoke-virtual {v0, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1005
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1006
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1007
    if-eqz v0, :cond_b

    .line 1008
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v11, "getSeasons"

    new-array v12, v6, [Ljava/lang/Class;

    invoke-virtual {v5, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v11, v6, [Ljava/lang/Object;

    invoke-virtual {v5, v0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1009
    instance-of v5, v0, Ljava/util/List;

    if-eqz v5, :cond_b

    .line 1010
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 1011
    if-nez v0, :cond_9

    goto :goto_7

    .line 1013
    :cond_9
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    const-string v12, "getSeason"

    new-array v13, v6, [Ljava/lang/Class;

    invoke-virtual {v11, v12, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    new-array v12, v6, [Ljava/lang/Object;

    invoke-virtual {v11, v0, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1014
    instance-of v11, v0, Ljava/lang/Number;

    if-eqz v11, :cond_a

    .line 1015
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 1016
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_8

    .line 1018
    :catchall_4
    move-exception v0

    :cond_a
    :goto_8
    nop

    .line 1019
    goto :goto_7

    .line 1022
    :catchall_5
    move-exception v0

    :cond_b
    nop

    .line 1024
    :try_start_8
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    if-eqz v0, :cond_10

    .line 1025
    nop

    .line 1026
    if-gtz v3, :cond_d

    .line 1028
    :try_start_9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v5, "i"

    invoke-virtual {v0, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1029
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1030
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1031
    instance-of v5, v0, Ljava/lang/Number;

    if-eqz v5, :cond_c

    .line 1032
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    move v3, v0

    .line 1034
    :cond_c
    :goto_9
    goto :goto_a

    :catchall_6
    move-exception v0

    goto :goto_9

    .line 1036
    :cond_d
    :goto_a
    if-ge v3, v2, :cond_e

    move v3, v2

    .line 1037
    :cond_e
    if-gtz v3, :cond_f

    move v3, v9

    .line 1038
    :cond_f
    move v0, v9

    :goto_b
    if-gt v0, v3, :cond_11

    .line 1039
    :try_start_a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1038
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 1041
    :cond_10
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 1042
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v11, v2

    goto :goto_c

    .line 1041
    :cond_11
    nop

    .line 1045
    move v11, v2

    :goto_c
    invoke-virtual {v7}, Landroid/widget/HorizontalScrollView;->removeAllViews()V

    .line 1046
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1047
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1048
    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 1049
    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v13

    .line 1050
    const/high16 v3, 0x40200000    # 2.5f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v14, 0x2

    invoke-static {v14, v3}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 1051
    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1053
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1054
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1055
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1056
    invoke-virtual {v3, v2, v6, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1057
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v2, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v3, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1060
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    .line 1061
    move/from16 v17, v4

    new-array v4, v2, [Landroid/widget/TextView;

    .line 1062
    new-array v14, v2, [Landroid/view/View;

    .line 1063
    nop

    .line 1064
    if-eqz v17, :cond_12

    const-string v17, "Unit "

    goto :goto_d

    :cond_12
    const-string v17, "Season "

    :goto_d
    move-object/from16 v19, v17

    .line 1066
    const/4 v6, 0x0

    const/16 v20, 0x0

    :goto_e
    if-ge v6, v2, :cond_19

    .line 1067
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Integer;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 1068
    if-ne v5, v11, :cond_13

    move/from16 v21, v9

    goto :goto_f

    :cond_13
    const/16 v21, 0x0

    .line 1070
    :goto_f
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1071
    const/4 v1, 0x1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1072
    const/16 v1, 0x51

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1073
    const/4 v1, 0x1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1074
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1075
    move-object/from16 v25, v3

    move-object/from16 v24, v4

    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v9}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    .line 1078
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1080
    add-int/lit8 v3, v2, -0x1

    if-ge v6, v3, :cond_14

    .line 1081
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1084
    :cond_14
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1085
    const/4 v4, 0x1

    if-ne v2, v4, :cond_15

    const-string v23, "Episodes"

    move/from16 v26, v6

    move-object/from16 v6, v19

    move-object/from16 v4, v23

    goto :goto_10

    :cond_15
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v26, v6

    move-object/from16 v6, v19

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_10
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1086
    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v19, v6

    const/4 v6, 0x2

    invoke-virtual {v3, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1087
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1088
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v12, v4, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1089
    if-eqz v21, :cond_16

    const/4 v4, -0x1

    goto :goto_11

    :cond_16
    const v16, -0x73000001

    move/from16 v4, v16

    :goto_11
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1090
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1093
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1094
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1095
    move-object/from16 v27, v1

    const v1, -0x1af6ec

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1096
    int-to-float v1, v0

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1097
    invoke-virtual {v4, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1098
    if-eqz v21, :cond_17

    const/4 v1, 0x0

    goto :goto_12

    :cond_17
    const/4 v1, 0x4

    :goto_12
    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1099
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v1, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1102
    aput-object v3, v24, v26

    .line 1103
    aput-object v4, v14, v26

    .line 1104
    move v1, v0

    new-instance v0, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;

    move/from16 v18, v1

    move/from16 v17, v2

    move v3, v5

    move/from16 v23, v6

    move-object v5, v14

    move-object/from16 v4, v24

    move-object/from16 v14, v25

    move/from16 v2, v26

    move-object/from16 v6, v27

    const/16 v22, 0x0

    const/16 v24, 0x1

    const/16 v25, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lapp/patches/ui/PlayerV2FixesHelper$SeasonTabClickListener;-><init>(Ljava/lang/Object;II[Landroid/widget/TextView;[Landroid/view/View;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1106
    invoke-virtual {v14, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1107
    if-eqz v21, :cond_18

    move-object/from16 v20, v9

    .line 1066
    :cond_18
    add-int/lit8 v6, v2, 0x1

    move-object/from16 v1, p0

    move-object v3, v14

    move/from16 v2, v17

    move/from16 v0, v18

    move/from16 v9, v24

    move-object v14, v5

    goto/16 :goto_e

    .line 1110
    :cond_19
    move-object/from16 v5, v20

    if-eqz v5, :cond_1a

    .line 1111
    nop

    .line 1112
    new-instance v0, Lapp/patches/ui/PlayerV2FixesHelper$5;

    invoke-direct {v0, v5, v7}, Lapp/patches/ui/PlayerV2FixesHelper$5;-><init>(Landroid/view/View;Landroid/widget/HorizontalScrollView;)V

    invoke-virtual {v7, v0}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    goto :goto_13

    .line 1122
    :catchall_7
    move-exception v0

    :cond_1a
    :goto_13
    nop

    .line 1123
    return-void
.end method

.method public static setupSkeletonLoadingView(Landroid/view/View;)V
    .locals 6

    .line 186
    if-nez p0, :cond_0

    return-void

    .line 187
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->sizeEpisodeSkeletonPills(Landroid/view/View;)V

    const-string v0, "ivBack"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 188
    if-eqz v0, :cond_1

    .line 189
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 191
    :cond_1
    const-string v0, "viewTopBg"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 192
    if-eqz v0, :cond_4

    .line 193
    nop

    .line 195
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 196
    const-string v3, "status_bar_height"

    const-string v4, "dimen"

    const-string v5, "android"

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 197
    if-lez v3, :cond_2

    .line 198
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 200
    :catchall_0
    move-exception v2

    :cond_2
    :goto_0
    nop

    .line 201
    if-gtz v1, :cond_3

    .line 202
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 204
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 205
    instance-of v2, p0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_4

    .line 206
    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 207
    iget v2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v2, v1, :cond_4

    .line 208
    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 209
    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    :cond_4
    return-void
.end method

.method public static shouldBlockShowForLoading(Landroid/view/View;)Z
    .locals 5

    .line 418
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 419
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 420
    const/4 v2, -0x1

    if-eq v1, v2, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 423
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 426
    nop

    .line 427
    const-string v2, "iv_middle_pause"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x4

    if-nez v2, :cond_7

    const-string v2, "vd_pause"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 437
    :cond_2
    const-string v2, "ivCenterPause"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 438
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 439
    :goto_0
    const-string v2, "progressBar"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 440
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_local_block_root

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    :cond_local_block_root
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_5

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    .line 445
    :cond_4
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 446
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 447
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 448
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 449
    return v0

    .line 441
    :cond_5
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 442
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 443
    return v3

    .line 451
    :cond_6
    return v0

    .line 428
    :cond_7
    :goto_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    :cond_8
    move-object v2, v1

    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findPortraitLoadingContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 430
    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_a

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_4

    .line 435
    :cond_9
    return v0

    .line 431
    :cond_a
    :goto_4
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 432
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 433
    return v3

    .line 424
    :catchall_0
    move-exception p0

    .line 425
    return v0

    .line 420
    :cond_b
    :goto_5
    return v0
.end method

.method private static stepLocalEpisode(Ljava/lang/Object;I)V
    .locals 3

    .line 2479
    if-nez p0, :cond_0

    return-void

    .line 2481
    :cond_0
    :try_start_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalEpisodeList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 2482
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalCurrentBean(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2483
    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalEpisodeIndex(Ljava/util/List;Ljava/lang/Object;)I

    move-result v1

    .line 2484
    add-int/2addr v1, p1

    .line 2485
    if-eqz v0, :cond_5

    if-ltz v1, :cond_5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lt v1, p1, :cond_1

    goto :goto_1

    .line 2489
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 2490
    if-nez p1, :cond_2

    return-void

    .line 2492
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "r2"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodByNameAndArity(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2493
    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 2494
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2495
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2498
    :cond_3
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "v1"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 2499
    if-eqz p1, :cond_4

    .line 2500
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2501
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2503
    :catchall_0
    move-exception p1

    :cond_4
    :goto_0
    nop

    .line 2505
    :try_start_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->refreshLocalEpisodeNav(Ljava/lang/Object;)V

    goto :goto_2

    .line 2486
    :cond_5
    :goto_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalEpisodeNav(Ljava/lang/Object;Landroid/view/View;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2487
    return-void

    .line 2506
    :catchall_1
    move-exception p0

    :goto_2
    nop

    .line 2507
    return-void
.end method

.method public static styleDownloadAnalyzingView(Landroid/view/View;)V
    .locals 3

    .line 1162
    if-nez p0, :cond_0

    return-void

    .line 1163
    :cond_0
    const-string v0, "lav_download_analyzing"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1164
    if-nez v0, :cond_1

    return-void

    .line 1165
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1166
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1167
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_2

    return-void

    .line 1168
    :cond_2
    check-cast v0, Landroid/widget/FrameLayout;

    .line 1169
    const-string v1, "jio_crimson_dl_emblem"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_3

    return-void

    .line 1170
    :cond_3
    new-instance v2, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;-><init>(Landroid/content/Context;)V

    .line 1171
    invoke-virtual {v2, v1}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->setTag(Ljava/lang/Object;)V

    .line 1172
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1175
    return-void
.end method

.method public static styleLocalActionExtension(Ljava/lang/Object;)V
    .locals 4

    .line 1428
    if-nez p0, :cond_0

    return-void

    .line 1430
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "e"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1431
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1432
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1433
    const-string v1, "local_video_detail"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1435
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getView"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1436
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1437
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_2

    return-void

    .line 1438
    :cond_2
    check-cast p0, Landroid/view/View;

    .line 1441
    const-string v0, "tv_remind"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    .line 1442
    const-string v0, "tv_download"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1443
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 1444
    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "Downloaded"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1446
    :cond_3
    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    .line 1447
    const-string v0, "tv_share"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    .line 1448
    const-string v0, "tv_download_page"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V

    .line 1450
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalHeaderAllButton(Landroid/view/View;)V

    .line 1451
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->neutralizeLocalHeaderDescription(Landroid/view/View;)V

    .line 1452
    new-instance v0, Lapp/patches/ui/PlayerV2FixesHelper$6;

    invoke-direct {v0, p0}, Lapp/patches/ui/PlayerV2FixesHelper$6;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1464
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1465
    return-void
.end method

.method public static syncDimOverlay(Landroid/view/View;ZZ)V
    .locals 4

    .line 2026
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findPlayerOverlayContainerForDim(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 2027
    if-nez p0, :cond_0

    return-void

    .line 2028
    :cond_0
    const v0, 0x7f0a9843

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    .line 2029
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_3

    if-eqz p1, :cond_1

    .line 2030
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v3, 0x3f666666    # 0.9f

    cmpl-float v1, v1, v3

    if-gtz v1, :cond_2

    :cond_1
    if-nez p1, :cond_3

    .line 2031
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-ne v1, v2, :cond_3

    .line 2032
    :cond_2
    return-void

    .line 2034
    :cond_3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2035
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2036
    const/4 v0, 0x0

    if-eqz p1, :cond_7

    .line 2037
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_0

    :cond_4
    move p1, v1

    .line 2038
    :goto_0
    if-eqz p1, :cond_5

    .line 2039
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2040
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2042
    :cond_5
    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_6

    .line 2043
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0xc8

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 2045
    :cond_6
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 2047
    :goto_1
    goto :goto_2

    .line 2048
    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-ne p1, v2, :cond_8

    return-void

    .line 2049
    :cond_8
    if-eqz p2, :cond_9

    .line 2050
    nop

    .line 2051
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lapp/patches/ui/PlayerV2FixesHelper$12;

    invoke-direct {p2, p0}, Lapp/patches/ui/PlayerV2FixesHelper$12;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 2058
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2059
    goto :goto_2

    .line 2060
    :cond_9
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2061
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2064
    :goto_2
    return-void
.end method

.method public static syncDimOverlayOnControl(Landroid/view/View;Z)V
    .locals 3

    .line 2004
    if-nez p0, :cond_0

    return-void

    .line 2006
    :cond_0
    if-nez p1, :cond_1

    :try_start_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f0a9832

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2007
    return-void

    .line 2009
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    .line 2010
    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    return-void

    .line 2011
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    .line 2012
    const-string v1, "layout_top_tool_bar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_4

    const-string v1, "cl_bottom_control"

    .line 2013
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "ll_middle_bottom_controller"

    .line 2014
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "middle_gradient_top"

    .line 2015
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "land_gradient_top"

    .line 2016
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "land_view1"

    .line 2017
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "vd_land_bottom_controller"

    .line 2018
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    move v0, v2

    .line 2019
    :goto_1
    if-eqz v0, :cond_5

    .line 2020
    invoke-static {p0, p1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlay(Landroid/view/View;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 2022
    :catchall_0
    move-exception p0

    :cond_5
    :goto_2
    nop

    .line 2023
    return-void
.end method

.method public static syncDimOverlayOnControlHide(Landroid/view/View;)V
    .locals 1

    .line 1952
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlayOnControl(Landroid/view/View;Z)V

    .line 1953
    return-void
.end method

.method public static syncDimOverlayOnControlShow(Landroid/view/View;)V
    .locals 1

    .line 1948
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlayOnControl(Landroid/view/View;Z)V

    .line 1949
    return-void
.end method

.method public static syncFragmentBack(Landroid/view/View;Z)V
    .locals 0

    .line 147
    if-nez p0, :cond_0

    return-void

    .line 149
    :cond_0
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 150
    return-void
.end method

.method public static syncFragmentBackForRoot(Landroid/view/View;)V
    .locals 4

    .line 153
    if-nez p0, :cond_0

    return-void

    .line 154
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 155
    if-nez v0, :cond_1

    move-object v0, p0

    .line 156
    :cond_1
    const-string v1, "ivBack"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 157
    const/16 v2, 0x8

    if-eqz v1, :cond_2

    .line 158
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 160
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 161
    if-nez v1, :cond_3

    .line 162
    goto :goto_0

    .line 161
    :cond_3
    move-object p0, v1

    .line 165
    :goto_0
    const-string v1, "layout_top_tool_bar"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 166
    if-nez v3, :cond_4

    if-eq v0, p0, :cond_4

    .line 167
    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 169
    :cond_4
    const-string v0, "iv_back"

    if-eqz v3, :cond_5

    .line 170
    invoke-static {v3, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 171
    if-eqz v1, :cond_5

    .line 172
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 176
    :cond_5
    const-string v1, "layout_middle"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 177
    if-eqz p0, :cond_6

    .line 178
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 179
    if-eqz p0, :cond_6

    .line 180
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 183
    :cond_6
    return-void
.end method

.method public static syncLandscapeControlsOnShow(Landroid/view/View;)V
    .locals 5

    .line 694
    if-nez p0, :cond_0

    return-void

    .line 695
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot(Landroid/view/View;)V

    .line 697
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.JioPlayerSettingsHelper"

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 698
    const-string v2, "attachControls"

    const-class v3, Landroid/view/View;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 699
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 700
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 701
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncPlayPauseState(Landroid/view/View;)V

    .line 704
    const-string v1, "tvPlayNext"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->enforceDisabledEpAlpha(Landroid/view/View;)V

    .line 705
    const-string v1, "btn_prev_episode"

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->enforceDisabledEpAlpha(Landroid/view/View;)V

    .line 707
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 708
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v1

    .line 709
    const-string v2, "ivCenterPause"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 710
    if-eqz v2, :cond_2

    .line 711
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 712
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 713
    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleX(F)V

    .line 714
    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleY(F)V

    .line 715
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 716
    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 718
    :cond_2
    const-string v1, "iv_play_scale"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 719
    instance-of v1, p0, Landroid/widget/ImageView;

    if-eqz v1, :cond_5

    .line 720
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 721
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 722
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 723
    if-eqz v3, :cond_4

    iget v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v4, v2, :cond_3

    iget v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v2, :cond_4

    .line 724
    :cond_3
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 725
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 726
    invoke-virtual {p0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 728
    :cond_4
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 729
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "drawable"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ic_player_fit_v2"

    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 730
    if-eqz v0, :cond_5

    .line 731
    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 735
    :cond_5
    return-void
.end method

.method public static syncLocalControlVisibility(Landroid/view/View;ZZ)V
    .locals 25

    .line 2103
    move-object/from16 v1, p0

    if-nez v1, :cond_0

    return-void

    .line 2104
    :cond_0
    nop

    .line 2105
    const-string v2, "local_btn_rewind"

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 2106
    const-string v3, "local_btn_forward"

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    .line 2107
    const-string v5, "ivBackward"

    invoke-static {v1, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 2108
    const-string v7, "ivForward"

    invoke-static {v1, v7}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    filled-new-array {v0, v4, v6, v8}, [Landroid/view/View;

    move-result-object v0

    .line 2110
    const/4 v4, 0x0

    const-string v6, "ivCenterPause"

    const-string v8, "vd_pause"

    const/4 v9, 0x0

    if-eqz p1, :cond_5

    .line 2111
    move v10, v9

    :goto_0
    const/4 v11, 0x4

    if-ge v10, v11, :cond_2

    aget-object v11, v0, v10

    .line 2112
    if-eqz v11, :cond_1

    const v12, 0x7f0a9832

    invoke-virtual {v11, v12, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2111
    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 2114
    :cond_2
    invoke-static {v1, v6}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2115
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eqz v10, :cond_3

    .line 2116
    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 2118
    :cond_3
    invoke-static {v1, v8}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2119
    const-string v10, "centerControlLayout"

    if-eqz v0, :cond_4

    invoke-static {v1, v10}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    if-nez v11, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v11

    if-eqz v11, :cond_4

    .line 2120
    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 2122
    :cond_4
    invoke-static {v1, v10}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2123
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eqz v10, :cond_5

    .line 2124
    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 2125
    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v0, v10}, Landroid/view/View;->setAlpha(F)V

    .line 2129
    :cond_5
    invoke-static/range {p0 .. p2}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlay(Landroid/view/View;ZZ)V

    .line 2131
    const-string v0, "vd_land_toolbar"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    .line 2132
    if-eqz v10, :cond_6

    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_6

    .line 2134
    :try_start_0
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v11, "setReferencedIds"

    const-class v12, [I

    filled-new-array {v12}, [Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v11, v9, [I

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v0, v10, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 2135
    :catchall_0
    move-exception v0

    :goto_1
    nop

    .line 2136
    invoke-virtual {v10, v9}, Landroid/view/View;->setVisibility(I)V

    .line 2139
    :cond_6
    nop

    .line 2140
    const-string v0, "land_view1"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    .line 2141
    const-string v0, "land_view2"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    .line 2142
    const-string v0, "vd_land_iv_back"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    .line 2143
    const-string v0, "vd_title"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v13

    .line 2144
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v14

    .line 2145
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    .line 2146
    const-string v0, "local_btn_settings"

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v16

    .line 2147
    invoke-static {v1, v8}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v17

    .line 2148
    invoke-static {v1, v6}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v18

    .line 2149
    const-string v0, "vd_screen_change"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v19

    .line 2150
    const-string v0, "tvSubtitleSetting"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v20

    .line 2151
    const-string v0, "tvRotate"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v21

    .line 2152
    const-string v0, "iv_lock"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v22

    .line 2153
    invoke-static {v1, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v23

    .line 2154
    invoke-static {v1, v7}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v24

    filled-new-array/range {v10 .. v24}, [Landroid/view/View;

    move-result-object v2

    .line 2156
    move v3, v9

    :goto_2
    const/16 v0, 0xf

    if-ge v3, v0, :cond_e

    aget-object v5, v2, v3

    .line 2157
    if-nez v5, :cond_7

    goto :goto_5

    .line 2158
    :cond_7
    const/16 v6, 0x8

    if-eqz p2, :cond_b

    .line 2160
    :try_start_1
    const-string v0, "app.patches.ui.JioPlayerUiV2Helper"

    .line 2161
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    .line 2160
    invoke-static {v0, v9, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2162
    if-eqz p1, :cond_8

    const-string v7, "animateControlShow"

    goto :goto_3

    :cond_8
    const-string v7, "animateControlHide"

    :goto_3
    const-class v8, Landroid/view/View;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2163
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    .line 2164
    :catchall_1
    move-exception v0

    .line 2165
    if-eqz p1, :cond_9

    move v6, v9

    :cond_9
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 2166
    if-eqz p1, :cond_a

    invoke-static {v5}, Lapp/patches/ui/PlayerV2FixesHelper;->resolveControlShowAlpha(Landroid/view/View;)F

    move-result v0

    invoke-virtual {v5, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2167
    :cond_a
    :goto_4
    goto :goto_5

    .line 2169
    :cond_b
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2170
    const/4 v0, 0x0

    invoke-virtual {v5, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 2171
    if-eqz p1, :cond_c

    move v6, v9

    :cond_c
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 2172
    if-eqz p1, :cond_d

    invoke-static {v5}, Lapp/patches/ui/PlayerV2FixesHelper;->resolveControlShowAlpha(Landroid/view/View;)F

    move-result v0

    invoke-virtual {v5, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2156
    :cond_d
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 2176
    :cond_e
    if-eqz p1, :cond_10

    .line 2177
    const-string v0, "tv_language"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2178
    if-eqz v0, :cond_f

    .line 2179
    const v2, 0x7f0a9842

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2180
    const v2, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 2181
    invoke-virtual {v0, v9}, Landroid/view/View;->setEnabled(Z)V

    .line 2182
    invoke-virtual {v0, v9}, Landroid/view/View;->setClickable(Z)V

    .line 2184
    :cond_f
    const-string v0, "tvPlayNext"

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->enforceDisabledEpAlpha(Landroid/view/View;)V

    .line 2185
    const-string v0, "btn_prev_episode"

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->enforceDisabledEpAlpha(Landroid/view/View;)V

    .line 2187
    :cond_10
    return-void
.end method

.method public static syncLocalControlsAnimated(Landroid/view/View;Z)V
    .locals 1

    .line 2097
    if-nez p0, :cond_0

    return-void

    .line 2098
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 2099
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalControlVisibility(Landroid/view/View;ZZ)V

    .line 2100
    return-void
.end method

.method public static syncLocalEpisodeNav(Ljava/lang/Object;Landroid/view/View;)V
    .locals 9

    .line 1610
    if-nez p0, :cond_0

    return-void

    .line 1611
    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 1612
    :goto_0
    if-nez p1, :cond_2

    return-void

    .line 1613
    :cond_2
    const-string v0, "btn_prev_episode"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 1614
    const-string v1, "tvPlayNext"

    invoke-static {p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 1615
    if-nez v0, :cond_3

    if-nez p1, :cond_3

    return-void

    .line 1617
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalEpisodeList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1618
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalCurrentBean(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1619
    const/4 v3, 0x0

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    goto :goto_1

    :cond_4
    move v4, v3

    .line 1620
    :goto_1
    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalEpisodeIndex(Ljava/util/List;Ljava/lang/Object;)I

    move-result v1

    .line 1622
    nop

    .line 1623
    nop

    .line 1624
    const/4 v2, 0x1

    if-le v4, v2, :cond_7

    if-ltz v1, :cond_7

    .line 1625
    if-lez v1, :cond_5

    move v5, v2

    goto :goto_2

    :cond_5
    move v5, v3

    .line 1626
    :goto_2
    sub-int/2addr v4, v2

    if-ge v1, v4, :cond_6

    move v1, v2

    goto :goto_3

    :cond_6
    move v1, v3

    goto :goto_3

    .line 1629
    :cond_7
    move v1, v3

    move v5, v1

    :goto_3
    const/high16 v4, 0x3f800000    # 1.0f

    const v6, 0x3ec28f5c    # 0.38f

    const v7, 0x7f0a9842

    const/4 v8, 0x0

    if-eqz v0, :cond_9

    .line 1630
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1631
    if-eqz v5, :cond_8

    .line 1632
    invoke-virtual {v0, v7, v8}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1633
    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 1634
    invoke-virtual {v0, v2}, Landroid/view/View;->setClickable(Z)V

    .line 1635
    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 1636
    filled-new-array {v0}, [Landroid/view/View;

    move-result-object v5

    invoke-static {v5}, Lapp/patches/ui/PlayerV2FixesHelper;->applyPressFeedbackCompat([Landroid/view/View;)V

    .line 1637
    new-instance v5, Lapp/patches/ui/PlayerV2FixesHelper$9;

    invoke-direct {v5, p0}, Lapp/patches/ui/PlayerV2FixesHelper$9;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 1644
    :cond_8
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v7, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1645
    invoke-virtual {v0, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1646
    invoke-virtual {v0, v8}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1647
    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 1648
    invoke-virtual {v0, v3}, Landroid/view/View;->setClickable(Z)V

    .line 1649
    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 1650
    invoke-virtual {v0, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1654
    :cond_9
    :goto_4
    if-eqz p1, :cond_c

    .line 1655
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_a

    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1656
    const-string v5, "Next Ep"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1658
    :cond_a
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1659
    if-eqz v1, :cond_b

    .line 1660
    invoke-virtual {p1, v7, v8}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1661
    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 1662
    invoke-virtual {p1, v2}, Landroid/view/View;->setClickable(Z)V

    .line 1663
    invoke-virtual {p1, v4}, Landroid/view/View;->setAlpha(F)V

    .line 1664
    filled-new-array {p1}, [Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyPressFeedbackCompat([Landroid/view/View;)V

    .line 1665
    new-instance v0, Lapp/patches/ui/PlayerV2FixesHelper$10;

    invoke-direct {v0, p0}, Lapp/patches/ui/PlayerV2FixesHelper$10;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_5

    .line 1672
    :cond_b
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v7, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1673
    invoke-virtual {p1, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1674
    invoke-virtual {p1, v8}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1675
    invoke-virtual {p1, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 1676
    invoke-virtual {p1, v3}, Landroid/view/View;->setClickable(Z)V

    .line 1677
    invoke-virtual {p1, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 1678
    invoke-virtual {p1, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1681
    :cond_c
    :goto_5
    return-void
.end method

.method public static syncLocalHeaderAllButton(Landroid/view/View;)V
    .locals 1

    .line 1468
    if-nez p0, :cond_0

    return-void

    .line 1470
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 1471
    if-nez p0, :cond_1

    return-void

    .line 1472
    :cond_1
    const-string v0, "resourceHeaderView"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 1474
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->neutralizeLocalHeaderDescription(Landroid/view/View;)V

    .line 1476
    const-string v0, "tv_share"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 1477
    if-eqz p0, :cond_3

    .line 1478
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->grayOutButton(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1480
    :catchall_0
    move-exception p0

    :cond_3
    :goto_0
    nop

    .line 1481
    return-void
.end method

.method public static syncLocalProgressAfterSeek(Ljava/lang/Object;JJ)V
    .locals 11

    .line 1879
    if-nez p0, :cond_0

    return-void

    .line 1880
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 1881
    if-nez v0, :cond_1

    return-void

    .line 1883
    :cond_1
    :try_start_0
    const-string v1, "vd_seekbar"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1884
    nop

    .line 1885
    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 1887
    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x2710

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v7, "getMax"

    new-array v8, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1888
    instance-of v7, v0, Ljava/lang/Number;

    if-eqz v7, :cond_2

    move-object v7, v0

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    cmp-long v7, v7, v3

    if-lez v7, :cond_2

    .line 1889
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1891
    :catchall_0
    move-exception v0

    :cond_2
    :goto_0
    nop

    .line 1892
    cmp-long v0, p3, v3

    if-lez v0, :cond_3

    .line 1893
    long-to-double v7, p1

    long-to-double v9, p3

    div-double/2addr v7, v9

    long-to-double v9, v5

    mul-double/2addr v7, v9

    :try_start_2
    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    goto :goto_1

    .line 1894
    :cond_3
    nop

    .line 1895
    :goto_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v5, "setProgress"

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1896
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 1898
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "E"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1899
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v1, v5, :cond_4

    .line 1900
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1901
    invoke-virtual {v0, p0, v3, v4}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    .line 1903
    :catchall_1
    move-exception v0

    :cond_4
    :goto_2
    nop

    .line 1905
    :cond_5
    nop

    .line 1906
    nop

    .line 1908
    const/4 v1, 0x0

    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "h3"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1909
    instance-of v3, v0, Landroid/widget/TextView;

    if-eqz v3, :cond_6

    check-cast v0, Landroid/widget/TextView;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :cond_6
    move-object v0, v1

    .line 1910
    :goto_3
    move-object v3, v0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v3, v1

    .line 1912
    :goto_4
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "k3"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1913
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_7

    check-cast p0, Landroid/widget/TextView;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move-object v1, p0

    goto :goto_5

    .line 1914
    :catchall_3
    move-exception v0

    :cond_7
    :goto_5
    move-object v4, v1

    .line 1915
    move-wide v5, p1

    move-wide v7, p3

    :try_start_6
    invoke-static/range {v3 .. v8}, Lapp/patches/ui/PlayerV2FixesHelper;->formatLocalRemainingTime(Landroid/widget/TextView;Landroid/widget/TextView;JJ)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_6

    .line 1916
    :catchall_4
    move-exception v0

    :goto_6
    nop

    .line 1917
    return-void
.end method

.method public static syncOnlineNextEpisodeState(Landroid/view/View;Z)V
    .locals 5

    .line 1974
    if-nez p0, :cond_0

    return-void

    .line 1976
    :cond_0
    :try_start_0
    const-string v0, "tvPlayNext"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1977
    const v1, 0x3ec28f5c    # 0.38f

    const v2, 0x7f0a9842

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 1978
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1979
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1980
    if-eqz p1, :cond_1

    .line 1981
    const/4 p1, 0x0

    invoke-virtual {v0, v2, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1982
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 1983
    invoke-virtual {v0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 1984
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 1986
    :cond_1
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1987
    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 1988
    invoke-virtual {v0, v3}, Landroid/view/View;->setClickable(Z)V

    .line 1989
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1992
    :cond_2
    :goto_0
    const-string p1, "btn_prev_episode"

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 1993
    if-eqz p0, :cond_3

    .line 1994
    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1995
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_3

    .line 1996
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v2, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1997
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 2000
    :catchall_0
    move-exception p0

    :cond_3
    :goto_1
    nop

    .line 2001
    return-void
.end method

.method public static syncPlayPauseState(Landroid/view/View;)V
    .locals 2

    .line 303
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 304
    if-nez p0, :cond_0

    return-void

    .line 305
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isPlayerActuallyPlaying(Landroid/view/View;)Z

    move-result v0

    .line 306
    const-string v1, "iv_middle_pause"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncSinglePauseView(Landroid/view/View;Z)V

    .line 307
    const-string v1, "ivCenterPause"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncSinglePauseView(Landroid/view/View;Z)V

    .line 308
    return-void
.end method

.method private static syncSinglePauseView(Landroid/view/View;Z)V
    .locals 5

    .line 311
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 312
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->shouldBlockShowForLoading(Landroid/view/View;)Z

    check-cast p0, Landroid/widget/ImageView;

    .line 313
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 314
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PlayPauseMorphDrawable"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 316
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isPlaying"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 317
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 318
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_1

    .line 319
    return-void

    .line 321
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 323
    :cond_2
    invoke-static {p0, p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 324
    return-void
.end method

.method private static triggerLocalSkipVisual(Ljava/lang/Object;Landroid/view/View;ZIZ)V
    .locals 7

    .line 2190
    if-eqz p1, :cond_0

    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalRootFromAnchor(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->getLocalRootView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 2191
    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 2193
    :cond_1
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->HIDE_LOCAL_SKIP_RUNNABLE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2194
    sget v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    const/4 v1, 0x0

    if-lez v0, :cond_2

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipForward:Z

    if-eq v0, p2, :cond_2

    .line 2195
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipForward:Z

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->hideLocalSkipVisuals(Landroid/view/View;Z)V

    .line 2196
    sput v1, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    .line 2198
    :cond_2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipRootRef:Ljava/lang/ref/WeakReference;

    .line 2199
    sput-boolean p2, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipForward:Z

    .line 2200
    if-eqz p4, :cond_3

    if-lez p3, :cond_3

    .line 2201
    sput p3, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    goto :goto_2

    .line 2203
    :cond_3
    sget p3, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    const/16 p4, 0xa

    if-gtz p3, :cond_4

    goto :goto_1

    :cond_4
    sget p3, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    add-int/2addr p3, p4

    const/16 p4, 0x12c

    invoke-static {p4, p3}, Ljava/lang/Math;->min(II)I

    move-result p4

    :goto_1
    sput p4, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    .line 2206
    :goto_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalLandRoot(Landroid/view/View;)Z

    move-result p3

    .line 2207
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->areLocalControlsVisible(Landroid/view/View;)Z

    move-result p4

    .line 2209
    if-eqz p1, :cond_5

    goto :goto_3

    :cond_5
    invoke-static {p0, p2, p3}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalSkipArrow(Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object p1

    .line 2210
    :goto_3
    const v0, 0x7f0a9834

    const v2, 0x7f0a9832

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    if-nez p4, :cond_9

    .line 2211
    if-eqz p3, :cond_8

    .line 2212
    const-string p3, "centerControlLayout"

    invoke-static {p0, p3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 2213
    if-eqz p3, :cond_6

    .line 2214
    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p4

    invoke-virtual {p4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2215
    invoke-virtual {p3, v0, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2216
    invoke-virtual {p3, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 2217
    invoke-virtual {p3, v4}, Landroid/view/View;->setAlpha(F)V

    .line 2218
    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2220
    :cond_6
    const-string p3, "ivCenterPause"

    invoke-static {p0, p3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 2221
    const/4 p4, 0x4

    if-eqz p3, :cond_7

    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_7

    .line 2222
    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2223
    invoke-virtual {p3, p4}, Landroid/view/View;->setVisibility(I)V

    .line 2225
    :cond_7
    xor-int/lit8 p3, p2, 0x1

    const/4 v6, 0x1

    invoke-static {p0, p3, v6}, Lapp/patches/ui/PlayerV2FixesHelper;->findLocalSkipArrow(Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object p3

    .line 2226
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_8

    .line 2227
    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2228
    invoke-virtual {p3, p4}, Landroid/view/View;->setVisibility(I)V

    .line 2231
    :cond_8
    if-eqz p1, :cond_a

    .line 2232
    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v2, p3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_4

    .line 2234
    :cond_9
    if-eqz p1, :cond_a

    .line 2235
    invoke-virtual {p1, v2, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2238
    :cond_a
    :goto_4
    if-eqz p1, :cond_b

    .line 2239
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2240
    invoke-virtual {p1, v0, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2241
    invoke-virtual {p1, v4}, Landroid/view/View;->setAlpha(F)V

    .line 2242
    invoke-virtual {p1, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 2243
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2244
    invoke-static {p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->pulseSkipDrawableV2(Landroid/view/View;Z)V

    .line 2247
    :cond_b
    if-eqz p2, :cond_c

    const-string p1, "tv_skip_forward_badge"

    goto :goto_5

    :cond_c
    const-string p1, "tv_skip_backward_badge"

    :goto_5
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 2248
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_e

    .line 2249
    check-cast p0, Landroid/widget/TextView;

    .line 2250
    invoke-virtual {p0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2251
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_d

    const-string p2, "+"

    goto :goto_6

    :cond_d
    const-string p2, "-"

    :goto_6
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget p2, Lapp/patches/ui/PlayerV2FixesHelper;->sLocalSkipAccum:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2252
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2253
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2254
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 2255
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2258
    :cond_e
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object p1, Lapp/patches/ui/PlayerV2FixesHelper;->HIDE_LOCAL_SKIP_RUNNABLE:Ljava/lang/Runnable;

    const-wide/16 p2, 0x352

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2259
    return-void
.end method

.method public static updateLocalPlayPauseMorph(Landroid/view/View;Z)V
    .locals 1

    .line 1920
    if-nez p0, :cond_0

    return-void

    .line 1921
    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 1922
    return-void
.end method

.method public static updatePlayPauseIcon(Landroid/view/View;ZZ)V
    .locals 8

    .line 237
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 238
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->shouldBlockShowForLoading(Landroid/view/View;)Z

    check-cast p0, Landroid/widget/ImageView;

    .line 239
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 240
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 241
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 243
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result p2

    if-lez p2, :cond_1

    move p2, v0

    goto :goto_0

    :cond_1
    move p2, v1

    .line 244
    :goto_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 245
    const v3, 0x7f0a9824

    const-string v4, "setPlaying"

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PlayPauseMorphDrawable"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 247
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 248
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v3, v5}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 250
    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 251
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    .line 252
    if-eqz p2, :cond_2

    .line 253
    invoke-static {p0, v2, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->scheduleMorphSettleCheck(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    :cond_2
    return-void

    .line 256
    :catchall_0
    move-exception v2

    .line 260
    :cond_3
    :try_start_1
    const-string v2, "com.transsion.player.longvideo.ui.PlayPauseMorphDrawable"

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-static {v2, v1, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 261
    const-class v5, Landroid/content/Context;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    .line 262
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    .line 263
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 264
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    invoke-virtual {p0, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 266
    if-eqz p2, :cond_4

    .line 267
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {p2, v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v2, v5, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    invoke-static {p0, v5, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->scheduleMorphSettleCheck(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V

    .line 270
    :cond_4
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v3, p2}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 271
    invoke-virtual {p0, v5}, Landroid/widget/ImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 272
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 273
    return-void

    .line 274
    :catchall_1
    move-exception p2

    .line 276
    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 277
    if-eqz p1, :cond_5

    const-string p1, "ic_player_pause"

    goto :goto_1

    :cond_5
    const-string p1, "ic_player_play"

    :goto_1
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p2, p1, v1, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 278
    if-eqz p1, :cond_6

    .line 279
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 280
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    .line 282
    :cond_6
    return-void
.end method

.method private static createMediaSource(Ljava/lang/String;IILcom/transsion/baselib/db/download/VipInfo;Ljava/util/Map;)Lcom/transsion/videodetail/bean/VideoDetailMediaSource;
    .locals 7

    new-instance v0, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;

    move-object v1, p0

    move v2, p1

    move v3, p2

    const/4 v4, 0x0

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;-><init>(Ljava/lang/String;IILjava/util/List;Lcom/transsion/baselib/db/download/VipInfo;)V

    const/4 v1, 0x1

    if-lt p2, v1, :cond_0

    const/16 v1, 0xa

    if-ge p2, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;->setName(Ljava/lang/String;)V

    if-eqz p4, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;->setDownloadBean(Lcom/transsion/baselib/db/download/DownloadBean;)V

    :cond_1
    return-object v0
.end method

.method public static buildEpisodeMediaList(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_d

    if-eqz p1, :cond_d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    if-eqz p2, :cond_3

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->isCompleted()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->getPath()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->getSe()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v4

    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v5

    if-ge v4, v5, :cond_1

    :cond_2
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p2, v3, :cond_4

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getSe()I

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getMaxEp()I

    move-result v4

    if-nez v4, :cond_4

    new-instance p1, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getVipInfo()Lcom/transsion/baselib/db/download/VipInfo;

    move-result-object v8

    move-object v3, p1

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;-><init>(Ljava/lang/String;IILjava/util/List;Lcom/transsion/baselib/db/download/VipInfo;)V

    const-string p0, "0:0"

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-virtual {p1, p0}, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;->setDownloadBean(Lcom/transsion/baselib/db/download/DownloadBean;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    if-nez p2, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getSe()I

    move-result v4

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getVipInfo()Lcom/transsion/baselib/db/download/VipInfo;

    move-result-object v5

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getAllEp()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_b

    const-string p2, ","

    invoke-virtual {v6, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v6, p2

    move v7, v2

    :goto_2
    if-ge v7, v6, :cond_5

    aget-object v8, p2, v7

    if-eqz v8, :cond_a

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_a

    :try_start_0
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v8

    const/4 v8, -0x1

    :goto_3
    if-ltz v8, :cond_a

    invoke-static {p0, v4, v8, v5, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->createMediaSource(Ljava/lang/String;IILcom/transsion/baselib/db/download/VipInfo;Ljava/util/Map;)Lcom/transsion/videodetail/bean/VideoDetailMediaSource;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_b
    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getMaxEp()I

    move-result p2

    move v6, v3

    :goto_4
    if-gt v6, p2, :cond_5

    invoke-static {p0, v4, v6, v5, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->createMediaSource(Ljava/lang/String;IILcom/transsion/baselib/db/download/VipInfo;Ljava/util/Map;)Lcom/transsion/videodetail/bean/VideoDetailMediaSource;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_d
    :goto_6
    return-object v0
.end method

.method public static buildEpisodeTabMap(Ljava/util/List;Ljava/util/List;)Ljava/util/Map;
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    return-object v0

    :cond_1
    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getMaxEp()I

    move-result p0

    const/16 v2, 0x32

    if-gt p0, v2, :cond_3

    return-object v0

    :cond_3
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    add-int/lit8 v3, p0, 0x31

    div-int/2addr v3, v2

    :goto_0
    if-ge v1, v3, :cond_5

    mul-int/lit8 v4, v1, 0x32

    add-int/lit8 v5, v4, 0x1

    add-int/lit8 v4, v4, 0x32

    invoke-static {v4, p0}, Ljava/lang/Math;->min(II)I

    move-result v4

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4_put

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lcom/transsion/videodetail/bean/VideoDetailMediaSource;->getEp()I

    move-result v9

    if-lt v9, v5, :cond_4

    if-gt v9, v4, :cond_4

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4_put
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-object v0
.end method

.method private static computeEpisodePillWidth(Landroid/content/Context;)I
    .locals 3

    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    if-eqz v1, :cond_0

    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    mul-int/lit8 v2, v0, 0x6

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x6

    sub-int/2addr v1, v0

    if-lez v1, :cond_0

    return v1

    :cond_0
    const/high16 v0, 0x42480000    # 50.0f

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static sizeEpisodeSkeletonPills(Landroid/view/View;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "miku_episode_skeleton"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    :goto_0
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_2

    return-void

    :cond_2
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_3

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_3

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_3

    return-void

    :cond_3
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->computeEpisodePillWidth(Landroid/content/Context;)I

    move-result v2

    const/high16 v3, 0x42300000    # 44.0f

    invoke-static {v1, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v1, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_6

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_5

    iput v2, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v3, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    instance-of v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v7, :cond_4

    move-object v7, v6

    check-cast v7, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v1, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v7, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :cond_4
    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    return-void
.end method

.method public static createEpisodeSkeletonStrip(Landroid/content/Context;)Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-string v1, "miku_episode_skeleton"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    const v1, -0xf4f4f1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    invoke-direct {v1, p0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->setOrientation(I)V

    :try_start_0
    new-instance v4, Lcom/transsion/baseui/widget/shimmer/a$a;

    invoke-direct {v4}, Lcom/transsion/baseui/widget/shimmer/a$a;-><init>()V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/transsion/baseui/widget/shimmer/a$b;->e(Z)Lcom/transsion/baseui/widget/shimmer/a$b;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Lcom/transsion/baseui/widget/shimmer/a$b;->f(F)Lcom/transsion/baseui/widget/shimmer/a$b;

    move-result-object v4

    const v5, 0x3eb33333    # 0.35f

    invoke-virtual {v4, v5}, Lcom/transsion/baseui/widget/shimmer/a$b;->n(F)Lcom/transsion/baseui/widget/shimmer/a$b;

    move-result-object v4

    const-wide/16 v5, 0x2bc

    invoke-virtual {v4, v5, v6}, Lcom/transsion/baseui/widget/shimmer/a$b;->j(J)Lcom/transsion/baseui/widget/shimmer/a$b;

    move-result-object v4

    const-wide/16 v5, 0x1f4

    invoke-virtual {v4, v5, v6}, Lcom/transsion/baseui/widget/shimmer/a$b;->q(J)Lcom/transsion/baseui/widget/shimmer/a$b;

    move-result-object v4

    const v5, 0x3e99999a    # 0.3f

    invoke-virtual {v4, v5}, Lcom/transsion/baseui/widget/shimmer/a$b;->u(F)Lcom/transsion/baseui/widget/shimmer/a$b;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/transsion/baseui/widget/shimmer/a$b;->p(I)Lcom/transsion/baseui/widget/shimmer/a$b;

    move-result-object v4

    invoke-virtual {v4}, Lcom/transsion/baseui/widget/shimmer/a$b;->a()Lcom/transsion/baseui/widget/shimmer/a;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->setShimmer(Lcom/transsion/baseui/widget/shimmer/a;)Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    :goto_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->computeEpisodePillWidth(Landroid/content/Context;)I

    move-result v4

    const/high16 v5, 0x42300000    # 44.0f

    invoke-static {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {p0, v7}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    :goto_1
    const/4 v8, 0x6

    if-ge v2, v8, :cond_0

    new-instance v8, Landroid/view/View;

    invoke-direct {v8, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0xe3e3dc

    invoke-virtual {v9, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v9, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v8, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v3, -0x1

    goto :goto_1

    :cond_0
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static syncPendingEpisodeSkeleton(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    const-string v0, "resourceDetectorGroup"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_2

    return-void

    :cond_2
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->syncEpisodeStripVisibility(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x0

    instance-of v2, p1, Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v2, :cond_4

    check-cast p1, Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->isFamilyModeIntercept()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->isTvType()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->isEduType()Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    if-eqz v1, :cond_6

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    const-string v1, "miku_episode_skeleton"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->createEpisodeSkeletonStrip(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_5
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->sizeEpisodeSkeletonPills(Landroid/view/View;)V

    goto :goto_0

    :cond_6
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->removePendingEpisodeSkeleton(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method public static removePendingEpisodeSkeleton(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "resourceDetectorGroup"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    return-void

    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "miku_episode_skeleton"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static syncEpisodeFragmentSkeleton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "miku_episode_skeleton"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    instance-of v1, p3, Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    move-object v1, p3

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    instance-of v1, p2, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

    if-eqz v1, :cond_4

    move-object v1, p2

    check-cast v1, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

    invoke-virtual {v1}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->isNoSource()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->isSeries()Z

    move-result v1

    if-nez v1, :cond_4

    :cond_3
    const/4 v0, 0x0

    goto :goto_0

    :cond_4
    instance-of v1, p1, Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v1, :cond_5

    check-cast p1, Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->isTvType()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->isEduType()Z

    move-result p1

    if-nez p1, :cond_5

    const/4 v0, 0x0

    goto :goto_0

    :cond_5
    if-eqz p2, :cond_6

    instance-of p1, p3, Ljava/util/List;

    if-eqz p1, :cond_6

    const/4 v0, 0x0

    :cond_6
    :goto_0
    if-eqz v0, :cond_7

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->sizeEpisodeSkeletonPills(Landroid/view/View;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_7
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private static populateAllEpisodesSkeleton(Landroid/view/ViewGroup;)V
    .locals 12

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->computeEpisodePillWidth(Landroid/content/Context;)I

    move-result v1

    const/high16 v2, 0x42300000    # 44.0f

    invoke-static {v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x4

    if-ge v6, v7, :cond_3

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v8, v5

    :goto_1
    const/4 v9, 0x6

    if-ge v8, v9, :cond_2

    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, -0xe3e3dc

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v10, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v11, 0x5

    if-ge v8, v11, :cond_1

    iput v3, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    :cond_1
    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v3, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public static onAllEpisodesLoaded(Ljava/lang/Object;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "c"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    const-string v3, "switchSeasonFromTab"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method public static syncAllEpisodesLoading(Ljava/lang/Object;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getView"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Landroid/view/View;

    if-nez v3, :cond_1

    return-void

    :cond_1
    check-cast v1, Landroid/view/View;

    const-string v3, "miku_all_ep_skeleton"

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    return-void

    :cond_2
    const-string v4, "e"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v2, "getItemCount"

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    invoke-virtual {v5, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_3

    const/16 p0, 0x8

    invoke-virtual {v3, p0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "w0"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v5, "s"

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Landroidx/lifecycle/LiveData;

    if-eqz v2, :cond_6

    check-cast v0, Landroidx/lifecycle/LiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_4

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    const/16 p0, 0x8

    invoke-virtual {v3, p0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4
    const-string v2, "tv_all_episodes"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_5

    instance-of v2, p0, Landroidx/lifecycle/u;

    if-eqz v2, :cond_5

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$AllEpisodesObserver;

    invoke-direct {v1, p0}, Lapp/patches/ui/PlayerV2FixesHelper$AllEpisodesObserver;-><init>(Ljava/lang/Object;)V

    check-cast p0, Landroidx/lifecycle/u;

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->j(Landroidx/lifecycle/u;Landroidx/lifecycle/c0;)V

    :cond_5
    instance-of p0, v3, Landroid/view/ViewGroup;

    if-eqz p0, :cond_6

    move-object p0, v3

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->populateAllEpisodesSkeleton(Landroid/view/ViewGroup;)V

    const/4 p0, 0x0

    invoke-virtual {v3, p0}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_6
    :goto_0
    return-void
.end method
