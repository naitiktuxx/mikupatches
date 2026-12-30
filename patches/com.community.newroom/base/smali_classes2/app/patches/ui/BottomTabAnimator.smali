.class public final Lapp/patches/ui/BottomTabAnimator;
.super Ljava/lang/Object;
.source "BottomTabAnimator.java"


# static fields
.field private static final DURATION_MS:J = 0xe6L

.field private static final IN_EASE:Landroid/view/animation/Interpolator;

.field private static final IN_SHIFT_DP:F = 14.0f

.field private static final OUT_EASE:Landroid/view/animation/Interpolator;

.field private static final OUT_SHIFT_DP:F = 10.0f

.field private static sActiveAnimator:Landroid/animation/ValueAnimator;

.field private static sActiveNewView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sActiveOldView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sGen:I

.field private static sPendingHideFrag:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private static sPendingLifecycleCb:Landroidx/fragment/app/FragmentManager$k;

.field private static sPendingPostRunnable:Ljava/lang/Runnable;

.field private static sPendingPostView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 29
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->OUT_EASE:Landroid/view/animation/Interpolator;

    .line 30
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v2, v2, v1, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->IN_EASE:Landroid/view/animation/Interpolator;

    .line 32
    const/4 v0, 0x0

    sput v0, Lapp/patches/ui/BottomTabAnimator;->sGen:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 25
    sget v0, Lapp/patches/ui/BottomTabAnimator;->sGen:I

    return v0
.end method

