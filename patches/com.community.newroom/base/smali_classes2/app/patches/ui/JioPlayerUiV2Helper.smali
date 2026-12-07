.class public final Lapp/patches/ui/JioPlayerUiV2Helper;
.super Ljava/lang/Object;
.source "JioPlayerUiV2Helper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;
    }
.end annotation


# static fields
.field private static final EPISODE_WATCHLIST:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final HIDE_SKIP_RUNNABLE:Ljava/lang/Runnable;

.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG_DIRECTIONAL_HIDING:I = 0x7f0a9834

.field private static final TAG_LOCK_GUARD_V2:I = 0x7f0a9831

.field private static final TAG_SKIP_DRAWABLE:I = 0x7f0a9830

.field private static final TAG_SKIP_ONLY_ACTIVE:I = 0x7f0a9832

.field private static final TAG_WL_HOOKED:I = 0x7f0a9833

.field private static sAccumSeconds:I

.field private static sActiveEpisodeKey:Ljava/lang/String;

.field private static sActiveSubjectId:Ljava/lang/String;

.field private static sLastPlayerRoot:Landroid/view/View;

.field private static sServerSubjectWatched:Z

.field private static sSkipControlsWereHidden:Z

.field private static sSkipForwardActive:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->MAIN:Landroid/os/Handler;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->EPISODE_WATCHLIST:Ljava/util/Map;

    .line 50
    const-string v0, ""

    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;

    .line 51
    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveEpisodeKey:Ljava/lang/String;

    .line 52
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sServerSubjectWatched:Z

    .line 54
    sput-boolean v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipForwardActive:Z

    .line 55
    sput v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    .line 56
    const/4 v1, 0x0

    sput-object v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sLastPlayerRoot:Landroid/view/View;

    .line 57
    sput-boolean v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipControlsWereHidden:Z

    .line 58
    new-instance v0, Lapp/patches/ui/JioPlayerUiV2Helper$1;

    invoke-direct {v0}, Lapp/patches/ui/JioPlayerUiV2Helper$1;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->HIDE_SKIP_RUNNABLE:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 40
    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->hideSkipSession()V

    return-void
.end method

