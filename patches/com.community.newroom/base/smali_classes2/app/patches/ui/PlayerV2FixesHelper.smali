.class public final Lapp/patches/ui/PlayerV2FixesHelper;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;,
        Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final STALL_TIMEOUT_MS:J = 0x514L

.field private static final STALL_WATCHDOG:Ljava/lang/Runnable;

.field private static final TAG_FEED_SCROLL_ATTACHED:I = 0x7f0a9841

.field private static final TAG_MORPH_INIT_KEY:I = 0x7f0a9824

.field private static final TAG_PORTRAIT_BV_WIDGET:Ljava/lang/String; = "jio_bv_portrait_horiz_widget"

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

.field private static sLastPosMs:J

.field private static sUserPaused:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetsActivePlayerRef()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsAutoStallActive()Z
    .locals 1

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsExplicitLoading()Z
    .locals 1

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsUserPaused()Z
    .locals 1

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsAutoStallActive(Z)V
    .locals 0

    sput-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyExtCollapse(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/PlayerV2FixesHelper;->applyExtCollapse(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfindByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smfindDetailRoot(Landroid/view/View;)Landroid/view/View;
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findDetailRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smgetBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    .line 40
    const-wide/16 v0, -0x1

    sput-wide v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLastPosMs:J

    .line 41
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 42
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    .line 43
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 45
    new-instance v0, Lapp/patches/ui/PlayerV2FixesHelper$1;

    invoke-direct {v0}, Lapp/patches/ui/PlayerV2FixesHelper$1;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyExtCollapse(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V
    .locals 6

    .line 712
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_0

    .line 713
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    .line 714
    :cond_0
    const/4 v0, 0x0

    .line 715
    :goto_0
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-gtz p2, :cond_1

    .line 716
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 717
    const/4 p2, -0x2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 718
    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 719
    if-eqz v0, :cond_4

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_2

    .line 721
    :cond_1
    sub-int v4, p3, p2

    .line 722
    const/4 v5, 0x1

    if-gt v4, v5, :cond_2

    .line 724
    const/16 p2, 0x8

    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 725
    iput v5, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 726
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 727
    if-eqz v0, :cond_4

    int-to-float p2, p3

    neg-float p2, p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_2

    .line 729
    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 730
    iput v4, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 731
    if-lez p3, :cond_3

    int-to-float p2, p2

    int-to-float v1, p3

    div-float/2addr p2, v1

    goto :goto_1

    :cond_3
    move p2, v3

    .line 732
    :goto_1
    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr p2, v1

    sub-float/2addr v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    .line 733
    if-eqz v0, :cond_4

    sub-int/2addr p3, v4

    int-to-float p2, p3

    neg-float p2, p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 736
    :cond_4
    :goto_2
    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 737
    return-void
.end method

.method public static applyLoadingUi(Landroid/view/View;Z)V
    .locals 10

    .line 355
    if-nez p0, :cond_0

    return-void

    .line 356
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result v0

    .line 357
    const-string v1, "vd_surface_loading"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 358
    const-string v2, "progressBar"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 359
    const-string v3, "iv_middle_pause"

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 360
    const-string v4, "ivCenterPause"

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 361
    const-string v5, "ll_middle_bottom_controller"

    invoke-static {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 363
    const/4 v6, 0x4

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz p1, :cond_7

    .line 364
    if-eqz v3, :cond_1

    .line 365
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 366
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 368
    :cond_1
    if-eqz v4, :cond_2

    .line 369
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 370
    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    .line 372
    :cond_2
    if-eqz v0, :cond_4

    .line 373
    if-eqz v1, :cond_3

    .line 374
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 375
    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 377
    :cond_3
    if-eqz v2, :cond_6

    .line 378
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 379
    invoke-virtual {v2, v9}, Landroid/view/View;->setAlpha(F)V

    .line 380
    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 383
    :cond_4
    if-eqz v2, :cond_5

    .line 384
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 385
    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    .line 387
    :cond_5
    if-eqz v1, :cond_6

    .line 388
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 389
    invoke-virtual {v1, v9}, Landroid/view/View;->setAlpha(F)V

    .line 390
    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 393
    :cond_6
    :goto_0
    return-void

    .line 396
    :cond_7
    if-eqz v1, :cond_8

    .line 397
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 398
    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 400
    :cond_8
    if-eqz v2, :cond_9

    .line 401
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 402
    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    .line 404
    :cond_9
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncPlayPauseState(Landroid/view/View;)V

    .line 405
    const/4 p0, 0x0

    if-eqz v4, :cond_a

    .line 406
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 407
    invoke-virtual {v4, v9}, Landroid/view/View;->setAlpha(F)V

    .line 408
    invoke-virtual {v4, v9}, Landroid/view/View;->setScaleX(F)V

    .line 409
    invoke-virtual {v4, v9}, Landroid/view/View;->setScaleY(F)V

    .line 410
    invoke-virtual {v4, p0}, Landroid/view/View;->setTranslationY(F)V

    .line 411
    invoke-virtual {v4, v8}, Landroid/view/View;->setVisibility(I)V

    .line 413
    :cond_a
    if-eqz v3, :cond_d

    .line 414
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 415
    invoke-virtual {v3, v9}, Landroid/view/View;->setAlpha(F)V

    .line 416
    invoke-virtual {v3, v9}, Landroid/view/View;->setScaleX(F)V

    .line 417
    invoke-virtual {v3, v9}, Landroid/view/View;->setScaleY(F)V

    .line 418
    invoke-virtual {v3, p0}, Landroid/view/View;->setTranslationY(F)V

    .line 419
    if-eqz v5, :cond_b

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_b

    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result p0

    const p1, 0x3dcccccd    # 0.1f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_b

    const/4 p0, 0x1

    goto :goto_1

    :cond_b
    move p0, v8

    .line 420
    :goto_1
    if-eqz p0, :cond_c

    move v6, v8

    :cond_c
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 422
    :cond_d
    return-void
.end method

.method public static attachFeedScroll(Ljava/lang/Object;)V
    .locals 4

    .line 659
    if-nez p0, :cond_0

    return-void

    .line 661
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getView"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 662
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 663
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_1

    return-void

    .line 664
    :cond_1
    check-cast p0, Landroid/view/View;

    .line 665
    const-string v0, "rv"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 666
    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_2

    .line 667
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findFirstRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    .line 669
    :cond_2
    instance-of p0, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-nez p0, :cond_3

    return-void

    .line 670
    :cond_3
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 671
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f0a9841

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    return-void

    .line 672
    :cond_4
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p0}, Landroidx/recyclerview/widget/RecyclerView;->setTag(ILjava/lang/Object;)V

    .line 673
    new-instance p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;-><init>(Lapp/patches/ui/PlayerV2FixesHelper-IA;)V

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 674
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 675
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 1

    .line 815
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 816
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

    .line 815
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

    .line 469
    if-nez p0, :cond_0

    return-void

    .line 470
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 471
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 472
    const v0, 0x3ec28f5c    # 0.38f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 474
    :cond_1
    return-void
.end method

.method private static findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 792
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 793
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

    .line 794
    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_1
    return-object v0

    .line 792
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static findDetailRoot(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 768
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 769
    :goto_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 770
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    .line 771
    const-string v2, "subjectDetailLayout"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v2, "cdl"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 772
    return-object v1

    .line 774
    :cond_0
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 775
    goto :goto_0

    .line 776
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static findFirstRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 2

    .line 780
    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    return-object p0

    .line 781
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 782
    check-cast p0, Landroid/view/ViewGroup;

    .line 783
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 784
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findFirstRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    .line 785
    if-eqz v1, :cond_1

    return-object v1

    .line 783
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 788
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 740
    move-object v0, p0

    .line 741
    :goto_0
    const/4 v1, 0x0

    const-string v2, "LongVodPlayerView"

    if-eqz v0, :cond_2

    .line 742
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 743
    return-object v0

    .line 745
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 746
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/view/View;

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 747
    :goto_1
    goto :goto_0

    .line 748
    :cond_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 749
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findViewByClassSuffix(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 751
    :cond_3
    return-object v1
.end method

.method private static findViewByClassSuffix(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 755
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 756
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 757
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 758
    check-cast p0, Landroid/view/ViewGroup;

    .line 759
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 760
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findViewByClassSuffix(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 761
    if-eqz v2, :cond_2

    return-object v2

    .line 759
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 764
    :cond_3
    return-object v0
.end method

.method private static getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 1

    .line 806
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 807
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 808
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 809
    :catchall_0
    move-exception p0

    .line 810
    return p2
.end method

.method public static isAnyLoadingActive(Landroid/view/View;)Z
    .locals 3

    .line 258
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    const/4 v1, 0x1

    if-nez v0, :cond_4

    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 259
    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    .line 260
    :cond_1
    const-string v2, "vd_surface_loading"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 261
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 262
    :cond_2
    const-string v2, "progressBar"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 263
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    move v1, v0

    :goto_0
    return v1

    .line 258
    :cond_4
    :goto_1
    return v1
.end method

.method public static isLandscape(Landroid/view/View;)Z
    .locals 5

    .line 69
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 71
    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 72
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 73
    if-eqz v1, :cond_1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 74
    return v2

    .line 78
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 79
    if-eqz v1, :cond_3

    .line 81
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "n"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 82
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 83
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 84
    if-eqz v1, :cond_2

    const-string v3, "LAND"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 85
    return v2

    .line 87
    :catchall_0
    move-exception v1

    :cond_2
    nop

    .line 89
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 90
    if-eqz p0, :cond_4

    .line 91
    const-string v1, "fl_full_player_container"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 92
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

    .line 93
    return v2

    .line 96
    :cond_4
    return v0

    .line 69
    :cond_5
    :goto_0
    return v0
.end method

.method public static isPlayerActuallyPlaying(Landroid/view/View;)Z
    .locals 5

    .line 135
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 136
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 137
    :cond_0
    const-string v1, "y"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 138
    return v2

    .line 141
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "e"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 142
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 143
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 144
    if-eqz p0, :cond_2

    .line 145
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "isPlaying"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 146
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 147
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_2

    .line 148
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 151
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 152
    sget-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    xor-int/2addr p0, v0

    return p0
.end method

.method public static onLoadingStateChangedV2(Landroid/view/View;Z)V
    .locals 3

    .line 304
    if-nez p0, :cond_0

    return-void

    .line 305
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 306
    sput-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    .line 307
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 308
    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 309
    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v2, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 311
    :cond_1
    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v2, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 313
    :goto_0
    if-nez p1, :cond_2

    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-eqz p1, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 314
    return-void
.end method

.method public static onNativeIsPlayingChanged(Landroid/view/View;Z)V
    .locals 2

    .line 246
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 247
    if-nez p0, :cond_0

    return-void

    .line 248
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

    .line 251
    :cond_1
    const/4 v0, 0x1

    if-eqz p1, :cond_2

    const-string p1, "y"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2

    move v1, v0

    .line 252
    :cond_2
    xor-int/lit8 p1, v1, 0x1

    sput-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 253
    const-string p1, "iv_middle_pause"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 254
    const-string p1, "ivCenterPause"

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 255
    return-void

    .line 249
    :cond_3
    :goto_0
    return-void
.end method

.method public static onPlayerPausedOrStopped(Landroid/view/View;)V
    .locals 2

    .line 344
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 345
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 346
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-eqz v0, :cond_0

    .line 347
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 348
    if-eqz p0, :cond_0

    .line 349
    sget-boolean v0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 352
    :cond_0
    return-void
.end method

.method public static onPlayerProgressTick(Landroid/view/View;J)V
    .locals 2

    .line 317
    if-nez p0, :cond_0

    return-void

    .line 318
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 319
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_2

    sget-wide v0, Lapp/patches/ui/PlayerV2FixesHelper;->sLastPosMs:J

    cmp-long v0, p1, v0

    if-eqz v0, :cond_2

    .line 320
    sput-wide p1, Lapp/patches/ui/PlayerV2FixesHelper;->sLastPosMs:J

    .line 321
    const/4 p1, 0x0

    sput-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 322
    sget-object p2, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 323
    sget-boolean p2, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    if-eqz p2, :cond_1

    .line 324
    sput-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sAutoStallActive:Z

    .line 325
    sget-boolean p1, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 327
    :cond_1
    sget-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    if-nez p0, :cond_2

    .line 328
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object p1, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    const-wide/16 v0, 0x514

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 331
    :cond_2
    return-void
.end method

.method public static onPlayerResumed(Landroid/view/View;)V
    .locals 3

    .line 334
    if-nez p0, :cond_0

    return-void

    .line 335
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->sActivePlayerRef:Ljava/lang/ref/WeakReference;

    .line 336
    const/4 p0, 0x0

    sput-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sUserPaused:Z

    .line 337
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 338
    sget-boolean p0, Lapp/patches/ui/PlayerV2FixesHelper;->sExplicitLoading:Z

    if-nez p0, :cond_1

    .line 339
    sget-object p0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->STALL_WATCHDOG:Ljava/lang/Runnable;

    const-wide/16 v1, 0x514

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 341
    :cond_1
    return-void
.end method

.method public static renderPortraitBrightnessVolume(Landroid/view/View;Landroid/view/ViewGroup;ZI)V
    .locals 5

    .line 477
    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 478
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 479
    const/16 v0, 0xc8

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 481
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 482
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v4, -0x2

    if-eqz v2, :cond_1

    .line 483
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 484
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 485
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 486
    const/16 v2, 0x31

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 487
    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 488
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 489
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 490
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 491
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 492
    :cond_1
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_2

    .line 493
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 494
    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 495
    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 496
    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 497
    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 498
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 499
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 500
    const-string v2, "i"

    invoke-static {v1, v2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 501
    const-string v2, "l"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 502
    const-string v2, "t"

    invoke-static {v1, v2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 503
    const-string v2, "v"

    invoke-static {v1, v2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 504
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 492
    :cond_2
    :goto_0
    nop

    .line 507
    :goto_1
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 508
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 509
    move v1, v0

    :goto_2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const-string v3, "jio_bv_portrait_horiz_widget"

    if-ge v1, v2, :cond_4

    .line 510
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 511
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 512
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 509
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 516
    :cond_4
    nop

    .line 517
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 518
    instance-of v2, v1, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;

    if-eqz v2, :cond_5

    .line 519
    check-cast v1, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;

    goto :goto_3

    .line 521
    :cond_5
    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;

    invoke-direct {v1, p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;-><init>(Landroid/content/Context;)V

    .line 522
    invoke-virtual {v1, v3}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->setTag(Ljava/lang/Object;)V

    .line 523
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/high16 v3, 0x43280000    # 168.0f

    invoke-static {p0, v3}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {v2, v3, p0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 525
    :goto_3
    invoke-virtual {v1, p2, p3}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->updateState(ZI)V

    .line 526
    invoke-virtual {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->setVisibility(I)V

    .line 527
    return-void

    .line 477
    :cond_6
    :goto_4
    return-void
.end method

.method private static scheduleMorphSettleCheck(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V
    .locals 2

    .line 204
    sget-object v0, Lapp/patches/ui/PlayerV2FixesHelper;->MAIN:Landroid/os/Handler;

    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$2;

    invoke-direct {v1, p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper$2;-><init>(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V

    const-wide/16 p0, 0xfa

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 219
    return-void
.end method

.method private static setIntField(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1

    .line 799
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 800
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 801
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 802
    return-void
.end method

.method public static shouldBlockShowForLoading(Landroid/view/View;)Z
    .locals 6

    .line 267
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 268
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 269
    const/4 v2, -0x1

    if-eq v1, v2, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 272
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

    .line 275
    nop

    .line 276
    const-string v2, "iv_middle_pause"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x4

    if-eqz v2, :cond_5

    .line 277
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 278
    if-eqz v1, :cond_2

    move-object v2, v1

    goto :goto_0

    :cond_2
    move-object v2, p0

    :goto_0
    const-string v5, "vd_surface_loading"

    invoke-static {v2, v5}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 279
    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_4

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 284
    :cond_3
    return v0

    .line 280
    :cond_4
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 281
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 282
    return v3

    .line 286
    :cond_5
    const-string v2, "ivCenterPause"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 287
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_2

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 288
    :goto_2
    const-string v2, "progressBar"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 289
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_8

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_7

    goto :goto_3

    .line 294
    :cond_7
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 295
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 296
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 297
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 298
    return v0

    .line 290
    :cond_8
    :goto_3
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 291
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 292
    return v3

    .line 300
    :cond_9
    return v0

    .line 273
    :catchall_0
    move-exception p0

    .line 274
    return v0

    .line 269
    :cond_a
    :goto_4
    return v0
.end method

.method public static syncFragmentBack(Landroid/view/View;Z)V
    .locals 0

    .line 100
    if-nez p0, :cond_0

    return-void

    .line 101
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 102
    return-void
.end method

.method public static syncFragmentBackForRoot(Landroid/view/View;)V
    .locals 6

    .line 105
    if-nez p0, :cond_0

    return-void

    .line 106
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result v0

    .line 107
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 108
    if-nez v1, :cond_1

    move-object v1, p0

    .line 109
    :cond_1
    const-string v2, "ivBack"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 110
    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v2, :cond_3

    .line 111
    if-eqz v0, :cond_2

    move v5, v4

    goto :goto_0

    :cond_2
    move v5, v3

    :goto_0
    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 114
    :cond_3
    const-string v2, "layout_top_tool_bar"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 115
    if-nez v5, :cond_4

    if-eq v1, p0, :cond_4

    .line 116
    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 118
    :cond_4
    const-string v1, "iv_back"

    if-eqz v5, :cond_6

    .line 119
    invoke-static {v5, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 120
    if-eqz v2, :cond_6

    .line 121
    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    move v3, v4

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 125
    :cond_6
    const-string v0, "layout_middle"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 126
    if-eqz p0, :cond_7

    .line 127
    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 128
    if-eqz p0, :cond_7

    .line 129
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 132
    :cond_7
    return-void
.end method

.method public static syncLandscapeControlsOnShow(Landroid/view/View;)V
    .locals 5

    .line 425
    if-nez p0, :cond_0

    return-void

    .line 426
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncFragmentBackForRoot(Landroid/view/View;)V

    .line 428
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.JioPlayerSettingsHelper"

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 429
    const-string v2, "attachControls"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/view/View;

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 430
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 431
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 432
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncPlayPauseState(Landroid/view/View;)V

    .line 435
    const-string v1, "tvPlayNext"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->enforceDisabledEpAlpha(Landroid/view/View;)V

    .line 436
    const-string v1, "btn_prev_episode"

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->enforceDisabledEpAlpha(Landroid/view/View;)V

    .line 438
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 439
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v1

    .line 440
    const-string v2, "ivCenterPause"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 441
    if-eqz v2, :cond_2

    .line 442
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 443
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 444
    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleX(F)V

    .line 445
    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleY(F)V

    .line 446
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 447
    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 449
    :cond_2
    const-string v1, "iv_play_scale"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 450
    instance-of v1, p0, Landroid/widget/ImageView;

    if-eqz v1, :cond_5

    .line 451
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 452
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 453
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 454
    if-eqz v3, :cond_4

    iget v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v4, v2, :cond_3

    iget v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v2, :cond_4

    .line 455
    :cond_3
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 456
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 457
    invoke-virtual {p0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    :cond_4
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 460
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "drawable"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ic_player_fit_v2"

    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 461
    if-eqz v0, :cond_5

    .line 462
    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 466
    :cond_5
    return-void
.end method

.method public static syncPlayPauseState(Landroid/view/View;)V
    .locals 2

    .line 222
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 223
    if-nez p0, :cond_0

    return-void

    .line 224
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isPlayerActuallyPlaying(Landroid/view/View;)Z

    move-result v0

    .line 225
    const-string v1, "iv_middle_pause"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncSinglePauseView(Landroid/view/View;Z)V

    .line 226
    const-string v1, "ivCenterPause"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncSinglePauseView(Landroid/view/View;Z)V

    .line 227
    return-void
.end method

.method private static syncSinglePauseView(Landroid/view/View;Z)V
    .locals 5

    .line 230
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 231
    :cond_0
    check-cast p0, Landroid/widget/ImageView;

    .line 232
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 233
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

    .line 235
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isPlaying"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 236
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 237
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_1

    .line 238
    return-void

    .line 240
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 242
    :cond_2
    invoke-static {p0, p1, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 243
    return-void
.end method

.method public static updatePlayPauseIcon(Landroid/view/View;ZZ)V
    .locals 9

    .line 156
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 157
    :cond_0
    check-cast p0, Landroid/widget/ImageView;

    .line 158
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 159
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 160
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 162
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

    .line 163
    :goto_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 164
    const v3, 0x7f0a9824

    const/4 v4, 0x2

    const-string v5, "setPlaying"

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PlayPauseMorphDrawable"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 166
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v1

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v0

    invoke-virtual {v6, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 167
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v3, v6}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 169
    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 170
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    .line 171
    if-eqz p2, :cond_2

    .line 172
    invoke-static {p0, v2, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->scheduleMorphSettleCheck(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    :cond_2
    return-void

    .line 175
    :catchall_0
    move-exception v2

    .line 179
    :cond_3
    :try_start_1
    const-string v2, "com.transsion.player.longvideo.ui.PlayPauseMorphDrawable"

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-static {v2, v1, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 180
    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v1

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    .line 181
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/Drawable;

    .line 182
    new-array v4, v4, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v4, v1

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v4, v0

    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 183
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    invoke-virtual {p0, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 185
    if-eqz p2, :cond_4

    .line 186
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {p2, v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v2, v6, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    invoke-static {p0, v6, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->scheduleMorphSettleCheck(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V

    .line 189
    :cond_4
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v3, p2}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 190
    invoke-virtual {p0, v6}, Landroid/widget/ImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 191
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 192
    return-void

    .line 193
    :catchall_1
    move-exception p2

    .line 195
    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 196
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

    .line 197
    if-eqz p1, :cond_6

    .line 198
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 199
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    .line 201
    :cond_6
    return-void
.end method