.method static synthetic access$100()Landroid/view/animation/Interpolator;
    .locals 1

    .line 25
    sget-object v0, Lapp/patches/ui/BottomTabAnimator;->OUT_EASE:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static synthetic access$1002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 25
    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sPendingPostView:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$1102(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 25
    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sPendingPostRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1200(ILandroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;FF)V
    .locals 0

    .line 25
    invoke-static/range {p0 .. p7}, Lapp/patches/ui/BottomTabAnimator;->startFadeThrough(ILandroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;FF)V

    return-void
.end method

.method static synthetic access$200()Landroid/view/animation/Interpolator;
    .locals 1

    .line 25
    sget-object v0, Lapp/patches/ui/BottomTabAnimator;->IN_EASE:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static synthetic access$302(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 25
    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sActiveAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$402(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 25
    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sActiveOldView:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$502(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 25
    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sActiveNewView:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 25
    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sPendingHideFrag:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$700(Landroid/view/View;)V
    .locals 0

    .line 25
    invoke-static {p0}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$800(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 25
    invoke-static {p0, p1, p2}, Lapp/patches/ui/BottomTabAnimator;->safeHide(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method static synthetic access$900(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentManager$k;)V
    .locals 0

    .line 25
    invoke-static {p0, p1}, Lapp/patches/ui/BottomTabAnimator;->unregisterPendingLifecycle(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentManager$k;)V

    return-void
.end method

.method private static clearPendingPost()V
    .locals 3

    .line 84
    sget-object v0, Lapp/patches/ui/BottomTabAnimator;->sPendingPostView:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lapp/patches/ui/BottomTabAnimator;->sPendingPostView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 85
    :goto_0
    sget-object v2, Lapp/patches/ui/BottomTabAnimator;->sPendingPostRunnable:Ljava/lang/Runnable;

    .line 86
    sput-object v1, Lapp/patches/ui/BottomTabAnimator;->sPendingPostView:Ljava/lang/ref/WeakReference;

    .line 87
    sput-object v1, Lapp/patches/ui/BottomTabAnimator;->sPendingPostRunnable:Ljava/lang/Runnable;

    .line 88
    if-eqz v0, :cond_1

    if-eqz v2, :cond_1

    .line 89
    :try_start_0
    invoke-virtual {v0, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 91
    :cond_1
    :goto_1
    return-void
.end method

.method private static finishPending(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 94
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/patches/ui/BottomTabAnimator;->unregisterPendingLifecycle(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentManager$k;)V

    .line 95
    invoke-static {}, Lapp/patches/ui/BottomTabAnimator;->clearPendingPost()V

    .line 97
    sget-object v1, Lapp/patches/ui/BottomTabAnimator;->sActiveAnimator:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_0

    .line 98
    :try_start_0
    sget-object v1, Lapp/patches/ui/BottomTabAnimator;->sActiveAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 99
    :goto_0
    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sActiveAnimator:Landroid/animation/ValueAnimator;

    .line 101
    :cond_0
    sget-object v1, Lapp/patches/ui/BottomTabAnimator;->sActiveOldView:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    sget-object v1, Lapp/patches/ui/BottomTabAnimator;->sActiveOldView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_1

    :cond_1
    move-object v1, v0

    .line 102
    :goto_1
    sget-object v2, Lapp/patches/ui/BottomTabAnimator;->sActiveNewView:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_2

    sget-object v2, Lapp/patches/ui/BottomTabAnimator;->sActiveNewView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    goto :goto_2

    :cond_2
    move-object v2, v0

    .line 103
    :goto_2
    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sActiveOldView:Ljava/lang/ref/WeakReference;

    .line 104
    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sActiveNewView:Ljava/lang/ref/WeakReference;

    .line 105
    invoke-static {v1}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    .line 106
    invoke-static {v2}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    .line 108
    sget-object v1, Lapp/patches/ui/BottomTabAnimator;->sPendingHideFrag:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_3

    sget-object v1, Lapp/patches/ui/BottomTabAnimator;->sPendingHideFrag:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    goto :goto_3

    :cond_3
    move-object v1, v0

    .line 109
    :goto_3
    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sPendingHideFrag:Ljava/lang/ref/WeakReference;

    .line 110
    if-eqz v1, :cond_4

    if-eq v1, p2, :cond_4

    if-eq v1, p3, :cond_4

    .line 111
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p2

    invoke-static {p2}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    .line 112
    invoke-static {p0, p1, v1}, Lapp/patches/ui/BottomTabAnimator;->safeHide(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V

    .line 114
    :cond_4
    return-void
.end method

.method private static resetView(Landroid/view/View;)V
    .locals 1

    .line 53
    if-nez p0, :cond_0

    return-void

    .line 54
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 55
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 56
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 57
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 58
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 59
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 60
    return-void
.end method

.method private static safeHide(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V
    .locals 1

    .line 63
    if-eqz p2, :cond_4

    if-nez p0, :cond_0

    goto :goto_1

    .line 64
    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    return-void

    .line 66
    :cond_2
    :try_start_0
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 67
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;

    move-result-object p0

    .line 68
    invoke-virtual {p0, p2}, Landroidx/fragment/app/w;->p(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 69
    invoke-virtual {p0}, Landroidx/fragment/app/w;->l()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 71
    :catchall_0
    move-exception p0

    :cond_3
    :goto_0
    nop

    .line 72
    return-void

    .line 63
    :cond_4
    :goto_1
    return-void
.end method

.method private static startFadeThrough(ILandroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;FF)V
    .locals 8

    .line 125
    sget v0, Lapp/patches/ui/BottomTabAnimator;->sGen:I

    if-eq p0, v0, :cond_0

    return-void

    .line 126
    :cond_0
    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p4, :cond_2

    if-nez p5, :cond_1

    goto :goto_0

    .line 136
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 137
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p4, v4}, Landroid/view/View;->setAlpha(F)V

    .line 138
    const/4 v4, 0x0

    invoke-virtual {p4, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 140
    invoke-virtual {p5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 141
    invoke-virtual {p5}, Landroid/view/View;->bringToFront()V

    .line 142
    invoke-virtual {p5, v4}, Landroid/view/View;->setAlpha(F)V

    .line 143
    invoke-virtual/range {p5 .. p6}, Landroid/view/View;->setTranslationX(F)V

    .line 145
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sPendingHideFrag:Ljava/lang/ref/WeakReference;

    .line 146
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sActiveOldView:Ljava/lang/ref/WeakReference;

    .line 147
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sActiveNewView:Ljava/lang/ref/WeakReference;

    .line 149
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v7

    .line 150
    const-wide/16 v4, 0xe6

    invoke-virtual {v7, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 151
    new-instance v0, Lapp/patches/ui/BottomTabAnimator$1;

    move v1, p0

    move-object v2, p4

    move-object v4, p5

    move v5, p6

    move v3, p7

    invoke-direct/range {v0 .. v5}, Lapp/patches/ui/BottomTabAnimator$1;-><init>(ILandroid/view/View;FLandroid/view/View;F)V

    invoke-virtual {v7, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 174
    new-instance v0, Lapp/patches/ui/BottomTabAnimator$2;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v3, p5

    invoke-direct/range {v0 .. v6}, Lapp/patches/ui/BottomTabAnimator$2;-><init>(ILandroid/view/View;Landroid/view/View;Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v7, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 187
    sput-object v7, Lapp/patches/ui/BottomTabAnimator;->sActiveAnimator:Landroid/animation/ValueAnimator;

    .line 188
    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->start()V

    .line 189
    return-void

    .line 127
    :cond_2
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sPendingHideFrag:Ljava/lang/ref/WeakReference;

    .line 128
    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sActiveOldView:Ljava/lang/ref/WeakReference;

    .line 129
    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sActiveNewView:Ljava/lang/ref/WeakReference;

    .line 130
    invoke-static {p4}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    .line 131
    invoke-static {p5}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    .line 132
    invoke-static/range {p1 .. p3}, Lapp/patches/ui/BottomTabAnimator;->safeHide(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V

    .line 133
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static switchTab(Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V
    .locals 10

    .line 197
    if-eqz p0, :cond_a

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 198
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    .line 199
    if-nez v1, :cond_1

    return-void

    .line 201
    :cond_1
    sget v0, Lapp/patches/ui/BottomTabAnimator;->sGen:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    sput v0, Lapp/patches/ui/BottomTabAnimator;->sGen:I

    .line 202
    invoke-static {v1, p0, p1, p2}, Lapp/patches/ui/BottomTabAnimator;->finishPending(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;)V

    .line 204
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v3

    .line 205
    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->tabIndex(Landroidx/fragment/app/Fragment;)I

    move-result v4

    .line 206
    invoke-static {p2}, Lapp/patches/ui/BottomTabAnimator;->tabIndex(Landroidx/fragment/app/Fragment;)I

    move-result v5

    .line 208
    nop

    .line 209
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v6

    const/4 v9, 0x0

    if-nez v6, :cond_2

    .line 210
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->isDestroyed()Z

    move-result v6

    if-nez v6, :cond_2

    if-eqz p1, :cond_2

    if-eq p1, p2, :cond_2

    .line 213
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v6

    if-eqz v6, :cond_2

    if-ltz v4, :cond_2

    if-ltz v5, :cond_2

    if-eq v4, v5, :cond_2

    .line 217
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    move v2, v9

    .line 219
    :goto_0
    if-nez v2, :cond_6

    .line 220
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;

    move-result-object p0

    .line 221
    if-eqz p1, :cond_3

    if-eq p1, p2, :cond_3

    .line 222
    invoke-virtual {p0, p1}, Landroidx/fragment/app/w;->p(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 224
    :cond_3
    if-nez v3, :cond_4

    .line 225
    invoke-virtual {p0, p4, p2, p3}, Landroidx/fragment/app/w;->c(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/w;

    .line 227
    :cond_4
    invoke-virtual {p0, p2}, Landroidx/fragment/app/w;->y(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 228
    invoke-virtual {p0}, Landroidx/fragment/app/w;->l()V

    .line 229
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    .line 230
    if-eqz p1, :cond_5

    if-eq p1, p2, :cond_5

    .line 231
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/BottomTabAnimator;->resetView(Landroid/view/View;)V

    .line 233
    :cond_5
    return-void

    .line 236
    :cond_6
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 237
    if-le v5, v4, :cond_7

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_7
    const/high16 v4, -0x40800000    # -1.0f

    .line 238
    :goto_1
    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v4

    mul-float v6, v5, v2

    .line 239
    neg-float v4, v4

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v4, v5

    mul-float v7, v4, v2

    .line 240
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v4

    .line 242
    if-eqz v3, :cond_8

    .line 243
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;

    move-result-object p3

    .line 244
    invoke-virtual {p3, p2}, Landroidx/fragment/app/w;->y(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 245
    invoke-virtual {p3}, Landroidx/fragment/app/w;->l()V

    .line 246
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v5

    .line 247
    move-object v2, p0

    move-object v3, p1

    invoke-static/range {v0 .. v7}, Lapp/patches/ui/BottomTabAnimator;->startFadeThrough(ILandroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;FF)V

    .line 248
    return-void

    .line 253
    :cond_8
    move-object v2, p0

    move-object v3, p1

    if-nez v4, :cond_9

    .line 254
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;

    move-result-object p0

    .line 255
    invoke-virtual {p0, v3}, Landroidx/fragment/app/w;->p(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 256
    invoke-virtual {p0, p4, p2, p3}, Landroidx/fragment/app/w;->c(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/w;

    .line 257
    invoke-virtual {p0, p2}, Landroidx/fragment/app/w;->y(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 258
    invoke-virtual {p0}, Landroidx/fragment/app/w;->l()V

    .line 259
    return-void

    .line 262
    :cond_9
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sPendingHideFrag:Ljava/lang/ref/WeakReference;

    .line 263
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sActiveOldView:Ljava/lang/ref/WeakReference;

    .line 265
    move-object v5, v1

    move v1, v0

    new-instance v0, Lapp/patches/ui/BottomTabAnimator$3;

    move v8, v7

    move v7, v6

    move-object v6, v3

    move-object v3, v2

    move-object v2, p2

    invoke-direct/range {v0 .. v8}, Lapp/patches/ui/BottomTabAnimator$3;-><init>(ILandroidx/fragment/app/Fragment;Landroidx/fragment/app/FragmentActivity;Landroid/view/View;Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;FF)V

    .line 306
    move-object v1, v5

    move-object v3, v6

    sput-object v0, Lapp/patches/ui/BottomTabAnimator;->sPendingLifecycleCb:Landroidx/fragment/app/FragmentManager$k;

    .line 308
    :try_start_0
    invoke-virtual {v1, v0, v9}, Landroidx/fragment/app/FragmentManager;->p1(Landroidx/fragment/app/FragmentManager$k;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 317
    nop

    .line 319
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;

    move-result-object p0

    .line 320
    invoke-virtual {p0, p4, v2, p3}, Landroidx/fragment/app/w;->c(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/w;

    .line 321
    invoke-virtual {p0, v2}, Landroidx/fragment/app/w;->y(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 322
    invoke-virtual {p0}, Landroidx/fragment/app/w;->l()V

    .line 323
    return-void

    .line 309
    :catchall_0
    move-exception v0

    .line 310
    const/4 p0, 0x0

    sput-object p0, Lapp/patches/ui/BottomTabAnimator;->sPendingLifecycleCb:Landroidx/fragment/app/FragmentManager$k;

    .line 311
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;

    move-result-object p0

    .line 312
    invoke-virtual {p0, v3}, Landroidx/fragment/app/w;->p(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 313
    invoke-virtual {p0, p4, v2, p3}, Landroidx/fragment/app/w;->c(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/w;

    .line 314
    invoke-virtual {p0, v2}, Landroidx/fragment/app/w;->y(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 315
    invoke-virtual {p0}, Landroidx/fragment/app/w;->l()V

    .line 316
    return-void

    .line 197
    :cond_a
    :goto_2
    return-void
.end method

.method private static tabIndex(Landroidx/fragment/app/Fragment;)I
    .locals 2

    .line 44
    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 45
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 46
    const-string v1, "HomeFragment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 47
    :cond_1
    const-string v1, "Download"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    return p0

    .line 48
    :cond_2
    const-string v1, "MeFragment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "UserCenter"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    .line 49
    :cond_3
    return v0

    .line 48
    :cond_4
    :goto_0
    const/4 p0, 0x2

    return p0
.end method

.method private static unregisterPendingLifecycle(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentManager$k;)V
    .locals 1

    .line 75
    sget-object v0, Lapp/patches/ui/BottomTabAnimator;->sPendingLifecycleCb:Landroidx/fragment/app/FragmentManager$k;

    .line 76
    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    if-eq v0, p1, :cond_0

    goto :goto_1

    .line 77
    :cond_0
    const/4 p1, 0x0

    sput-object p1, Lapp/patches/ui/BottomTabAnimator;->sPendingLifecycleCb:Landroidx/fragment/app/FragmentManager$k;

    .line 78
    if-eqz p0, :cond_1

    .line 79
    :try_start_0
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->N1(Landroidx/fragment/app/FragmentManager$k;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 81
    :cond_1
    :goto_0
    return-void

    .line 76
    :cond_2
    :goto_1
    return-void
.end method