.method static synthetic access$200()Landroid/view/View;
    .locals 1

    .line 40
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sLastPlayerRoot:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$300(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 40
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveEpisodeKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500()Ljava/util/Map;
    .locals 1

    .line 40
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->EPISODE_WATCHLIST:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;

    return-object v0
.end method

.method public static animateControlHide(Landroid/view/View;)V
    .locals 4

    .line 605
    if-nez p0, :cond_0

    return-void

    .line 606
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->handleCenterHideIfLoading(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_proceed_hide

    return-void

    :cond_proceed_hide
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f0a9832

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 607
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f0a9834

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 608
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlayOnControlHide(Landroid/view/View;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 609
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 610
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->getControlDirection(Landroid/view/View;)I

    move-result v0

    .line 611
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 612
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 613
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v2

    mul-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 614
    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 615
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/JioPlayerUiV2Helper$6;

    invoke-direct {v1, p0}, Lapp/patches/ui/JioPlayerUiV2Helper$6;-><init>(Landroid/view/View;)V

    .line 616
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 626
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 627
    return-void

    .line 607
    :cond_3
    :goto_0
    return-void
.end method

.method public static animateControlShow(Landroid/view/View;)V
    .locals 5

    .line 585
    if-nez p0, :cond_0

    return-void

    .line 586
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->shouldBlockShowForLoading(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_allow_show

    return-void

    :cond_allow_show
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->restoreCenterButtonsOnShow(Landroid/view/View;)V

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlayOnControlShow(Landroid/view/View;)V

    const v0, 0x7f0a9834

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 587
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 588
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->getControlDirection(Landroid/view/View;)I

    move-result v0

    .line 589
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v3

    .line 590
    :goto_0
    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 591
    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 592
    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 593
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v2, v4}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v2

    mul-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 595
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->resolveControlShowAlpha(Landroid/view/View;)F

    move-result v0

    :goto_alpha
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 596
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 597
    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 598
    const-wide/16 v2, 0xdc

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fa66666    # 1.3f

    invoke-direct {v0, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 599
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 600
    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 601
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 602
    return-void
.end method

.method public static animateControlVisibility(Landroid/view/View;I)V
    .locals 0

    .line 630
    if-nez p1, :cond_0

    .line 631
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->animateControlShow(Landroid/view/View;)V

    goto :goto_0

    .line 633
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->animateControlHide(Landroid/view/View;)V

    .line 635
    :goto_0
    return-void
.end method

.method private static attachLockGuard(Landroid/view/View;)V
    .locals 3

    .line 275
    instance-of v0, p0, Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 276
    :cond_0
    check-cast p0, Landroid/widget/TextView;

    .line 277
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f0a9831

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 278
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 279
    new-instance v0, Lapp/patches/ui/JioPlayerUiV2Helper$2;

    invoke-direct {v0, p0}, Lapp/patches/ui/JioPlayerUiV2Helper$2;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 293
    return-void
.end method

.method public static bindHeaderV2(Landroid/view/View;Ljava/lang/Object;)V
    .locals 6

    .line 708
    if-nez p0, :cond_0

    return-void

    .line 710
    :cond_0
    const-string v0, "tv_subject_description"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 711
    if-eqz v0, :cond_1

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 714
    :cond_1
    const-string v0, "tv_score"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 715
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    if-eqz p1, :cond_2

    .line 716
    invoke-static {p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->formatYearLanguageOnly(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 717
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 718
    move-object v3, v0

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 719
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 723
    :cond_2
    const-string v0, "iv_title_chevron"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 724
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalDetailScreen(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_chevron_online

    if-eqz v0, :cond_chevron_neutralize

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_chevron_neutralize
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->neutralizeLocalHeaderDescription(Landroid/view/View;)V

    goto :cond_3

    :cond_chevron_online
    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 725
    :cond_3
    const-string v0, "tvMovieTitle"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 726
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    .line 727
    invoke-static {v0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 731
    :cond_4
    if-eqz p1, :cond_8

    .line 733
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSubjectId"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 734
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "getSeenStatus"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 735
    if-eqz v0, :cond_5

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_5
    const-string v0, ""

    .line 736
    :goto_0
    if-eqz p1, :cond_6

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    move v2, v3

    .line 737
    :cond_6
    sget-object p1, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 738
    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;

    .line 739
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "#1:1"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveEpisodeKey:Ljava/lang/String;

    .line 741
    :cond_7
    sput-boolean v2, Lapp/patches/ui/JioPlayerUiV2Helper;->sServerSubjectWatched:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 742
    :catchall_0
    move-exception p1

    :goto_1
    nop

    .line 744
    :cond_8
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->getActivityRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    const-string p1, "tv_remind"

    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncWatchlistButton(Landroid/view/View;)V

    .line 745
    return-void
.end method

.method public static dismissOpenChildDialogOrOverlay(Landroidx/fragment/app/Fragment;)Z
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dismissOpenOverlayOrChildDialog(Landroidx/fragment/app/Fragment;)Z

    move-result p0

    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 1

    .line 172
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40400000    # 3.0f

    .line 173
    :goto_0
    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 182
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 183
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "id"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/JioPlayerUiV2Helper;->idOf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 184
    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private static findBadge(Landroid/view/View;ZZ)Landroid/view/View;
    .locals 0

    .line 482
    if-eqz p2, :cond_0

    const-string p2, "centerControlLayout"

    goto :goto_0

    :cond_0
    const-string p2, "layout_middle"

    :goto_0
    invoke-static {p0, p2}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 483
    if-eqz p1, :cond_1

    const-string p1, "tv_skip_forward_badge"

    goto :goto_1

    :cond_1
    const-string p1, "tv_skip_backward_badge"

    .line 484
    :goto_1
    if-eqz p2, :cond_2

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p2

    goto :goto_2

    :cond_2
    const/4 p2, 0x0

    .line 485
    :goto_2
    if-eqz p2, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p2

    :goto_3
    return-object p2
.end method

.method public static formatElapsedRemaining(JJ)Ljava/lang/String;
    .locals 4

    .line 675
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 676
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    div-long/2addr p2, v2

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 677
    sub-long/2addr p2, p0

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 678
    invoke-static {p2, p3}, Lapp/patches/ui/JioPlayerUiV2Helper;->formatSec(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formatSec(J)Ljava/lang/String;
    .locals 6

    .line 682
    const-wide/16 v0, 0xe10

    div-long v2, p0, v0

    .line 683
    rem-long v0, p0, v0

    const-wide/16 v4, 0x3c

    div-long/2addr v0, v4

    .line 684
    rem-long/2addr p0, v4

    .line 685
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_0

    .line 686
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v2, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d:%02d"

    invoke-static {v4, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 688
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%02d:%02d"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatYearLanguageOnly(Ljava/lang/Object;)Ljava/lang/String;
    .locals 5

    .line 693
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 694
    :cond_0
    nop

    .line 696
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getReleaseDate"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 697
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 698
    if-eqz v1, :cond_1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    invoke-static {v1}, Lapp/patches/ui/VideoPlayerUiHelper;->extractYear(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 699
    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v1, v0

    .line 700
    :goto_1
    instance-of v2, p0, Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v2, :cond_not_subj_lang

    check-cast p0, Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-static {p0}, Lapp/patches/ui/VideoPlayerUiHelper;->extractLanguage(Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;

    move-result-object p0

    goto :goto_lang_ready

    :cond_not_subj_lang
    move-object p0, v0

    :goto_lang_ready

    .line 701
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2022 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 704
    :cond_2
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    move-object v0, v1

    goto :goto_2

    :cond_3
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    move-object v0, p0

    :cond_4
    :goto_2
    return-object v0
.end method

.method public static getActivityRoot(Landroid/view/View;)Landroid/view/View;
    .locals 2

    .line 202
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 203
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 204
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 205
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 207
    :cond_1
    return-object p0
.end method

.method private static getControlDirection(Landroid/view/View;)I
    .locals 3

    .line 562
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 563
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 564
    if-eqz v1, :cond_6

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 570
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    .line 571
    const-string v1, "layout_top_tool_bar"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "middle_gradient_top"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "land_gradient_top"

    .line 572
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "land_view1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "vd_land_iv_back"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "vd_title"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "tvSubtitleSetting"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "tvRotate"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "vd_screen_change"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "iv_lock"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 575
    :cond_2
    const-string v1, "cl_bottom_control"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "ll_middle_bottom_controller"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "vd_land_bottom_controller"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "land_view2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "middle_gradient_bottom"

    .line 576
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "land_gradient_bottom"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "operatorLayout"

    .line 577
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_5

    .line 578
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 573
    :cond_4
    :goto_0
    return v2

    .line 580
    :catchall_0
    move-exception p0

    :cond_5
    nop

    .line 581
    return v0

    .line 565
    :cond_6
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 566
    const-string v1, "local_btn_settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_tag_not_local_settings

    const/4 v0, -0x1

    return v0

    :cond_tag_not_local_settings
    const-string v1, "jio_player_settings_overlay"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    return v0

    .line 567
    :cond_7
    return v0

    .line 562
    :cond_8
    :goto_2
    return v0
.end method

.method public static handleDoubleTapGestureV2(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 367
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 368
    :cond_0
    const-string v1, "iv_lock"

    invoke-static {p0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 369
    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 371
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_1

    .line 372
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 373
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v1, p0}, Landroid/view/View;->setAlpha(F)V

    .line 375
    :cond_1
    invoke-static {v1, v2}, Lapp/patches/ui/JioPlayerUiV2Helper;->onLockToggleV2(Landroid/view/View;Z)V

    .line 376
    return v2

    .line 378
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 379
    if-gtz v1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 380
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 382
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 383
    int-to-float v1, v1

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v1

    .line 384
    const v4, 0x3f23d70a    # 0.64f

    mul-float/2addr v1, v4

    .line 385
    cmpl-float v3, p1, v3

    if-ltz v3, :cond_4

    cmpg-float v3, p1, v1

    if-gtz v3, :cond_4

    .line 386
    return v0

    .line 388
    :cond_4
    cmpl-float p1, p1, v1

    if-lez p1, :cond_5

    move p1, v2

    goto :goto_0

    :cond_5
    move p1, v0

    .line 390
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "l0"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v0

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 391
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 392
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 393
    return v2

    .line 394
    :catchall_0
    move-exception p0

    .line 395
    return v0

    .line 367
    :cond_6
    :goto_1
    return v0
.end method

.method public static hasOpenChildDialogOrOverlay(Landroidx/fragment/app/Fragment;)Z
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->hasOpenOverlayOrDialog(Landroidx/fragment/app/Fragment;)Z

    move-result p0

    return p0
.end method

.method private static hideArrowAndBadge(Landroid/view/View;Z)V
    .locals 6

    .line 489
    if-nez p0, :cond_0

    return-void

    .line 490
    :cond_0
    const/4 v0, 0x2

    new-array v1, v0, [Z

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    aget-boolean v4, v1, v3

    .line 491
    invoke-static {p0, p1, v4}, Lapp/patches/ui/JioPlayerUiV2Helper;->findBadge(Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object v4

    .line 492
    if-eqz v4, :cond_1

    .line 493
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 494
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 495
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 490
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 498
    :cond_2
    if-eqz p1, :cond_3

    const-string v1, "iv_middle_screen_change"

    goto :goto_1

    :cond_3
    const-string v1, "iv_float"

    .line 499
    :goto_1
    if-eqz p1, :cond_4

    const-string p1, "ivForward"

    goto :goto_2

    :cond_4
    const-string p1, "ivBackward"

    .line 500
    :goto_2
    new-array v3, v0, [Ljava/lang/String;

    aput-object v1, v3, v2

    const/4 v1, 0x1

    aput-object p1, v3, v1

    :goto_3
    if-ge v2, v0, :cond_6

    aget-object p1, v3, v2

    .line 501
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 502
    if-eqz p1, :cond_5

    const v1, 0x7f0a9832

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 500
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 504
    :cond_6
    return-void

    :array_0
    .array-data 1
        0x1t
        0x0t
    .end array-data
.end method

.method private static hideSkipSession()V
    .locals 9

    .line 507
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sLastPlayerRoot:Landroid/view/View;

    .line 508
    const/4 v1, 0x0

    sput v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    .line 509
    if-nez v0, :cond_0

    return-void

    .line 510
    :cond_0
    sget-boolean v2, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipControlsWereHidden:Z

    .line 511
    sput-boolean v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipControlsWereHidden:Z

    .line 512
    invoke-static {v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->isLandscape(Landroid/view/View;)Z

    move-result v1

    .line 514
    sget-boolean v3, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipForwardActive:Z

    invoke-static {v0, v3, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->findBadge(Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object v3

    .line 515
    const-wide/16 v4, 0xb4

    const/4 v6, 0x0

    if-eqz v3, :cond_1

    .line 516
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    new-instance v8, Lapp/patches/ui/JioPlayerUiV2Helper$3;

    invoke-direct {v8, v3}, Lapp/patches/ui/JioPlayerUiV2Helper$3;-><init>(Landroid/view/View;)V

    invoke-virtual {v7, v8}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 521
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 523
    :cond_1
    sget-boolean v3, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipForwardActive:Z

    const/4 v7, 0x0

    invoke-static {v0, v7, v3, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->resolveActiveArrow(Landroid/view/View;Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object v3

    .line 524
    if-eqz v3, :cond_2

    .line 525
    const v8, 0x7f0a9832

    invoke-virtual {v3, v8, v7}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 528
    :cond_2
    if-eqz v2, :cond_5

    .line 529
    if-eqz v1, :cond_3

    .line 530
    const-string v1, "centerControlLayout"

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 531
    if-eqz v0, :cond_4

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->handleCenterHideIfLoading(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_hide_center_skip

    goto :goto_0

    :cond_hide_center_skip
    .line 532
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lapp/patches/ui/JioPlayerUiV2Helper$4;

    invoke-direct {v2, v0}, Lapp/patches/ui/JioPlayerUiV2Helper$4;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 546
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 548
    :cond_3
    if-eqz v3, :cond_4

    .line 549
    nop

    .line 550
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/JioPlayerUiV2Helper$5;

    invoke-direct {v1, v3}, Lapp/patches/ui/JioPlayerUiV2Helper$5;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 555
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 548
    :cond_4
    :goto_0
    nop

    .line 558
    :cond_5
    :goto_1
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sLastPlayerRoot:Landroid/view/View;

    if-eqz v0, :cond_ret_hide_skip

    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V

    :cond_ret_hide_skip
    return-void
.end method

.method public static hookWatchlistClick(Landroid/widget/TextView;Landroid/view/View$OnClickListener;)V
    .locals 3

    .line 793
    if-nez p0, :cond_0

    return-void

    .line 794
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncWatchlistButton(Landroid/view/View;)V

    .line 795
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f0a9833

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 796
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 797
    new-instance v0, Lapp/patches/ui/JioPlayerUiV2Helper$7;

    invoke-direct {v0, p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper$7;-><init>(Landroid/widget/TextView;Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 822
    return-void
.end method

.method private static idOf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 177
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 177
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static installSkipDrawable(Landroid/view/View;Z)V
    .locals 3

    .line 262
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 263
    :cond_0
    check-cast p0, Landroid/widget/ImageView;

    .line 264
    const v0, 0x7f0a9830

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    .line 265
    instance-of v1, v1, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;

    if-nez v1, :cond_1

    .line 266
    new-instance v1, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;-><init>(Landroid/content/Context;Z)V

    .line 267
    invoke-virtual {p0, v0, v1}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 268
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 269
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, p1, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 270
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 272
    :cond_1
    return-void
.end method

.method private static isLandscape(Landroid/view/View;)Z
    .locals 2

    .line 188
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 188
    :cond_2
    :goto_0
    return v0
.end method

.method public static onDoubleTapSkipV2(Ljava/lang/Object;ZI)V
    .locals 2

    .line 362
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 363
    :cond_0
    check-cast p0, Landroid/view/View;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, p2, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->triggerSkipV2(Landroid/view/View;Landroid/view/View;ZIZ)V

    .line 364
    return-void
.end method

.method public static onEpisodeChanged(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V
    .locals 7

    .line 749
    if-nez p1, :cond_0

    return-void

    .line 751
    :cond_0
    nop

    .line 752
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getSubjectId"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const/4 v1, 0x0

    .line 753
    :goto_0
    if-eqz v1, :cond_1

    :try_start_1
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    sget-object v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 754
    :goto_1
    nop

    .line 755
    const/4 v2, 0x1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getSe"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    move v3, v2

    .line 756
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getEp"

    new-array v6, v0, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v4, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    .line 757
    :goto_3
    :try_start_4
    sput-object v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;

    .line 758
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveEpisodeKey:Ljava/lang/String;

    .line 759
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 760
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->getActivityRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    const-string p1, "tv_remind"

    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncWatchlistButton(Landroid/view/View;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_4

    .line 762
    :catchall_3
    move-exception p0

    :cond_2
    :goto_4
    nop

    .line 763
    return-void
.end method

.method public static onHeaderSubjectUpdated(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V
    .locals 5

    .line 766
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 767
    :cond_0
    if-eqz p1, :cond_4

    .line 769
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSubjectId"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 770
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getSeenStatus"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 771
    if-eqz v0, :cond_1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 772
    :goto_0
    sget-object v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 773
    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveSubjectId:Ljava/lang/String;

    .line 774
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "#1:1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveEpisodeKey:Ljava/lang/String;

    .line 776
    :cond_2
    if-eqz p1, :cond_3

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v2, 0x1

    :cond_3
    sput-boolean v2, Lapp/patches/ui/JioPlayerUiV2Helper;->sServerSubjectWatched:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 777
    :catchall_0
    move-exception p1

    :goto_1
    nop

    .line 779
    :cond_4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    const-string p1, "tv_remind"

    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncWatchlistButton(Landroid/view/View;)V

    .line 780
    return-void

    .line 766
    :cond_5
    :goto_2
    return-void
.end method

.method public static onLoadingStateChanged(Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerV2FixesHelper;->onLoadingStateChangedV2(Landroid/view/View;Z)V

    return-void
.end method

.method public static onLockToggleV2(Landroid/view/View;Z)V
    .locals 2

    .line 342
    if-nez p0, :cond_0

    return-void

    .line 343
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 344
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setRotation(F)V

    .line 345
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncLockPill(Landroid/view/View;Z)V

    .line 346
    const p1, 0x3f6147ae    # 0.88f

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleX(F)V

    .line 347
    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    .line 348
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 349
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 350
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 351
    const-wide/16 v0, 0xb4

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 352
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 353
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 354
    return-void
.end method

.method public static onSkipButtonClickV2(Landroid/view/View;Landroid/view/View;Z)V
    .locals 1

    .line 358
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->triggerSkipV2(Landroid/view/View;Landroid/view/View;ZIZ)V

    .line 359
    return-void
.end method

.method private static resolveActiveArrow(Landroid/view/View;Landroid/view/View;ZZ)Landroid/view/View;
    .locals 0

    .line 477
    if-eqz p1, :cond_0

    return-object p1

    .line 478
    :cond_0
    if-eqz p3, :cond_2

    if-eqz p2, :cond_1

    const-string p1, "ivForward"

    goto :goto_0

    :cond_1
    const-string p1, "ivBackward"

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    const-string p1, "iv_middle_screen_change"

    goto :goto_0

    :cond_3
    const-string p1, "iv_float"

    :goto_0
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static resyncFragmentBack(Landroidx/fragment/app/Fragment;)V
    .locals 2

    .line 883
    if-nez p0, :cond_0

    return-void

    .line 884
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->hasOpenChildDialogOrOverlay(Landroidx/fragment/app/Fragment;)Z

    move-result v0

    .line 885
    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->isLandscape(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 886
    const/4 v0, 0x1

    .line 888
    :cond_1
    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V

    .line 889
    return-void
.end method

.method private static sSkipOnlyTrackedVisible()Z
    .locals 1

    .line 473
    sget v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    if-lez v0, :cond_0

    sget-boolean v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipControlsWereHidden:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static setupPlayerV2(Landroid/view/View;)V
    .locals 4

    .line 221
    if-nez p0, :cond_0

    return-void

    .line 222
    :cond_0
    const-string v0, "iv_float"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->installSkipDrawable(Landroid/view/View;Z)V

    .line 223
    const-string v0, "ivBackward"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->installSkipDrawable(Landroid/view/View;Z)V

    .line 224
    const-string v0, "iv_middle_screen_change"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerUiV2Helper;->installSkipDrawable(Landroid/view/View;Z)V

    .line 225
    const-string v0, "ivForward"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerUiV2Helper;->installSkipDrawable(Landroid/view/View;Z)V

    .line 228
    const-string v0, "vd_title"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 229
    const-string v0, "tv_middle_time"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 230
    const-string v0, "tv_land_total_time"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 231
    const-string v0, "tv_play_speed"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 232
    const-string v0, "tv_language"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 233
    const-string v0, "tv_play_scale"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 234
    const-string v0, "tvPlayNext"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 235
    const-string v0, "btn_prev_episode"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 236
    if-eqz v0, :cond_1

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 239
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->isLandscape(Landroid/view/View;)Z

    move-result v0

    .line 240
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->getActivityRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 241
    if-eqz v2, :cond_3

    .line 242
    const-string v3, "ivBack"

    invoke-static {v2, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 243
    if-eqz v3, :cond_3

    .line 244
    const/16 v1, 0x8

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0

    .line 249
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLandscapeControlsOnShow(Landroid/view/View;)V

    const-string v0, "iv_lock"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 250
    if-eqz p0, :cond_4

    .line 251
    invoke-virtual {p0}, Landroid/view/View;->isSelected()Z

    move-result v0

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncLockPill(Landroid/view/View;Z)V

    .line 252
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->attachLockGuard(Landroid/view/View;)V

    .line 256
    :cond_4
    if-eqz v2, :cond_5

    .line 257
    const-string p0, "tv_remind"

    invoke-static {v2, p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncWatchlistButton(Landroid/view/View;)V

    .line 259
    :cond_5
    return-void
.end method

.method private static softenFont(Landroid/view/View;Z)V
    .locals 1

    .line 211
    instance-of v0, p0, Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 212
    :cond_0
    check-cast p0, Landroid/widget/TextView;

    .line 213
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 214
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 216
    :cond_1
    const-string p1, "sans-serif"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 218
    :goto_0
    return-void
.end method

.method public static syncBackForChildCallback(Landroidx/fragment/app/Fragment;Ljava/lang/Object;)V
    .locals 0

    .line 874
    if-nez p0, :cond_0

    return-void

    .line 875
    :cond_0
    if-eqz p1, :cond_1

    .line 876
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V

    goto :goto_0

    .line 878
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->resyncFragmentBack(Landroidx/fragment/app/Fragment;)V

    .line 880
    :goto_0
    return-void
.end method

.method public static syncLockPill(Landroid/view/View;Z)V
    .locals 6

    .line 296
    instance-of v0, p0, Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 297
    :cond_0
    check-cast p0, Landroid/widget/TextView;

    .line 298
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 299
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 300
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 301
    const-string v3, "drawable"

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz p1, :cond_3

    .line 302
    const-string p1, "Tap to unlock"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {p0, v4, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 304
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 305
    invoke-static {p0, v5}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 306
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 307
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 308
    const-string p1, "ic_player_lock_closed"

    invoke-static {v0, p1, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->idOf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 309
    if-eqz p1, :cond_1

    .line 310
    invoke-virtual {p0, p1, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 312
    :cond_1
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 313
    const v1, -0x66f3f1ec

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 314
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 315
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v1

    const v3, 0x40ffffff    # 7.9999995f

    invoke-virtual {p1, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 316
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 317
    const/high16 p1, 0x41400000    # 12.0f

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, p1, v5, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 318
    if-eqz v2, :cond_2

    .line 319
    const/4 p1, -0x2

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 320
    const/high16 p1, 0x42200000    # 40.0f

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    instance-of p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_margin_l_skip

    move-object p1, v2

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :cond_margin_l_skip
    .line 321
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    :cond_2
    goto :goto_0

    .line 324
    :cond_3
    const-string p1, ""

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    invoke-virtual {p0, v4, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 326
    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 327
    const-string p1, "ic_player_lock_open"

    invoke-static {v0, p1, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->idOf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 328
    if-eqz p1, :cond_4

    .line 329
    invoke-virtual {p0, p1, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 331
    :cond_4
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 332
    const/high16 p1, 0x41200000    # 10.0f

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, v1, v5, p1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 333
    if-eqz v2, :cond_5

    .line 334
    const/high16 p1, 0x42300000    # 44.0f

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 335
    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    instance-of p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_margin_u_skip

    move-object p1, v2

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/high16 v1, 0x42e80000    # 116.0f

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :cond_margin_u_skip
    .line 336
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    :cond_5
    :goto_0
    return-void
.end method

.method public static syncWatchlistButton(Landroid/view/View;)V
    .locals 2

    .line 783
    instance-of v0, p0, Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 784
    :cond_0
    check-cast p0, Landroid/widget/TextView;

    .line 785
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->EPISODE_WATCHLIST:Ljava/util/Map;

    sget-object v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sActiveEpisodeKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 786
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_1
    sget-boolean v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sServerSubjectWatched:Z

    .line 787
    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 788
    if-eqz v0, :cond_2

    const-string v0, "Added"

    goto :goto_1

    :cond_2
    const-string v0, "Watchlist"

    :goto_1
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 789
    invoke-static {p0}, Lapp/patches/ui/VideoPlayerUiHelper;->styleWatchlistColumn(Landroid/widget/TextView;)V

    .line 790
    return-void
.end method

.method private static triggerSkipV2(Landroid/view/View;Landroid/view/View;ZIZ)V
    .locals 5

    .line 399
    if-nez p0, :cond_0

    return-void

    .line 400
    :cond_0
    sput-object p0, Lapp/patches/ui/JioPlayerUiV2Helper;->sLastPlayerRoot:Landroid/view/View;

    .line 401
    sget-object v0, Lapp/patches/ui/JioPlayerUiV2Helper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lapp/patches/ui/JioPlayerUiV2Helper;->HIDE_SKIP_RUNNABLE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 404
    sget v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    const/4 v1, 0x0

    if-lez v0, :cond_1

    sget-boolean v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipForwardActive:Z

    if-eq v0, p2, :cond_1

    .line 405
    sget-boolean v0, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipForwardActive:Z

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->hideArrowAndBadge(Landroid/view/View;Z)V

    .line 406
    sput v1, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    .line 408
    :cond_1
    sput-boolean p2, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipForwardActive:Z

    .line 409
    if-eqz p4, :cond_2

    if-lez p3, :cond_2

    .line 410
    sput p3, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    goto :goto_1

    .line 412
    :cond_2
    sget p3, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    const/16 p4, 0xa

    if-gtz p3, :cond_3

    goto :goto_0

    :cond_3
    sget p3, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    add-int/2addr p3, p4

    const/16 p4, 0x12c

    invoke-static {p4, p3}, Ljava/lang/Math;->min(II)I

    move-result p4

    :goto_0
    sput p4, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    .line 415
    :goto_1
    invoke-static {p0}, Lapp/patches/ui/JioPlayerUiV2Helper;->isLandscape(Landroid/view/View;)Z

    move-result p3

    .line 416
    if-eqz p3, :cond_4

    const-string p4, "cl_bottom_control"

    goto :goto_2

    :cond_4
    const-string p4, "ll_middle_bottom_controller"

    :goto_2
    invoke-static {p0, p4}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p4

    .line 417
    const/4 v0, 0x1

    if-eqz p4, :cond_5

    invoke-virtual {p4}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {p4}, Landroid/view/View;->getAlpha()F

    move-result p4

    const v2, 0x3dcccccd    # 0.1f

    cmpl-float p4, p4, v2

    if-lez p4, :cond_5

    move p4, v0

    goto :goto_3

    :cond_5
    move p4, v1

    .line 418
    :goto_3
    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipOnlyTrackedVisible()Z

    move-result v2

    if-nez v2, :cond_6

    .line 419
    xor-int/lit8 v2, p4, 0x1

    sput-boolean v2, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipControlsWereHidden:Z

    .line 423
    :cond_6
    const/high16 v2, 0x3f800000    # 1.0f

    if-nez p4, :cond_d

    sget-boolean p4, Lapp/patches/ui/JioPlayerUiV2Helper;->sSkipControlsWereHidden:Z

    if-eqz p4, :cond_d

    .line 424
    const/4 p4, 0x4

    if-eqz p3, :cond_c

    .line 425
    const-string v3, "centerControlLayout"

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 426
    if-eqz v3, :cond_7

    .line 427
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 428
    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 429
    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 431
    :cond_7
    const-string v3, "ivCenterPause"

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 432
    const-string v4, "progressBar"

    invoke-static {p0, v4}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 433
    if-eqz v3, :cond_8

    invoke-virtual {v3, p4}, Landroid/view/View;->setVisibility(I)V

    .line 434
    :cond_8
    if-eqz v4, :cond_9

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isAnyLoadingActive(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_skip_hide_pb

    invoke-virtual {v4, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_pb_done

    :cond_skip_hide_pb
    const/16 v3, 0x8

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_pb_done
    nop

    .line 435
    :cond_9
    if-eqz p2, :cond_a

    const-string v3, "ivBackward"

    goto :goto_4

    :cond_a
    const-string v3, "ivForward"

    :goto_4
    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 436
    if-eqz v3, :cond_b

    invoke-virtual {v3, p4}, Landroid/view/View;->setVisibility(I)V

    .line 437
    :cond_b
    goto :goto_5

    .line 439
    :cond_c
    const-string v3, "iv_middle_pause"

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 440
    if-eqz v3, :cond_opp_port_check

    .line 441
    invoke-virtual {v3, p4}, Landroid/view/View;->setVisibility(I)V

    :cond_opp_port_check
    if-eqz p2, :cond_opp_port_fwd

    const-string v3, "iv_float"

    goto :goto_opp_port

    :cond_opp_port_fwd
    const-string v3, "iv_middle_screen_change"

    :goto_opp_port
    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_d

    invoke-virtual {v3, p4}, Landroid/view/View;->setVisibility(I)V

    .line 446
    :cond_d
    :goto_5
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/JioPlayerUiV2Helper;->resolveActiveArrow(Landroid/view/View;Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object p1

    .line 447
    if-eqz p1, :cond_e

    .line 448
    const p4, 0x7f0a9832

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p4, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 449
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p4

    invoke-virtual {p4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 450
    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 451
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 452
    invoke-static {p1, p2}, Lapp/patches/ui/JioPlayerUiV2Helper;->installSkipDrawable(Landroid/view/View;Z)V

    .line 453
    const p4, 0x7f0a9830

    invoke-virtual {p1, p4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    .line 454
    instance-of p4, p1, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;

    if-eqz p4, :cond_e

    .line 455
    check-cast p1, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;

    invoke-virtual {p1}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->playPulse()V

    .line 459
    :cond_e
    invoke-static {p0, p2, p3}, Lapp/patches/ui/JioPlayerUiV2Helper;->findBadge(Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object p0

    .line 460
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_10

    .line 461
    check-cast p0, Landroid/widget/TextView;

    .line 462
    invoke-virtual {p0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 463
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_f

    const-string p2, "+"

    goto :goto_6

    :cond_f
    const-string p2, "-"

    :goto_6
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget p2, Lapp/patches/ui/JioPlayerUiV2Helper;->sAccumSeconds:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 464
    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerUiV2Helper;->softenFont(Landroid/view/View;Z)V

    .line 465
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 466
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 469
    :cond_10
    sget-object p0, Lapp/patches/ui/JioPlayerUiV2Helper;->MAIN:Landroid/os/Handler;

    sget-object p1, Lapp/patches/ui/JioPlayerUiV2Helper;->HIDE_SKIP_RUNNABLE:Ljava/lang/Runnable;

    const-wide/16 p2, 0x352

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object p0, Lapp/patches/ui/JioPlayerUiV2Helper;->sLastPlayerRoot:Landroid/view/View;

    if-eqz p0, :cond_ret_trig_skip

    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V

    :cond_ret_trig_skip
    .line 470
    return-void
.end method

.method public static unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 3

    .line 193
    const/4 v0, 0x0

    .line 194
    :goto_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x8

    if-ge v0, v2, :cond_1

    .line 195
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 196
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    move v0, v1

    goto :goto_0

    .line 198
    :cond_1
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/app/Activity;

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method
