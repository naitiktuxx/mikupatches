.class public final Lapp/patches/ui/MeUiHelper;
.super Ljava/lang/Object;
.source "MeUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/MeUiHelper$WatchlistAdapter;,
        Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;
    }
.end annotation


# static fields
.field private static final BG_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final CARD_BG_DARK:I = -0xedede8

.field private static final CARD_BG_OLED:I = -0x1000000

.field private static final COLOR_DOT_RED:I = -0xd2c6

.field private static final COLOR_TEXT_PRIMARY:I = -0xa0a09

.field private static final COLOR_TEXT_SECONDARY:I = -0x65655a

.field private static final DEFAULT_DARK_CANVAS:I = -0xf4f4f1

.field private static final KEY_BLUR_RADIUS:I = 0x5f4d4b35

.field private static final KEY_BOUNCE_ATTACHED:I = 0x5f4d4b31

.field private static final KEY_CAROUSEL_ATTACHED:I = 0x5f4d4b33

.field private static final KEY_CW_BANNER_TAG:I = 0x5f4d4b38

.field private static final KEY_CW_FOOTER_VIEW:I = 0x5f4d4b36

.field private static final KEY_ME_LM_LOCKED:I = 0x5f4d4b37

.field private static final KEY_WATCHLIST_ADAPTER:I = 0x5f4d4b34

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final OFFICIAL_WEBSITE_URL:Ljava/lang/String; = "https://naitiktuxx.github.io/mikupatches/"

.field private static final PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

.field private static final PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

.field private static final TAG:Ljava/lang/String; = "MikuMe"

.field private static sActiveActivityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static sActiveMeRootRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sBlurReflectionDone:Z

.field private static sCreateBlurEffectMethod:Ljava/lang/reflect/Method;

.field private static sSetRenderEffectMethod:Ljava/lang/reflect/Method;

.field private static final sWatchlistCache:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sWatchlistFetching:Z

.field private static volatile sWatchlistLastFetchMs:J

.field private static final sCwFallbackCovers:Ljava/util/Map;

.field private static final sCwMergedSiblings:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 85
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/MeUiHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    .line 86
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3ff33333    # 1.9f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/MeUiHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    .line 87
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MeUiHelper;->BG_EXEC:Ljava/util/concurrent/ExecutorService;

    .line 88
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/MeUiHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/patches/ui/MeUiHelper;->sWatchlistCache:Ljava/util/List;

    .line 91
    const-wide/16 v0, 0x0

    sput-wide v0, Lapp/patches/ui/MeUiHelper;->sWatchlistLastFetchMs:J

    .line 92
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/MeUiHelper;->sWatchlistFetching:Z

    .line 98
    sput-boolean v0, Lapp/patches/ui/MeUiHelper;->sBlurReflectionDone:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MeUiHelper;->sCwFallbackCovers:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MeUiHelper;->sCwMergedSiblings:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;I)I
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;)V
    .locals 0

    .line 66
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->openSettingsScreen(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1000(Ljava/lang/Object;Ljava/lang/String;J)J
    .locals 0

    .line 66
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$1100()Ljava/lang/String;
    .locals 1

    .line 66
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->resolveUserId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .locals 1

    .line 66
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->resolveHost()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1300(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1402(Z)Z
    .locals 0

    .line 66
    sput-boolean p0, Lapp/patches/ui/MeUiHelper;->sWatchlistFetching:Z

    return p0
.end method

.method static synthetic access$1502(J)J
    .locals 0

    .line 66
    sput-wide p0, Lapp/patches/ui/MeUiHelper;->sWatchlistLastFetchMs:J

    return-wide p0
.end method

.method static synthetic access$1600()Ljava/util/List;
    .locals 1

    .line 66
    sget-object v0, Lapp/patches/ui/MeUiHelper;->sWatchlistCache:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1700(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 66
    invoke-static {p0, p1, p2}, Lapp/patches/ui/MeUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Landroid/view/View;)V
    .locals 0

    .line 66
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->clearViewBlur(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1900(Landroid/view/View;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->styleWlViewAllCard(Landroid/view/View;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroidx/recyclerview/widget/RecyclerView;Z)I
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->applyCarouselVisuals(Landroidx/recyclerview/widget/RecyclerView;Z)I

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Landroid/content/Context;)Z
    .locals 0

    .line 66
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 66
    invoke-static {p0, p1, p2}, Lapp/patches/ui/MeUiHelper;->makeInsetBorderOverlay(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->invokeInteger(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 66
    invoke-static/range {p0 .. p5}, Lapp/patches/ui/MeUiHelper;->loadHighResPoster(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method static synthetic access$2400(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->openMovieDetail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2500(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/view/View;
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->findNearestAnchorChild(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;II)I
    .locals 0

    .line 66
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->getChildSignedAnchorDx(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;II)I

    move-result p0

    return p0
.end method

.method static synthetic access$2700(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 66
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->snapNearestAnchorOnIdle(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method static synthetic access$2800()Landroid/view/animation/DecelerateInterpolator;
    .locals 1

    .line 66
    sget-object v0, Lapp/patches/ui/MeUiHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    return-object v0
.end method

.method static synthetic access$2900()Landroid/view/animation/OvershootInterpolator;
    .locals 1

    .line 66
    sget-object v0, Lapp/patches/ui/MeUiHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-object v0
.end method

.method static synthetic access$300(Landroid/view/View;Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0

    .line 66
    invoke-static {p0, p1, p2}, Lapp/patches/ui/MeUiHelper;->removeContinueWatchingCard(Landroid/view/View;Ljava/lang/Object;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->deletePlayBeanFromDbSync(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;I)Ljava/util/List;
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->queryTopContinueWatchingSync(Landroid/content/Context;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 66
    invoke-static {p0, p1, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Z)V
    .locals 0

    .line 66
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->syncContinueWatchingFooter(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Z)V

    return-void
.end method

.method static synthetic access$900()Landroid/os/Handler;
    .locals 1

    .line 66
    sget-object v0, Lapp/patches/ui/MeUiHelper;->MAIN_HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method private static applyCarouselVisuals(Landroidx/recyclerview/widget/RecyclerView;Z)I
    .locals 14

    .line 1953
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v0

    .line 1954
    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 1955
    return v1

    .line 1957
    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    .line 1958
    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    goto :goto_0

    :cond_1
    move v2, v3

    .line 1959
    :goto_0
    nop

    .line 1960
    nop

    .line 1961
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result v4

    .line 1963
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    goto :goto_1

    :cond_2
    const/high16 v5, 0x40400000    # 3.0f

    .line 1964
    :goto_1
    const/high16 v6, 0x41580000    # 13.5f

    mul-float/2addr v5, v6

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v6, 0x42380000    # 46.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1966
    const v6, 0x7fffffff

    :goto_2
    if-ge v3, v0, :cond_a

    .line 1967
    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 1968
    if-eqz v7, :cond_9

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v8

    if-gtz v8, :cond_3

    .line 1969
    goto/16 :goto_5

    .line 1971
    :cond_3
    invoke-virtual {p0, v7}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v8

    .line 1972
    invoke-static {p0, v7, v8, v2}, Lapp/patches/ui/MeUiHelper;->getChildSignedAnchorDx(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;II)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    .line 1973
    if-ge v9, v6, :cond_4

    .line 1974
    nop

    .line 1975
    move v1, v8

    move v6, v9

    .line 1977
    :cond_4
    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v4, :cond_5

    .line 1978
    invoke-virtual {v7, v8}, Landroid/view/View;->setScaleX(F)V

    .line 1979
    invoke-virtual {v7, v8}, Landroid/view/View;->setScaleY(F)V

    .line 1980
    invoke-virtual {v7, v8}, Landroid/view/View;->setAlpha(F)V

    .line 1981
    invoke-static {v7}, Lapp/patches/ui/MeUiHelper;->clearViewBlur(Landroid/view/View;)V

    .line 1982
    goto :goto_5

    .line 1984
    :cond_5
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v10

    int-to-float v10, v10

    const v11, 0x3f59999a    # 0.85f

    mul-float/2addr v10, v11

    .line 1985
    const/4 v11, 0x0

    cmpl-float v12, v10, v11

    if-lez v12, :cond_6

    int-to-float v9, v9

    div-float/2addr v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    goto :goto_3

    :cond_6
    move v9, v11

    .line 1986
    :goto_3
    const v10, 0x3d3851ec    # 0.045f

    mul-float/2addr v10, v9

    sub-float v10, v8, v10

    .line 1987
    const v12, 0x3e6147ae    # 0.22f

    mul-float/2addr v12, v9

    sub-float/2addr v8, v12

    .line 1989
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v12, v13

    invoke-virtual {v7, v12}, Landroid/view/View;->setPivotX(F)V

    .line 1990
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v13

    invoke-virtual {v7, v12}, Landroid/view/View;->setPivotY(F)V

    .line 1991
    invoke-virtual {v7, v10}, Landroid/view/View;->setScaleX(F)V

    .line 1992
    invoke-virtual {v7, v10}, Landroid/view/View;->setScaleY(F)V

    .line 1993
    invoke-virtual {v7, v8}, Landroid/view/View;->setAlpha(F)V

    .line 1995
    if-eqz p1, :cond_9

    .line 1996
    const v8, 0x3df5c28f    # 0.12f

    cmpg-float v10, v9, v8

    if-gez v10, :cond_7

    move v8, v11

    goto :goto_4

    :cond_7
    sub-float/2addr v9, v8

    const v8, 0x3f6147ae    # 0.88f

    div-float/2addr v9, v8

    mul-float/2addr v9, v5

    invoke-static {v5, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 1997
    :goto_4
    invoke-static {v7}, Lapp/patches/ui/MeUiHelper;->resolveBlurTarget(Landroid/view/View;)Landroid/view/View;

    move-result-object v9

    .line 1998
    if-eq v9, v7, :cond_8

    .line 1999
    invoke-static {v7, v11}, Lapp/patches/ui/MeUiHelper;->applySingleViewBlur(Landroid/view/View;F)V

    .line 2001
    :cond_8
    invoke-static {v9, v8}, Lapp/patches/ui/MeUiHelper;->applySingleViewBlur(Landroid/view/View;F)V

    .line 1966
    :cond_9
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 2004
    :cond_a
    return v1
.end method

.method private static applyGrayscaleLogo(Landroid/widget/ImageView;F)V
    .locals 2

    .line 2098
    if-nez p0, :cond_0

    .line 2099
    return-void

    .line 2101
    :cond_0
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 2102
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 2103
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 2104
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 2105
    return-void
.end method

.method private static applyOledSurface(Landroid/content/Context;Landroid/view/View;Landroid/app/Activity;)V
    .locals 7

    .line 2451
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_0
    const v0, -0xf4f4f1

    .line 2452
    :goto_0
    nop

    .line 2454
    const/4 v1, 0x0

    :try_start_0
    const-string v2, "app.patches.ui.OledModeHelper"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 2455
    const-string v3, "resolveBgColor"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v1

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v5, 0x0

    invoke-virtual {v3, v5, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2456
    instance-of v3, p0, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    .line 2457
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2459
    :cond_1
    const-string p0, "applySurface"

    new-array v3, v4, [Ljava/lang/Class;

    const-class v6, Landroid/view/View;

    aput-object v6, v3, v1

    invoke-virtual {v2, p0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 2460
    if-eqz p1, :cond_2

    .line 2461
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2462
    move v1, v4

    .line 2464
    :cond_2
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 2465
    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 2466
    if-eqz v2, :cond_3

    .line 2467
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2469
    :cond_3
    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2472
    :cond_4
    goto :goto_1

    .line 2471
    :catchall_0
    move-exception p0

    .line 2473
    :goto_1
    if-nez v1, :cond_5

    if-eqz p1, :cond_5

    .line 2474
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2476
    :cond_5
    return-void
.end method

.method private static applySingleViewBlur(Landroid/view/View;F)V
    .locals 4

    .line 2058
    if-eqz p0, :cond_6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    goto/16 :goto_4

    .line 2061
    :cond_0
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->ensureBlurMethods()V

    .line 2062
    sget-object v0, Lapp/patches/ui/MeUiHelper;->sCreateBlurEffectMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_5

    sget-object v0, Lapp/patches/ui/MeUiHelper;->sSetRenderEffectMethod:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    goto :goto_3

    .line 2065
    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p1, v0

    const/4 v1, 0x0

    if-gez v0, :cond_2

    move p1, v1

    goto :goto_0

    :cond_2
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    .line 2066
    :goto_0
    const v0, 0x5f4d4b35

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    .line 2067
    instance-of v3, v2, Ljava/lang/Float;

    if-eqz v3, :cond_3

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_3

    .line 2068
    return-void

    .line 2070
    :cond_3
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2072
    cmpg-float v0, p1, v1

    const/4 v1, 0x0

    if-gtz v0, :cond_4

    .line 2073
    :try_start_0
    sget-object p1, Lapp/patches/ui/MeUiHelper;->sSetRenderEffectMethod:Ljava/lang/reflect/Method;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 2075
    :cond_4
    sget-object v0, Lapp/patches/ui/MeUiHelper;->sCreateBlurEffectMethod:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    filled-new-array {v2, p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 2076
    sget-object v0, Lapp/patches/ui/MeUiHelper;->sSetRenderEffectMethod:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2079
    :goto_1
    goto :goto_2

    .line 2078
    :catchall_0
    move-exception p0

    .line 2080
    :goto_2
    return-void

    .line 2063
    :cond_5
    :goto_3
    return-void

    .line 2059
    :cond_6
    :goto_4
    return-void
.end method

.method public static attachInwardPress(Landroid/view/View;FZ)V
    .locals 3

    .line 2209
    if-nez p0, :cond_0

    .line 2210
    return-void

    .line 2212
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4b31

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2213
    return-void

    .line 2215
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2216
    new-instance v0, Lapp/patches/ui/MeUiHelper$21;

    invoke-direct {v0, p2, p1}, Lapp/patches/ui/MeUiHelper$21;-><init>(ZF)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2253
    return-void
.end method

.method private static attachStartSnapCarousel(Landroidx/recyclerview/widget/RecyclerView;Z)V
    .locals 3

    .line 1827
    if-eqz p0, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4b33

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1830
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setTag(ILjava/lang/Object;)V

    .line 1833
    new-instance v0, Lapp/patches/ui/MeUiHelper$19;

    invoke-direct {v0, p0}, Lapp/patches/ui/MeUiHelper$19;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setOnFlingListener(Landroidx/recyclerview/widget/RecyclerView$p;)V

    .line 1877
    new-instance v0, Lapp/patches/ui/MeUiHelper$20;

    invoke-direct {v0, p1}, Lapp/patches/ui/MeUiHelper$20;-><init>(Z)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V

    .line 1899
    return-void

    .line 1828
    :cond_1
    :goto_0
    return-void
.end method

.method private static awaitSuspend(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1183
    const-string v0, "kotlin.coroutines.Continuation"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1184
    const-string v1, "kotlin.coroutines.EmptyCoroutineContext"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1185
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1186
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1187
    new-array v5, v4, [Ljava/lang/Object;

    .line 1189
    nop

    .line 1190
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Class;

    const/4 v8, 0x0

    aput-object v0, v7, v8

    new-instance v0, Lapp/patches/ui/MeUiHelper$13;

    invoke-direct {v0, v1, v5, v3}, Lapp/patches/ui/MeUiHelper$13;-><init>(Ljava/lang/Object;[Ljava/lang/Object;Ljava/util/concurrent/CountDownLatch;)V

    .line 1189
    invoke-static {v6, v7, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    .line 1209
    array-length v1, p2

    sub-int/2addr v1, v4

    aput-object v0, p2, v1

    .line 1210
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1212
    nop

    .line 1214
    :try_start_0
    const-string p1, "kotlin.coroutines.intrinsics.CoroutineSingletons"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 1215
    const-string p2, "COROUTINE_SUSPENDED"

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1217
    goto :goto_0

    .line 1216
    :catchall_0
    move-exception p1

    move-object p1, v2

    .line 1219
    :goto_0
    if-eqz p1, :cond_1

    if-ne p0, p1, :cond_1

    .line 1220
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, p3, p4, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 1221
    aget-object p0, v5, v8

    .line 1222
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Result$Failure"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1223
    return-object v2

    .line 1225
    :cond_0
    return-object p0

    .line 1227
    :cond_1
    return-object p0
.end method

.method public static bindContinueWatchingCard(Landroid/view/View;Ljava/lang/Object;II)V
    .locals 22

    .line 766
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p2

    move/from16 v3, p3

    if-eqz v1, :cond_26

    if-nez v2, :cond_0

    goto/16 :goto_13

    .line 769
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 770
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result v13

    .line 771
    invoke-static {v4}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v14

    .line 773
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    .line 774
    iget v6, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 775
    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 776
    int-to-float v5, v5

    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/16 v7, 0x122

    invoke-static {v4, v7}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0x163

    invoke-static {v4, v8}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v5, v7, v8}, Lapp/patches/ui/MeUiHelper;->clamp(III)I

    move-result v8

    .line 777
    const/16 v5, 0x20

    const/4 v15, 0x1

    if-gt v3, v15, :cond_1

    invoke-static {v4, v5}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    goto :goto_0

    :cond_1
    const/16 v7, 0x38

    invoke-static {v4, v7}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    :goto_0
    sub-int v7, v6, v7

    .line 778
    const/16 v9, 0xf0

    invoke-static {v4, v9}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    if-ge v7, v9, :cond_2

    .line 779
    invoke-static {v4, v5}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    sub-int v7, v6, v5

    .line 782
    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 783
    instance-of v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v11, 0x0

    if-eqz v6, :cond_5

    .line 784
    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 785
    iput v7, v5, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 786
    iput v8, v5, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 787
    if-le v3, v15, :cond_4

    if-ltz v0, :cond_3

    sub-int/2addr v3, v15

    if-ne v0, v3, :cond_3

    goto :goto_1

    :cond_3
    const/16 v0, 0xc

    invoke-static {v4, v0}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    goto :goto_2

    :cond_4
    :goto_1
    move v0, v11

    .line 788
    :goto_2
    invoke-virtual {v5, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 789
    invoke-virtual {v1, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 790
    :cond_5
    if-eqz v5, :cond_6

    .line 791
    iput v7, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 792
    iput v8, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 793
    invoke-virtual {v1, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 790
    :cond_6
    :goto_3
    nop

    .line 796
    :goto_4
    const-string v0, "cardCore"

    invoke-static {v1, v4, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 797
    const/4 v9, -0x1

    if-eqz v0, :cond_9

    .line 798
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 799
    if-eqz v3, :cond_7

    .line 800
    iput v9, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 801
    iput v9, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 802
    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 805
    :cond_7
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "setCardBackgroundColor"

    new-array v6, v15, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v6, v11

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 806
    if-eqz v14, :cond_8

    const/high16 v5, -0x1000000

    goto :goto_5

    :cond_8
    const v5, -0xedede8

    :goto_5
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 808
    goto :goto_6

    .line 807
    :catchall_0
    move-exception v0

    .line 811
    :cond_9
    :goto_6
    const-string v0, "miku_cw_border"

    invoke-static {v1, v4, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 812
    if-eqz v0, :cond_b

    .line 813
    if-eqz v14, :cond_a

    const v3, 0x4cffffff    # 1.3421772E8f

    goto :goto_7

    :cond_a
    const v3, 0x40ffffff    # 7.9999995f

    :goto_7
    const/16 v5, 0x12

    invoke-static {v4, v5, v3}, Lapp/patches/ui/MeUiHelper;->makeInsetBorderOverlay(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 817
    :cond_b
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 818
    invoke-virtual {v1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 819
    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 820
    invoke-static {v1}, Lapp/patches/ui/MeUiHelper;->clearViewBlur(Landroid/view/View;)V

    .line 822
    const-string v0, "getTitle"

    invoke-static {v2, v0}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 823
    const-string v3, "getCoverUrl"

    invoke-static {v2, v3}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 824
    const-string v3, "getThumbnail"

    invoke-static {v2, v3}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 825
    const-string v3, "getSubjectType"

    invoke-static {v2, v3}, Lapp/patches/ui/MeUiHelper;->invokeInteger(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    .line 826
    const-string v3, "getProgress"

    const-wide/16 v9, 0x0

    invoke-static {v2, v3, v9, v10}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v16

    .line 827
    const-string v3, "getTotalDuration"

    invoke-static {v2, v3, v9, v10}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v18

    .line 828
    const-string v3, "getEp"

    invoke-static {v2, v3, v11}, Lapp/patches/ui/MeUiHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v3

    .line 829
    move-wide/from16 v20, v9

    const-string v9, "getSe"

    invoke-static {v2, v9, v11}, Lapp/patches/ui/MeUiHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v9

    .line 831
    const-string v10, "ivCore"

    invoke-static {v1, v4, v10}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    .line 832
    instance-of v15, v10, Landroid/widget/ImageView;

    if-eqz v15, :cond_c

    .line 833
    check-cast v10, Landroid/widget/ImageView;

    invoke-static {v2, v5}, Lapp/patches/ui/MeUiHelper;->resolveCardCover(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v6}, Lapp/patches/ui/MeUiHelper;->resolveCardThumb(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move v15, v3

    move-object v3, v4

    move-object v4, v10

    invoke-static/range {v3 .. v8}, Lapp/patches/ui/MeUiHelper;->loadHighResPoster(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_8

    .line 832
    :cond_c
    move v15, v3

    move-object v3, v4

    .line 836
    :goto_8
    const-string v4, "tvTitle"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 837
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_e

    .line 838
    check-cast v4, Landroid/widget/TextView;

    .line 839
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_d

    .line 840
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 842
    :cond_d
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 845
    :cond_e
    nop

    .line 846
    cmp-long v0, v18, v20

    const/16 v4, 0x64

    if-lez v0, :cond_f

    cmp-long v0, v16, v20

    if-lez v0, :cond_f

    .line 847
    const-wide/16 v5, 0x64

    mul-long v5, v5, v16

    div-long v5, v5, v18

    long-to-int v0, v5

    const/4 v5, 0x2

    invoke-static {v0, v5, v4}, Lapp/patches/ui/MeUiHelper;->clamp(III)I

    move-result v0

    goto :goto_9

    .line 848
    :cond_f
    cmp-long v0, v16, v20

    if-lez v0, :cond_10

    .line 849
    const/16 v0, 0x19

    goto :goto_9

    .line 848
    :cond_10
    move v0, v11

    .line 852
    :goto_9
    const-string v5, "progressBar"

    invoke-static {v1, v3, v5}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 853
    instance-of v6, v5, Landroid/widget/ProgressBar;

    if-eqz v6, :cond_11

    .line 854
    check-cast v5, Landroid/widget/ProgressBar;

    invoke-virtual {v5, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 855
    invoke-virtual {v5, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 858
    :cond_11
    const-string v4, "miku_cw_badge_left"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 859
    instance-of v5, v4, Landroid/widget/TextView;

    const/16 v6, 0x8

    if-eqz v5, :cond_17

    .line 860
    check-cast v4, Landroid/widget/TextView;

    .line 862
    if-lez v15, :cond_12

    .line 863
    invoke-static {v15, v9, v12}, Lapp/patches/ui/MeUiHelper;->formatEpisodeLabel(IILjava/lang/Integer;)Ljava/lang/String;

    move-result-object v5

    goto :goto_a

    .line 864
    :cond_12
    if-eqz v12, :cond_14

    .line 865
    if-eqz v13, :cond_13

    const-string v5, "\u092b\u093c\u093f\u0932\u094d\u092e"

    goto :goto_a

    :cond_13
    const-string v5, "Movie"

    goto :goto_a

    .line 867
    :cond_14
    if-eqz v13, :cond_15

    const-string v5, "\u0935\u0940\u0921\u093f\u092f\u094b"

    goto :goto_a

    :cond_15
    const-string v5, "Video"

    .line 869
    :goto_a
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_16

    .line 870
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 871
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_b

    .line 873
    :cond_16
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 877
    :cond_17
    :goto_b
    const-string v4, "miku_cw_badge_right"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 878
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_1b

    .line 879
    check-cast v4, Landroid/widget/TextView;

    .line 880
    move v5, v9

    move v9, v0

    move v0, v5

    move v10, v13

    move-wide/from16 v5, v16

    move-wide/from16 v7, v18

    invoke-static/range {v5 .. v10}, Lapp/patches/ui/MeUiHelper;->formatRemainingBadge(JJIZ)Ljava/lang/String;

    move-result-object v13

    .line 881
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    if-nez v17, :cond_1a

    .line 882
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 883
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 884
    nop

    .line 885
    if-eqz v14, :cond_18

    const/high16 v13, -0x28000000

    goto :goto_c

    :cond_18
    const v13, -0x47ebebe6

    .line 886
    :goto_c
    if-eqz v14, :cond_19

    const v17, 0x2cffffff

    goto :goto_d

    :cond_19
    const v17, 0x26ffffff

    :goto_d
    move/from16 v11, v17

    .line 887
    move-wide/from16 p2, v5

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    .line 884
    const/16 v5, 0x3e7

    invoke-static {v13, v11, v6, v5}, Lapp/patches/ui/MeUiHelper;->makePillDrawable(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x8

    goto :goto_e

    .line 890
    :cond_1a
    move-wide/from16 p2, v5

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_e

    .line 878
    :cond_1b
    move/from16 p2, v9

    move v9, v0

    move/from16 v0, p2

    move v5, v6

    move v10, v13

    move-wide/from16 p2, v16

    move-wide/from16 v7, v18

    .line 894
    :goto_e
    const-string v4, "miku_cw_meta"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 895
    instance-of v6, v4, Landroid/widget/TextView;

    if-eqz v6, :cond_1d

    .line 896
    check-cast v4, Landroid/widget/TextView;

    .line 897
    move v6, v0

    move v0, v5

    move v13, v10

    move v5, v15

    const/4 v15, 0x0

    move-wide v10, v7

    move-object v7, v12

    move v12, v9

    move-wide/from16 v8, p2

    invoke-static/range {v5 .. v13}, Lapp/patches/ui/MeUiHelper;->formatMetaLine(IILjava/lang/Integer;JJIZ)Ljava/lang/String;

    move-result-object v5

    .line 898
    move v9, v12

    move v10, v13

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1c

    .line 899
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 900
    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_f

    .line 902
    :cond_1c
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_f

    .line 895
    :cond_1d
    const/4 v15, 0x0

    .line 906
    :goto_f
    const-string v0, "ivCornerMark"

    invoke-static {v1, v3, v0}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 908
    const-string v0, "miku_cw_play_btn"

    invoke-static {v1, v3, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 909
    const-string v4, "miku_cw_play_text"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 910
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_21

    .line 911
    check-cast v4, Landroid/widget/TextView;

    .line 912
    const/16 v5, 0x63

    if-lt v9, v5, :cond_1f

    .line 913
    if-eqz v10, :cond_1e

    const-string v5, "\u092b\u093f\u0930 \u0938\u0947 \u0926\u0947\u0916\u0947\u0902"

    goto :goto_10

    :cond_1e
    const-string v5, "Watch Again"

    goto :goto_10

    .line 914
    :cond_1f
    if-eqz v10, :cond_20

    const-string v5, "\u091c\u093e\u0930\u0940 \u0930\u0916\u0947\u0902"

    goto :goto_10

    :cond_20
    const-string v5, "Continue"

    .line 912
    :goto_10
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 916
    :cond_21
    if-eqz v0, :cond_22

    .line 917
    new-instance v4, Lapp/patches/ui/MeUiHelper$8;

    invoke-direct {v4, v1}, Lapp/patches/ui/MeUiHelper$8;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 923
    const v4, 0x3f733333    # 0.95f

    const/4 v5, 0x1

    invoke-static {v0, v4, v5}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 926
    :cond_22
    const-string v0, "miku_cw_remove_btn"

    invoke-static {v1, v3, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 927
    if-eqz v0, :cond_25

    .line 928
    invoke-virtual {v0, v15}, Landroid/view/View;->setVisibility(I)V

    .line 929
    nop

    .line 931
    if-eqz v14, :cond_23

    const/high16 v4, -0x34000000    # -3.3554432E7f

    goto :goto_11

    :cond_23
    const v4, 0x28ffffff

    .line 932
    :goto_11
    if-eqz v14, :cond_24

    const v5, 0x30ffffff

    goto :goto_12

    :cond_24
    const v5, 0x34ffffff

    .line 929
    :goto_12
    invoke-static {v3, v4, v5}, Lapp/patches/ui/MeUiHelper;->makeCircleGlassRipple(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 933
    new-instance v4, Lapp/patches/ui/MeUiHelper$9;

    invoke-direct {v4, v1, v2, v3}, Lapp/patches/ui/MeUiHelper$9;-><init>(Landroid/view/View;Ljava/lang/Object;Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 939
    const v2, 0x3f6147ae    # 0.88f

    const/4 v5, 0x1

    invoke-static {v0, v2, v5}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 942
    :cond_25
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 943
    return-void

    .line 767
    :cond_26
    :goto_13
    return-void
.end method

.method private static bindInlineWatchlistSection(Landroid/view/View;Landroid/view/View;Ljava/lang/String;Landroid/content/Context;)V
    .locals 5

    .line 1366
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result v0

    .line 1368
    const-string v1, "miku_wl_title"

    invoke-static {p1, p3, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1369
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 1370
    check-cast v1, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const-string v2, "\u092e\u0947\u0930\u0940 \u0938\u0942\u091a\u0940"

    goto :goto_0

    :cond_0
    const-string v2, "Watchlist"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1373
    :cond_1
    const-string v1, "miku_wl_all_pill"

    invoke-static {p1, p3, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1374
    const-string v2, "miku_wl_all_text"

    invoke-static {p1, p3, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1375
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_3

    .line 1376
    check-cast v2, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const-string v3, "\u0938\u092d\u0940"

    goto :goto_1

    :cond_2
    const-string v3, "All"

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1378
    :cond_3
    if-eqz v1, :cond_4

    .line 1379
    invoke-static {v1, p3}, Lapp/patches/ui/MeUiHelper;->styleHeaderPill(Landroid/view/View;Landroid/content/Context;)V

    .line 1380
    const v2, 0x3f6b851f    # 0.92f

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 1381
    new-instance v2, Lapp/patches/ui/MeUiHelper$15;

    invoke-direct {v2, p0}, Lapp/patches/ui/MeUiHelper$15;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1389
    :cond_4
    const-string v1, "miku_wl_rv"

    invoke-static {p1, p3, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1390
    const-string v2, "miku_wl_empty_text"

    invoke-static {p1, p3, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 1391
    instance-of v2, p1, Landroid/widget/TextView;

    if-eqz v2, :cond_6

    .line 1392
    invoke-static {p3}, Lapp/patches/ui/MeUiHelper;->makeInsetRowDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1393
    move-object v2, p1

    check-cast v2, Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 1394
    const-string v0, "\u0905\u092a\u0928\u0940 \u092a\u0942\u0930\u0940 \u0935\u0949\u091a\u0932\u093f\u0938\u094d\u091f \u0926\u0947\u0916\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0938\u092d\u0940 \u092a\u0930 \u091f\u0948\u092a \u0915\u0930\u0947\u0902"

    goto :goto_2

    .line 1395
    :cond_5
    const-string v0, "Tap All to open your Watchlist"

    .line 1393
    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1396
    new-instance v0, Lapp/patches/ui/MeUiHelper$16;

    invoke-direct {v0, p0}, Lapp/patches/ui/MeUiHelper$16;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1404
    :cond_6
    instance-of v0, v1, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_7

    .line 1405
    return-void

    .line 1407
    :cond_7
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    .line 1410
    const v0, 0x5f4d4b34

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    .line 1411
    instance-of v3, v2, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;

    const/4 v4, 0x0

    if-eqz v3, :cond_8

    .line 1412
    check-cast v2, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;

    goto :goto_3

    .line 1414
    :cond_8
    new-instance v2, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;

    invoke-direct {v2, p3}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;-><init>(Landroid/content/Context;)V

    .line 1415
    invoke-virtual {v1, v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setTag(ILjava/lang/Object;)V

    .line 1416
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v0, p3, v4, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V

    .line 1417
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1418
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    .line 1419
    const/16 v0, 0x10

    invoke-static {p3, v0}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p3

    .line 1420
    invoke-virtual {v1, p3, v4, p3, v4}, Landroidx/recyclerview/widget/RecyclerView;->setPadding(IIII)V

    .line 1421
    const/4 p3, 0x2

    invoke-virtual {v1, p3}, Landroidx/recyclerview/widget/RecyclerView;->setOverScrollMode(I)V

    .line 1422
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    .line 1424
    :goto_3
    invoke-virtual {v2, p0, p2}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->setSectionMeta(Landroid/view/View;Ljava/lang/String;)V

    .line 1426
    sget-object p2, Lapp/patches/ui/MeUiHelper;->sWatchlistCache:Ljava/util/List;

    monitor-enter p2

    .line 1427
    :try_start_0
    sget-object p3, Lapp/patches/ui/MeUiHelper;->sWatchlistCache:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    const/16 v0, 0x8

    if-nez p3, :cond_9

    .line 1428
    sget-object p3, Lapp/patches/ui/MeUiHelper;->sWatchlistCache:Ljava/util/List;

    invoke-virtual {v2, p3}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->setItems(Ljava/util/List;)V

    .line 1429
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1430
    if-eqz p1, :cond_a

    .line 1431
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 1434
    :cond_9
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1435
    if-eqz p1, :cond_a

    .line 1436
    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1439
    :cond_a
    :goto_4
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1441
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 1442
    sget-boolean v0, Lapp/patches/ui/MeUiHelper;->sWatchlistFetching:Z

    if-nez v0, :cond_c

    sget-wide v3, Lapp/patches/ui/MeUiHelper;->sWatchlistLastFetchMs:J

    sub-long/2addr p2, v3

    const-wide/16 v3, 0x2ee0

    cmp-long p2, p2, v3

    if-gtz p2, :cond_b

    sget-object p2, Lapp/patches/ui/MeUiHelper;->sWatchlistCache:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_c

    .line 1443
    :cond_b
    invoke-static {p0, v2, v1, p1}, Lapp/patches/ui/MeUiHelper;->fetchWatchlistAsync(Landroid/view/View;Lapp/patches/ui/MeUiHelper$WatchlistAdapter;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V

    .line 1445
    :cond_c
    return-void

    .line 1439
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static clamp(III)I
    .locals 0

    .line 2605
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static clearViewBlur(Landroid/view/View;)V
    .locals 2

    .line 2083
    if-nez p0, :cond_0

    .line 2084
    return-void

    .line 2086
    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->applySingleViewBlur(Landroid/view/View;F)V

    .line 2087
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->resolveBlurTarget(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 2088
    if-eqz v1, :cond_1

    if-eq v1, p0, :cond_1

    .line 2089
    invoke-static {v1, v0}, Lapp/patches/ui/MeUiHelper;->applySingleViewBlur(Landroid/view/View;F)V

    .line 2091
    :cond_1
    return-void
.end method

.method private static clearWatchlistVisuals(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 4

    .line 2008
    if-nez p0, :cond_0

    .line 2009
    return-void

    .line 2011
    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v0

    .line 2012
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 2013
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 2014
    if-nez v2, :cond_1

    .line 2015
    goto :goto_1

    .line 2017
    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleX(F)V

    .line 2018
    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleY(F)V

    .line 2019
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 2020
    invoke-static {v2}, Lapp/patches/ui/MeUiHelper;->clearViewBlur(Landroid/view/View;)V

    .line 2012
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2022
    :cond_2
    return-void
.end method

.method private static deletePlayBeanFromDbSync(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->deletePlayBeanSingleSync(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->deleteMergedSiblingsFromDbSync(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method private static deletePlayBeanSingleSync(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 12

    .line 1097
    const-string v0, "p"

    const-string v1, "MikuMe"

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 1101
    :cond_0
    :try_start_0
    const-string v2, "com.transsion.baselib.db.AppDatabase"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 1102
    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1103
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "b"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 1104
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1105
    if-nez p0, :cond_1

    .line 1106
    return-void

    .line 1108
    :cond_1
    const-string v2, "kotlin.coroutines.Continuation"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 1109
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    .line 1110
    const-string v5, "com.transsion.baselib.db.video.VideoDetailPlayBean"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide/16 v7, 0x320

    const/4 v10, 0x2

    if-eqz v5, :cond_2

    .line 1111
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "D1"

    new-array v5, v9, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v9, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1112
    if-eqz p0, :cond_3

    .line 1113
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "h"

    new-array v5, v10, [Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    aput-object v10, v5, v9

    aput-object v2, v5, v6

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1114
    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1, v7, v8}, Lapp/patches/ui/MeUiHelper;->awaitSuspend(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1115
    const-string p0, "Deleted VideoDetailPlayBean from DB"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1117
    :cond_2
    const-string v5, "com.transsion.baselib.db.video.UGCVideoDetailPlayBean"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1118
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "C1"

    new-array v11, v9, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v9, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1119
    if-eqz p0, :cond_4

    .line 1120
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    new-array v5, v10, [Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    aput-object v10, v5, v9

    aput-object v2, v5, v6

    invoke-virtual {v4, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1121
    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1, v7, v8}, Lapp/patches/ui/MeUiHelper;->awaitSuspend(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1122
    const-string p0, "Deleted UGCVideoDetailPlayBean from DB"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1117
    :cond_3
    :goto_0
    nop

    .line 1127
    :cond_4
    :goto_1
    goto :goto_2

    .line 1125
    :catchall_0
    move-exception p0

    .line 1126
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DB deletePlayBeanFromDb failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1128
    :goto_2
    return-void

    .line 1098
    :cond_5
    :goto_3
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 2597
    if-nez p0, :cond_0

    .line 2598
    mul-int/lit8 p1, p1, 0x3

    return p1

    .line 2600
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 2601
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static ensureBlurMethods()V
    .locals 7

    .line 2037
    sget-boolean v0, Lapp/patches/ui/MeUiHelper;->sBlurReflectionDone:Z

    if-eqz v0, :cond_0

    .line 2038
    return-void

    .line 2040
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/ui/MeUiHelper;->sBlurReflectionDone:Z

    .line 2041
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-ge v1, v2, :cond_1

    .line 2042
    return-void

    .line 2045
    :cond_1
    :try_start_0
    const-string v1, "android.graphics.RenderEffect"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 2046
    const-string v2, "createBlurEffect"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v0

    const-class v4, Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x2

    aput-object v4, v3, v6

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lapp/patches/ui/MeUiHelper;->sCreateBlurEffectMethod:Ljava/lang/reflect/Method;

    .line 2048
    const-class v2, Landroid/view/View;

    const-string v3, "setRenderEffect"

    new-array v0, v0, [Ljava/lang/Class;

    aput-object v1, v0, v5

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MeUiHelper;->sSetRenderEffectMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2050
    goto :goto_0

    .line 2049
    :catchall_0
    move-exception v0

    .line 2051
    :goto_0
    return-void
.end method

.method private static fetchWatchlistAsync(Landroid/view/View;Lapp/patches/ui/MeUiHelper$WatchlistAdapter;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V
    .locals 2

    .line 1452
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/ui/MeUiHelper;->sWatchlistFetching:Z

    .line 1453
    sget-object v0, Lapp/patches/ui/MeUiHelper;->BG_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/patches/ui/MeUiHelper$17;

    invoke-direct {v1, p1, p2, p3, p0}, Lapp/patches/ui/MeUiHelper$17;-><init>(Lapp/patches/ui/MeUiHelper$WatchlistAdapter;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/view/View;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1542
    return-void
.end method

.method private static findNearestAnchorChild(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/view/View;
    .locals 5

    .line 1910
    nop

    .line 1911
    nop

    .line 1912
    const/4 v0, 0x0

    const v1, 0x7fffffff

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 1913
    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1914
    if-nez v3, :cond_0

    .line 1915
    goto :goto_1

    .line 1917
    :cond_0
    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v4

    .line 1918
    invoke-static {p0, v3, v4, p1}, Lapp/patches/ui/MeUiHelper;->getChildSignedAnchorDx(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 1919
    if-ge v4, v1, :cond_1

    .line 1920
    nop

    .line 1921
    move-object v0, v3

    move v1, v4

    .line 1912
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1924
    :cond_2
    return-object v0
.end method

.method private static findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 2500
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 2503
    :cond_0
    const-string v1, "id"

    invoke-static {p1, p2, v1}, Lapp/patches/ui/MeUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 2504
    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_1
    return-object v0

    .line 2501
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static formatEpisodeLabel(IILjava/lang/Integer;)Ljava/lang/String;
    .locals 6

    .line 2379
    :try_start_0
    const-string v0, "ak.i"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2380
    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2381
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "b"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/Integer;

    const/4 v5, 0x2

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2382
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, v0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 2383
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2384
    check-cast p2, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p2

    .line 2387
    :cond_0
    goto :goto_0

    .line 2386
    :catchall_0
    move-exception p2

    .line 2388
    :goto_0
    if-lez p1, :cond_1

    if-lez p0, :cond_1

    .line 2389
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "S"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u2022 E"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2391
    :cond_1
    if-lez p0, :cond_2

    .line 2392
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "E"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2394
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method private static formatMetaLine(IILjava/lang/Integer;JJIZ)Ljava/lang/String;
    .locals 1

    .line 2428
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2429
    if-lez p0, :cond_0

    .line 2430
    invoke-static {p0, p1, p2}, Lapp/patches/ui/MeUiHelper;->formatEpisodeLabel(IILjava/lang/Integer;)Ljava/lang/String;

    move-result-object p0

    .line 2431
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2432
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2435
    :cond_0
    const-wide/16 p0, 0x0

    cmp-long p2, p5, p0

    if-lez p2, :cond_3

    cmp-long p0, p3, p0

    if-lez p0, :cond_3

    .line 2436
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_1

    .line 2437
    const-string p0, "  \u2022  "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2439
    :cond_1
    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p8, :cond_2

    const-string p1, "% \u0926\u0947\u0916\u093e \u0917\u092f\u093e"

    goto :goto_0

    :cond_2
    const-string p1, "% watched"

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2440
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_5

    if-lez p7, :cond_5

    .line 2441
    if-eqz p8, :cond_4

    const-string p0, "\u091c\u093e\u0930\u0940 \u0930\u0916\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0924\u0948\u092f\u093e\u0930"

    goto :goto_1

    :cond_4
    const-string p0, "Ready to resume"

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2443
    :cond_5
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formatRemainingBadge(JJIZ)Ljava/lang/String;
    .locals 6

    .line 2398
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_7

    cmp-long v2, p0, v0

    if-ltz v2, :cond_7

    .line 2399
    sub-long/2addr p2, p0

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 2400
    const-wide/32 p2, 0xea60

    cmp-long p2, p0, p2

    if-gtz p2, :cond_1

    const/16 p2, 0x5f

    if-lt p4, p2, :cond_1

    .line 2401
    if-eqz p5, :cond_0

    const-string p0, "\u092a\u0942\u0930\u093e \u0926\u0947\u0916\u093e"

    goto :goto_0

    :cond_0
    const-string p0, "Finished"

    :goto_0
    return-object p0

    .line 2403
    :cond_1
    long-to-double p0, p0

    const-wide p2, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    const-wide/16 p2, 0x1

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 2404
    const-wide/16 p2, 0x3c

    cmp-long p4, p0, p2

    const-string v2, " \u092e\u093f \u0936\u0947\u0937"

    const-string v3, "m left"

    if-ltz p4, :cond_5

    .line 2405
    div-long v4, p0, p2

    .line 2406
    rem-long/2addr p0, p2

    .line 2407
    if-eqz p5, :cond_3

    .line 2408
    cmp-long p2, p0, v0

    if-lez p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u0918\u0902 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0918\u0902\u091f\u0947 \u0936\u0947\u0937"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2410
    :cond_3
    cmp-long p2, p0, v0

    if-lez p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "h "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "h left"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2412
    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    if-eqz p5, :cond_6

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_3

    :cond_6
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2414
    :cond_7
    if-lez p4, :cond_9

    .line 2415
    new-instance p0, Ljava/lang/StringBuilder;

    if-eqz p5, :cond_8

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "% \u0926\u0947\u0916\u093e \u0917\u092f\u093e"

    goto :goto_4

    :cond_8
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "% watched"

    :goto_4
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2417
    :cond_9
    const-string p0, ""

    return-object p0
.end method

.method private static getChildSignedAnchorDx(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;II)I
    .locals 1

    .line 1902
    const/4 v0, 0x2

    if-lt p3, v0, :cond_0

    add-int/lit8 p3, p3, -0x1

    if-ne p2, p3, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I

    move-result p2

    if-lez p2, :cond_0

    .line 1903
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingEnd()I

    move-result p0

    sub-int/2addr p2, p0

    .line 1904
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p0

    sub-int/2addr p0, p2

    return p0

    .line 1906
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingStart()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method private static getStatusBarHeightPx(Landroid/content/Context;)I
    .locals 4

    .line 2585
    if-nez p0, :cond_0

    .line 2586
    const/4 p0, 0x0

    return p0

    .line 2588
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 2589
    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 2590
    if-lez v1, :cond_1

    .line 2591
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 2593
    :cond_1
    const/16 v0, 0x18

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static hasDeniedPermission(Landroid/content/Context;)Z
    .locals 8

    .line 127
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 128
    return v0

    .line 131
    :cond_0
    :try_start_0
    const-string v1, "app.patches.ui.PermissionsHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 132
    const-string v2, "getGrantedCoreCount"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v0

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 133
    const-string v4, "getTotalCoreCount"

    new-array v6, v3, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v0

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v5, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 134
    instance-of v1, v2, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    instance-of v1, p0, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    .line 135
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 136
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    if-lez p0, :cond_1

    if-ge v1, p0, :cond_1

    move v0, v3

    :cond_1
    return v0

    .line 140
    :cond_2
    goto :goto_0

    .line 139
    :catchall_0
    move-exception p0

    .line 141
    :goto_0
    return v0
.end method

.method private static hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 2508
    invoke-static {p0, p1, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 2509
    if-eqz p0, :cond_0

    .line 2510
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 2512
    :cond_0
    return-void
.end method

.method private static invalidateBlurView(Landroid/view/View;)V
    .locals 2

    .line 2479
    if-nez p0, :cond_0

    .line 2480
    return-void

    .line 2482
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2483
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 2484
    return-void

    .line 2486
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 2487
    check-cast p0, Landroid/view/ViewGroup;

    .line 2488
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 2489
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/MeUiHelper;->invalidateBlurView(Landroid/view/View;)V

    .line 2488
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2492
    :cond_2
    return-void
.end method

.method private static invokeInt(Ljava/lang/Object;Ljava/lang/String;I)I
    .locals 3

    .line 2536
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2537
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    .line 2538
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 2541
    :cond_0
    goto :goto_0

    .line 2540
    :catchall_0
    move-exception p0

    .line 2542
    :goto_0
    return p2
.end method

.method private static invokeInteger(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 3

    .line 2547
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2548
    instance-of p1, p0, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    .line 2549
    check-cast p0, Ljava/lang/Integer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2552
    :cond_0
    goto :goto_0

    .line 2551
    :catchall_0
    move-exception p0

    .line 2553
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J
    .locals 3

    .line 2525
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2526
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    .line 2527
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    .line 2530
    :cond_0
    goto :goto_0

    .line 2529
    :catchall_0
    move-exception p0

    .line 2531
    :goto_0
    return-wide p2
.end method

.method private static invokeNavigatorX(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2320
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 2321
    const-string v1, "bg.c"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 2322
    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v3, 0x1

    const-class v4, Landroid/content/Context;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object v1, v2, v3

    const/4 v1, 0x3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v1

    const/4 v1, 0x4

    const-class v4, Ljava/lang/Object;

    aput-object v4, v2, v1

    const-string v1, "x"

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2323
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    filled-new-array {p0, p1, v2, v1, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2324
    return-void
.end method

.method private static invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2516
    const/4 v0, 0x0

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

    .line 2517
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    .line 2518
    :catchall_0
    move-exception p0

    .line 2519
    return-object v0
.end method

.method public static isHindi()Z
    .locals 2

    .line 105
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

    .line 106
    :catchall_0
    move-exception v0

    .line 107
    const/4 v0, 0x0

    return v0
.end method

.method private static isOledEnabled(Landroid/content/Context;)Z
    .locals 5

    .line 112
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 113
    return v0

    .line 116
    :cond_0
    :try_start_0
    const-string v1, "app.patches.ui.OledModeHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 117
    const-string v2, "isEnabled"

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

    .line 118
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    .line 119
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 122
    :cond_1
    goto :goto_0

    .line 121
    :catchall_0
    move-exception p0

    .line 123
    :goto_0
    return v0
.end method

.method public static isUpdateAvailable(Landroid/content/Context;)Z
    .locals 5

    .line 145
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 146
    return v0

    .line 149
    :cond_0
    :try_start_0
    const-string v1, "app.patches.ui.MikuUpdateHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 150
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

    .line 151
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    .line 152
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 155
    :cond_1
    goto :goto_0

    .line 154
    :catchall_0
    move-exception p0

    .line 156
    :goto_0
    return v0
.end method

.method private static loadHighResPoster(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 10

    if-eqz p0, :cond_d

    if-nez p1, :cond_0

    goto/16 :goto_7

    :cond_0
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, ""

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v0

    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v1, v2

    move-object v2, v0

    :cond_4
    const v3, 0x5f4d4b38

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {p1, v3, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0xebebe8

    invoke-direct {v0, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "|"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v6, :cond_6

    if-eqz v7, :cond_6

    instance-of v6, v7, Landroid/graphics/drawable/ColorDrawable;

    if-nez v6, :cond_6

    return-void

    :cond_6
    instance-of v6, v7, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v6, :cond_7

    move-object v7, v4

    :cond_7
    :try_start_0
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "http"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_c

    const-string v8, "data:image"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_2

    :cond_8
    move-object v6, v1

    const-string v8, "file://"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    const/4 v8, 0x7

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_9
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/bumptech/glide/RequestManager;->load(Ljava/io/File;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-static {v0, v7}, Lapp/patches/ui/MeUiHelper;->configureCleanGlideBuilder(Lcom/bumptech/glide/RequestBuilder;Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    invoke-static {v1, v4}, Lapp/patches/ui/MeUiHelper;->configureCleanGlideBuilder(Lcom/bumptech/glide/RequestBuilder;Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->error(Lcom/bumptech/glide/RequestBuilder;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    :cond_b
    invoke-virtual {p1, v3, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    return-void

    :cond_a
    sget-object v6, Lcom/transsnet/downloader/viewmodel/a0;->a:Lcom/transsnet/downloader/viewmodel/a0;

    invoke-virtual {v6, v1}, Lcom/transsnet/downloader/viewmodel/a0;->d(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_e

    invoke-virtual {p1, v3, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    :cond_e
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f

    move-object p2, v2

    move-object p3, v0

    invoke-static/range {p0 .. p5}, Lapp/patches/ui/MeUiHelper;->loadHighResPoster(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;II)V

    return-void

    :cond_f
    invoke-virtual {p1, v3, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v1, -0xebebe8

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_c
    :goto_2
    invoke-static {v1, p4}, Lapp/patches/ui/MeUiHelper;->buildWidthOssUrl(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-static {v0, v7}, Lapp/patches/ui/MeUiHelper;->configureCleanGlideBuilder(Lcom/bumptech/glide/RequestBuilder;Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v6

    move-object v7, v4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-static {v0, v4}, Lapp/patches/ui/MeUiHelper;->configureCleanGlideBuilder(Lcom/bumptech/glide/RequestBuilder;Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v7

    :cond_10
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-static {v0, v4}, Lapp/patches/ui/MeUiHelper;->configureCleanGlideBuilder(Lcom/bumptech/glide/RequestBuilder;Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    if-eqz v7, :cond_11

    invoke-virtual {v0, v7}, Lcom/bumptech/glide/RequestBuilder;->error(Lcom/bumptech/glide/RequestBuilder;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    :cond_11
    invoke-virtual {v6, v0}, Lcom/bumptech/glide/RequestBuilder;->error(Lcom/bumptech/glide/RequestBuilder;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v6

    goto :goto_3

    :cond_12
    if-eqz v7, :cond_13

    invoke-virtual {v6, v7}, Lcom/bumptech/glide/RequestBuilder;->error(Lcom/bumptech/glide/RequestBuilder;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v6

    :cond_13
    :goto_3
    invoke-virtual {p1, v3, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {v6, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    :cond_d
    :goto_7
    return-void
.end method

.method private static makeCircleGlassRipple(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 2177
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2178
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2179
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2180
    invoke-static {p0, v1}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2181
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2182
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2183
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2184
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const p2, 0x33ffffff

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-direct {p1, p2, v0, p0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private static makeInsetBorderOverlay(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;
    .locals 8

    .line 2154
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2155
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2156
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2157
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2158
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p1, 0x40400000    # 3.0f

    .line 2159
    :goto_0
    const/high16 v2, 0x3fa00000    # 1.25f

    mul-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v2, 0x3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 2160
    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2161
    new-instance v2, Landroid/graphics/drawable/LayerDrawable;

    const/4 p1, 0x1

    new-array p2, p1, [Landroid/graphics/drawable/Drawable;

    aput-object v0, p2, v1

    invoke-direct {v2, p2}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 2162
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 2163
    const/4 v3, 0x0

    move v5, v4

    move v6, v4

    move v7, v4

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 2164
    return-object v2
.end method

.method private static makeInsetRowDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 13

    .line 2135
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 2136
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2137
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2138
    const/16 v3, 0xe

    invoke-static {p0, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2139
    if-eqz v0, :cond_0

    const/high16 v4, -0x1000000

    goto :goto_0

    :cond_0
    const v4, -0xedede8

    :goto_0
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2140
    const/4 v4, 0x1

    invoke-static {p0, v4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x2

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-eqz v0, :cond_1

    const v0, 0x2cffffff

    goto :goto_1

    :cond_1
    const v0, 0x22ffffff

    :goto_1
    invoke-virtual {v1, v5, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2142
    new-instance v7, Landroid/graphics/drawable/LayerDrawable;

    new-array v0, v4, [Landroid/graphics/drawable/Drawable;

    aput-object v1, v0, v2

    invoke-direct {v7, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 2143
    invoke-static {p0, v4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 2144
    const/4 v8, 0x0

    move v10, v9

    move v11, v9

    move v12, v9

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 2146
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2147
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2148
    invoke-static {p0, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2149
    const/4 p0, -0x1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2150
    new-instance p0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x20ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-direct {p0, v1, v7, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method private static makeOfficialWebsiteDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 13

    .line 2116
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 2117
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2118
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2119
    const/16 v3, 0xe

    invoke-static {p0, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2120
    if-eqz v0, :cond_0

    const v4, -0xf5f5f3

    goto :goto_0

    :cond_0
    const v4, -0xebebe4

    :goto_0
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2121
    const/4 v4, 0x1

    invoke-static {p0, v4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x2

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-eqz v0, :cond_1

    const v0, 0x2cffffff

    goto :goto_1

    :cond_1
    const v0, 0x24ffffff

    :goto_1
    invoke-virtual {v1, v5, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2123
    new-instance v7, Landroid/graphics/drawable/LayerDrawable;

    new-array v0, v4, [Landroid/graphics/drawable/Drawable;

    aput-object v1, v0, v2

    invoke-direct {v7, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 2124
    invoke-static {p0, v4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 2125
    const/4 v8, 0x0

    move v10, v9

    move v11, v9

    move v12, v9

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 2127
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2128
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2129
    invoke-static {p0, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2130
    const/4 p0, -0x1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2131
    new-instance p0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x1cffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-direct {p0, v1, v7, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method private static makePillDrawable(IIII)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 2168
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2169
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2170
    const/16 v1, 0x3e7

    if-lt p3, v1, :cond_0

    const p3, 0x4479c000    # 999.0f

    goto :goto_0

    :cond_0
    int-to-float p3, p3

    :goto_0
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2171
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2172
    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2173
    return-object v0
.end method

.method private static makeRedDotDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 2108
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2109
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2110
    const v1, -0xd2c6

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2111
    const/4 v1, 0x2

    invoke-static {p0, v1}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2112
    return-object v0
.end method

.method public static onMeTabSelected(Landroid/app/Activity;)V
    .locals 1

    .line 171
    if-nez p0, :cond_0

    .line 172
    return-void

    .line 174
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/MeUiHelper;->sActiveActivityRef:Ljava/lang/ref/WeakReference;

    .line 175
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->syncActivityDockDotFromWindow(Landroid/app/Activity;)V

    .line 176
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->triggerUpdateCheck(Landroid/content/Context;Z)V

    .line 177
    return-void
.end method

.method public static onUpdateCheckFinished(Landroid/content/Context;)V
    .locals 1

    .line 180
    if-nez p0, :cond_0

    .line 181
    return-void

    .line 183
    :cond_0
    sget-object v0, Lapp/patches/ui/MeUiHelper;->sActiveMeRootRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 184
    sget-object v0, Lapp/patches/ui/MeUiHelper;->sActiveMeRootRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 185
    if-eqz v0, :cond_1

    .line 186
    invoke-static {v0, p0}, Lapp/patches/ui/MeUiHelper;->syncSettingsRedDot(Landroid/view/View;Landroid/content/Context;)V

    .line 189
    :cond_1
    sget-object p0, Lapp/patches/ui/MeUiHelper;->sActiveActivityRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_2

    .line 190
    sget-object p0, Lapp/patches/ui/MeUiHelper;->sActiveActivityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    .line 191
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 192
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->syncActivityDockDotFromWindow(Landroid/app/Activity;)V

    .line 195
    :cond_2
    return-void
.end method

.method private static openMovieDetail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 10

    .line 2298
    const-string v0, "K"

    const-class v1, Ljava/lang/String;

    if-eqz p0, :cond_4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    .line 2302
    :cond_0
    :try_start_0
    const-string v2, "com.therouter.TheRouter"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 2303
    const-string v3, "c"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "/movie/detail"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2304
    if-eqz v2, :cond_3

    .line 2305
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_0

    :cond_1
    move p2, v4

    .line 2306
    :goto_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 2307
    const-string v5, "F"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Class;

    aput-object v1, v8, v6

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v4

    invoke-virtual {v3, v5, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const-string v8, "subject_type"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v8, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v5, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 2308
    new-array v2, v7, [Ljava/lang/Class;

    aput-object v1, v2, v6

    aput-object v1, v2, v4

    invoke-virtual {v3, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v5, "id"

    filled-new-array {v5, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 2309
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 2310
    new-array p2, v7, [Ljava/lang/Class;

    aput-object v1, p2, v6

    aput-object v1, p2, v4

    invoke-virtual {v3, v0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    const-string v2, "ops"

    filled-new-array {v2, p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 2312
    :cond_2
    new-array p2, v7, [Ljava/lang/Class;

    aput-object v1, p2, v6

    aput-object v1, p2, v4

    invoke-virtual {v3, v0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    const-string p3, "module_name"

    const-string v0, "profiledetail"

    filled-new-array {p3, v0}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 2313
    invoke-static {p1, p0}, Lapp/patches/ui/MeUiHelper;->invokeNavigatorX(Ljava/lang/Object;Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2316
    :cond_3
    goto :goto_1

    .line 2315
    :catchall_0
    move-exception p0

    .line 2317
    :goto_1
    return-void

    .line 2299
    :cond_4
    :goto_2
    return-void
.end method

.method public static openOfficialWebsite(Landroid/content/Context;)V
    .locals 3

    .line 2256
    if-nez p0, :cond_0

    .line 2257
    return-void

    .line 2260
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://naitiktuxx.github.io/mikupatches/"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2261
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 2262
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2264
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2266
    goto :goto_0

    .line 2265
    :catchall_0
    move-exception p0

    .line 2267
    :goto_0
    return-void
.end method

.method private static openSettingsScreen(Landroid/content/Context;)V
    .locals 5

    .line 2270
    if-nez p0, :cond_0

    .line 2271
    return-void

    .line 2274
    :cond_0
    :try_start_0
    const-string v0, "com.therouter.TheRouter"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2275
    const-string v1, "c"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "/profile/setting"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2276
    if-eqz v0, :cond_1

    .line 2277
    invoke-static {v0, p0}, Lapp/patches/ui/MeUiHelper;->invokeNavigatorX(Ljava/lang/Object;Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2278
    return-void

    .line 2281
    :cond_1
    goto :goto_0

    .line 2280
    :catchall_0
    move-exception v0

    .line 2283
    :goto_0
    :try_start_1
    const-string v0, "com.transsion.usercenter.setting.SettingActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2284
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2285
    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_2

    .line 2286
    const/high16 v0, 0x10000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2288
    :cond_2
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2290
    goto :goto_1

    .line 2289
    :catchall_1
    move-exception p0

    .line 2291
    :goto_1
    return-void
.end method

.method private static playBeanKey(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    .line 1081
    if-nez p0, :cond_0

    .line 1082
    const-string p0, ""

    return-object p0

    .line 1084
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1085
    const-string v1, "getSubjectId"

    invoke-static {p0, v1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1086
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1087
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":s:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1089
    :cond_1
    const-string v1, "getId"

    invoke-static {p0, v1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1090
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1091
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":i:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1093
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":t:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "getTimeStamp"

    const-wide/16 v2, 0x0

    invoke-static {p0, v1, v2, v3}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static queryTopContinueWatchingSync(Landroid/content/Context;I)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1132
    if-nez p0, :cond_0

    .line 1133
    return-object v0

    .line 1136
    :cond_0
    :try_start_0
    const-string v1, "com.transsion.baselib.db.AppDatabase"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1137
    const-string v2, "p"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1138
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "b"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1139
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v3, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1140
    if-nez p0, :cond_1

    .line 1141
    return-object v0

    .line 1143
    :cond_1
    const-string v1, "kotlin.coroutines.Continuation"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1145
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "D1"

    new-array v6, v8, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v8, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1146
    const-wide/16 v6, 0x320

    const/4 v4, 0x2

    const/4 v9, 0x3

    const-string v10, "d"

    if-eqz v3, :cond_2

    .line 1147
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    new-array v12, v9, [Ljava/lang/Class;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v13, v12, v8

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v13, v12, v5

    aput-object v1, v12, v4

    invoke-virtual {v11, v10, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    .line 1148
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v12, v13, v2}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v3, v11, v12, v6, v7}, Lapp/patches/ui/MeUiHelper;->awaitSuspend(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 1149
    instance-of v11, v3, Ljava/util/List;

    if-eqz v11, :cond_2

    .line 1150
    check-cast v3, Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1154
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v11, "C1"

    new-array v12, v8, [Ljava/lang/Class;

    invoke-virtual {v3, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v11, v8, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1155
    if-eqz p0, :cond_3

    .line 1156
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v9, v9, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v9, v8

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v9, v5

    aput-object v1, v9, v4

    invoke-virtual {v3, v10, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1157
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v1, v2, v6, v7}, Lapp/patches/ui/MeUiHelper;->awaitSuspend(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1158
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_3

    .line 1159
    check-cast p0, Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1163
    :cond_3
    new-instance p0, Lapp/patches/ui/MeUiHelper$12;

    invoke-direct {p0}, Lapp/patches/ui/MeUiHelper$12;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-static {v0}, Lapp/patches/ui/MeUiHelper;->dedupeContinueWatchingList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 1172
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, p1, :cond_4

    .line 1173
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0, v8, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 1177
    :cond_4
    goto :goto_0

    .line 1175
    :catchall_0
    move-exception p0

    .line 1176
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryTopContinueWatchingSync failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MikuMe"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1178
    :goto_0
    return-object v0
.end method

.method private static refreshChildListColors(Landroid/view/View;Landroid/content/Context;)V
    .locals 4

    .line 459
    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    .line 460
    return-void

    .line 462
    :cond_0
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    .line 463
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_a

    .line 464
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 465
    if-nez v1, :cond_1

    .line 466
    goto/16 :goto_1

    .line 468
    :cond_1
    const-string v2, "miku_cw_all_pill"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 469
    if-eqz v2, :cond_2

    .line 470
    invoke-static {v2, p1}, Lapp/patches/ui/MeUiHelper;->styleHeaderPill(Landroid/view/View;Landroid/content/Context;)V

    .line 472
    :cond_2
    const-string v2, "miku_wl_all_pill"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 473
    if-eqz v2, :cond_3

    .line 474
    invoke-static {v2, p1}, Lapp/patches/ui/MeUiHelper;->styleHeaderPill(Landroid/view/View;Landroid/content/Context;)V

    .line 476
    :cond_3
    const-string v2, "miku_wl_empty_text"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 477
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_4

    .line 478
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->makeInsetRowDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 480
    :cond_4
    const-string v2, "miku_cw_all_card_root"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 481
    const/4 v3, 0x0

    if-eqz v2, :cond_5

    .line 482
    invoke-static {v2, p1, v3}, Lapp/patches/ui/MeUiHelper;->styleCwViewAllFooter(Landroid/view/View;Landroid/content/Context;Landroid/view/View;)V

    .line 484
    :cond_5
    const-string v2, "miku_wl_all_root"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 485
    if-eqz v2, :cond_6

    .line 486
    invoke-static {v2, p1, v3, v3}, Lapp/patches/ui/MeUiHelper;->styleWlViewAllCard(Landroid/view/View;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    .line 488
    :cond_6
    const-string v2, "bgView"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 489
    const-string v3, "miku_row_container"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 490
    if-eqz v2, :cond_7

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_7

    .line 491
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->makeOfficialWebsiteDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 493
    :cond_7
    const-string v2, "historyRv"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 494
    instance-of v3, v2, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_8

    .line 495
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lapp/patches/ui/MeUiHelper;->applyCarouselVisuals(Landroidx/recyclerview/widget/RecyclerView;Z)I

    .line 497
    :cond_8
    const-string v2, "miku_wl_rv"

    invoke-static {v1, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 498
    instance-of v2, v1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_9

    .line 499
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v1}, Lapp/patches/ui/MeUiHelper;->clearWatchlistVisuals(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 463
    :cond_9
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 502
    :cond_a
    return-void
.end method

.method private static removeContinueWatchingCard(Landroid/view/View;Ljava/lang/Object;Landroid/content/Context;)V
    .locals 10

    .line 946
    nop

    .line 947
    nop

    .line 949
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 950
    instance-of v2, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_3

    .line 951
    move-object v2, v0

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 952
    nop

    .line 953
    :try_start_1
    invoke-virtual {v2, p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p0

    .line 954
    if-ltz p0, :cond_2

    .line 955
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 956
    nop

    .line 957
    if-eqz v3, :cond_4

    .line 958
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "getData"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 959
    instance-of v4, v0, Ljava/util/List;

    if-eqz v4, :cond_4

    .line 960
    check-cast v0, Ljava/util/List;

    .line 961
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge p0, v4, :cond_0

    .line 962
    invoke-interface {v0, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 963
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v6, "notifyItemRemoved"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 964
    new-instance p0, Lapp/patches/ui/MeUiHelper$10;

    invoke-direct {p0, v2}, Lapp/patches/ui/MeUiHelper$10;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    const-wide/16 v6, 0x104

    invoke-virtual {v2, p0, v6, v7}, Landroidx/recyclerview/widget/RecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 983
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 984
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    if-eqz p0, :cond_1

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object p0, v1

    .line 985
    :goto_0
    invoke-static {p0, v2, p2, v5}, Lapp/patches/ui/MeUiHelper;->syncContinueWatchingFooter(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Z)V

    .line 986
    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 987
    if-eqz p0, :cond_4

    .line 988
    const-string v0, "miku_cw_all_pill"

    invoke-static {p0, p2, v0}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 989
    const-string v0, "miku_cw_empty_card"

    invoke-static {p0, p2, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 990
    if-eqz p0, :cond_4

    .line 991
    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 999
    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_2

    .line 954
    :cond_2
    move-object v3, v1

    goto :goto_1

    .line 999
    :catchall_1
    move-exception v0

    move-object p0, v0

    move-object v3, v1

    goto :goto_2

    .line 950
    :cond_3
    move-object v2, v1

    move-object v3, v2

    .line 1001
    :cond_4
    :goto_1
    move-object v8, v2

    move-object v9, v3

    goto :goto_3

    .line 999
    :catchall_2
    move-exception v0

    move-object p0, v0

    move-object v2, v1

    move-object v3, v2

    .line 1000
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "UI remove CW failed: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MikuMe"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v8, v2

    move-object v9, v3

    .line 1003
    :goto_3
    nop

    .line 1004
    nop

    .line 1005
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :cond_5
    move-object v5, v1

    .line 1008
    sget-object p0, Lapp/patches/ui/MeUiHelper;->BG_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lapp/patches/ui/MeUiHelper$11;

    move-object v7, p1

    move-object v6, p2

    invoke-direct/range {v4 .. v9}, Lapp/patches/ui/MeUiHelper$11;-><init>(Landroid/content/Context;Landroid/content/Context;Ljava/lang/Object;Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/Object;)V

    invoke-interface {p0, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1078
    return-void
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 2578
    if-nez p0, :cond_0

    .line 2579
    const/4 p0, 0x0

    return p0

    .line 2581
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static resolveBlurTarget(Landroid/view/View;)Landroid/view/View;
    .locals 2

    .line 2025
    if-nez p0, :cond_0

    .line 2026
    const/4 p0, 0x0

    return-object p0

    .line 2028
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 2029
    const-string v1, "cardCore"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 2030
    if-nez v1, :cond_1

    .line 2031
    const-string v1, "miku_cw_all_card_core"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 2033
    :cond_1
    if-eqz v1, :cond_2

    move-object p0, v1

    :cond_2
    return-object p0
.end method

.method private static resolveContext(Ljava/lang/Object;Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 2495
    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 2496
    if-eqz p0, :cond_0

    move-object p1, p0

    :cond_0
    return-object p1
.end method

.method private static resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;
    .locals 4

    .line 2557
    if-eqz p0, :cond_1

    .line 2559
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getActivity"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2560
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 2561
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 2562
    check-cast p0, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2565
    :cond_0
    goto :goto_0

    .line 2564
    :catchall_0
    move-exception p0

    .line 2567
    :cond_1
    :goto_0
    nop

    .line 2568
    :goto_1
    instance-of p0, p1, Landroid/content/ContextWrapper;

    if-eqz p0, :cond_3

    .line 2569
    instance-of p0, p1, Landroid/app/Activity;

    if-eqz p0, :cond_2

    .line 2570
    check-cast p1, Landroid/app/Activity;

    return-object p1

    .line 2572
    :cond_2
    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_1

    .line 2574
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static resolveHost()Ljava/lang/String;
    .locals 5

    .line 2348
    const-string v0, "a"

    :try_start_0
    const-string v1, "vg.a"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 2349
    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2350
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2351
    if-eqz v0, :cond_0

    .line 2352
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 2355
    :cond_0
    goto :goto_0

    .line 2354
    :catchall_0
    move-exception v0

    .line 2356
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method private static resolveUserId()Ljava/lang/String;
    .locals 7

    .line 2328
    :try_start_0
    const-string v0, "com.therouter.TheRouter"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2329
    const-string v1, "com.transsnet.loginapi.ILoginApi"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 2330
    const-string v2, "d"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, [Ljava/lang/Object;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 2331
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2332
    if-eqz v0, :cond_0

    .line 2333
    const-string v2, "i"

    new-array v3, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2334
    if-eqz v0, :cond_0

    .line 2335
    const-string v1, "getUserId"

    invoke-static {v0, v1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2336
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 2337
    return-object v0

    .line 2342
    :cond_0
    goto :goto_0

    .line 2341
    :catchall_0
    move-exception v0

    .line 2343
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method private static setViewBlur(Landroid/view/View;F)V
    .locals 0

    .line 2054
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->resolveBlurTarget(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->applySingleViewBlur(Landroid/view/View;F)V

    .line 2055
    return-void
.end method

.method public static setupMeFragment(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V
    .locals 9

    .line 202
    if-nez p1, :cond_0

    .line 203
    return-void

    .line 205
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->resolveContext(Ljava/lang/Object;Landroid/content/Context;)Landroid/content/Context;

    move-result-object v2

    .line 206
    if-nez v2, :cond_1

    .line 207
    return-void

    .line 210
    :cond_1
    :try_start_0
    invoke-static {v2}, Lapp/patches/ui/MeUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result p0

    .line 211
    nop

    .line 212
    invoke-virtual {p1}, Landroid/view/View;->getPaddingStart()I

    move-result v0

    .line 214
    invoke-virtual {p1}, Landroid/view/View;->getPaddingEnd()I

    move-result v1

    .line 215
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 211
    const/4 v7, 0x0

    invoke-virtual {p1, v0, v7, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 217
    const/16 v0, 0x30

    invoke-static {v2, v0}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 219
    const/16 v8, 0x14

    if-eqz p2, :cond_4

    .line 220
    const-string v1, "miku_blur_target"

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 221
    invoke-virtual {p2, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 222
    add-int v1, p0, v0

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    add-int/2addr v1, v3

    invoke-static {v2, v8}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, v7, v1, v7, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 223
    instance-of v1, p2, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2

    .line 224
    move-object v1, p2

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 226
    :cond_2
    const/4 v1, 0x2

    invoke-virtual {p2, v1}, Landroid/view/View;->setOverScrollMode(I)V

    .line 227
    invoke-virtual {p2, v7}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    .line 229
    instance-of v1, p2, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_3

    .line 230
    move-object v5, p2

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    .line 231
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v3, 0x5f4d4b37

    invoke-virtual {v5, v3}, Landroidx/recyclerview/widget/RecyclerView;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 232
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v3, v1}, Landroidx/recyclerview/widget/RecyclerView;->setTag(ILjava/lang/Object;)V

    .line 233
    new-instance v1, Lapp/patches/ui/MeUiHelper$1;

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v6, v2

    invoke-direct/range {v1 .. v6}, Lapp/patches/ui/MeUiHelper$1;-><init>(Landroid/content/Context;IZLandroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;)V

    invoke-virtual {v5, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V

    .line 248
    :cond_3
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 249
    instance-of v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_4

    .line 250
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 251
    iget v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz v3, :cond_4

    .line 252
    iput v7, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 253
    invoke-virtual {p2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    :cond_4
    const-string p2, "miku_me_blur_header"

    invoke-static {p1, v2, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 259
    if-eqz p2, :cond_5

    .line 260
    const-string v1, "52"

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 261
    invoke-virtual {p2, v7}, Landroid/view/View;->setClickable(Z)V

    .line 262
    invoke-virtual {p2, v7}, Landroid/view/View;->setFocusable(Z)V

    .line 263
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 264
    add-int v3, p0, v0

    invoke-static {v2, v8}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    add-int/2addr v3, v4

    .line 265
    if-eqz v1, :cond_5

    iget v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v3, :cond_5

    .line 266
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 267
    invoke-virtual {p2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    :cond_5
    const-string p2, "miku_me_header_container"

    invoke-static {p1, v2, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 272
    if-eqz p2, :cond_6

    .line 273
    const/16 v1, 0x12

    invoke-static {v2, v1}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v3, 0xe

    invoke-static {v2, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, v1, p0, v3, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 274
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 275
    add-int/2addr p0, v0

    .line 276
    if-eqz v1, :cond_6

    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v0, p0, :cond_6

    .line 277
    iput p0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 278
    invoke-virtual {p2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    :cond_6
    const-string p0, "miku_me_header_title"

    invoke-static {p1, v2, p0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 283
    instance-of p2, p0, Landroid/widget/TextView;

    if-eqz p2, :cond_8

    .line 284
    check-cast p0, Landroid/widget/TextView;

    .line 285
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p2, "\u092e\u0948\u0902"

    goto :goto_0

    :cond_7
    const-string p2, "Me"

    :goto_0
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    const p2, -0xa0a09

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 289
    :cond_8
    const-string p0, "miku_me_website_btn"

    invoke-static {p1, v2, p0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 290
    const/4 p2, 0x1

    if-eqz p0, :cond_9

    .line 291
    const v0, 0x3f5c28f6    # 0.86f

    invoke-static {p0, v0, p2}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 292
    new-instance v0, Lapp/patches/ui/MeUiHelper$2;

    invoke-direct {v0, v2}, Lapp/patches/ui/MeUiHelper$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    :cond_9
    const-string p0, "miku_me_settings_btn"

    invoke-static {p1, v2, p0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 301
    if-eqz p0, :cond_a

    .line 302
    const v0, 0x3f570a3d    # 0.84f

    invoke-static {p0, v0, p2}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 303
    new-instance p2, Lapp/patches/ui/MeUiHelper$3;

    invoke-direct {p2, v2}, Lapp/patches/ui/MeUiHelper$3;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    :cond_a
    instance-of p0, v2, Landroid/app/Activity;

    if-eqz p0, :cond_b

    move-object p0, v2

    check-cast p0, Landroid/app/Activity;

    goto :goto_1

    :cond_b
    const/4 p0, 0x0

    .line 312
    :goto_1
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p2, Lapp/patches/ui/MeUiHelper;->sActiveMeRootRef:Ljava/lang/ref/WeakReference;

    .line 313
    if-eqz p0, :cond_c

    .line 314
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p2, Lapp/patches/ui/MeUiHelper;->sActiveActivityRef:Ljava/lang/ref/WeakReference;

    .line 316
    :cond_c
    invoke-static {v2, p1, p0}, Lapp/patches/ui/MeUiHelper;->applyOledSurface(Landroid/content/Context;Landroid/view/View;Landroid/app/Activity;)V

    .line 317
    invoke-static {p1, v2}, Lapp/patches/ui/MeUiHelper;->syncSettingsRedDot(Landroid/view/View;Landroid/content/Context;)V

    .line 318
    if-eqz p0, :cond_d

    .line 319
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->syncActivityDockDotFromWindow(Landroid/app/Activity;)V

    .line 321
    :cond_d
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->invalidateBlurView(Landroid/view/View;)V

    .line 322
    invoke-static {v2, v7}, Lapp/patches/ui/MeUiHelper;->triggerUpdateCheck(Landroid/content/Context;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 324
    goto :goto_2

    .line 323
    :catchall_0
    move-exception v0

    .line 325
    :goto_2
    return-void
.end method

.method private static snapNearestAnchorOnIdle(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 4

    .line 1928
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1931
    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    .line 1932
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v1

    .line 1933
    :goto_0
    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->findNearestAnchorChild(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/view/View;

    move-result-object v2

    .line 1934
    if-nez v2, :cond_2

    .line 1935
    return-void

    .line 1937
    :cond_2
    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v3

    .line 1938
    invoke-static {p0, v2, v3, v0}, Lapp/patches/ui/MeUiHelper;->getChildSignedAnchorDx(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;II)I

    move-result v0

    .line 1939
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x2

    if-gt v2, v3, :cond_3

    .line 1940
    return-void

    .line 1943
    :cond_3
    if-lez v0, :cond_4

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->canScrollHorizontally(I)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1944
    return-void

    .line 1946
    :cond_4
    if-gez v0, :cond_5

    const/4 v2, -0x1

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->canScrollHorizontally(I)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1947
    return-void

    .line 1949
    :cond_5
    invoke-virtual {p0, v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    .line 1950
    return-void

    .line 1929
    :cond_6
    :goto_1
    return-void
.end method

.method private static styleCwViewAllFooter(Landroid/view/View;Landroid/content/Context;Landroid/view/View;)V
    .locals 11

    .line 670
    if-eqz p0, :cond_14

    if-nez p1, :cond_0

    goto/16 :goto_a

    .line 673
    :cond_0
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result v0

    .line 674
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v1

    .line 676
    const-string v2, "miku_cw_all_card_core"

    invoke-static {p0, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 677
    const/high16 v3, -0x1000000

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    .line 679
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "setCardBackgroundColor"

    new-array v8, v5, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v4

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 680
    if-eqz v1, :cond_1

    move v7, v3

    goto :goto_0

    :cond_1
    const v7, -0xedede8

    :goto_0
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 682
    goto :goto_1

    .line 681
    :catchall_0
    move-exception v2

    .line 685
    :cond_2
    :goto_1
    const-string v2, "miku_cw_all_bg"

    invoke-static {p0, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 686
    const/16 v6, 0x12

    if-eqz v2, :cond_6

    .line 687
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 690
    if-eqz v1, :cond_3

    const v9, -0xf1f0ec

    goto :goto_2

    :cond_3
    const v9, -0xe8e7e0

    .line 691
    :goto_2
    if-eqz v1, :cond_4

    const v10, -0xf9f9f8

    goto :goto_3

    :cond_4
    const v10, -0xeeede8

    .line 692
    :goto_3
    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    const v3, -0xf3f2ee

    :goto_4
    filled-new-array {v9, v10, v3}, [I

    move-result-object v3

    invoke-direct {v7, v8, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 694
    invoke-virtual {v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 695
    invoke-static {p1, v6}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 696
    invoke-virtual {v2, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 699
    :cond_6
    const-string v2, "miku_cw_all_orb"

    invoke-static {p0, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 700
    const/4 v3, 0x0

    if-eqz v2, :cond_7

    .line 701
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 704
    :cond_7
    const-string v2, "miku_cw_all_brand_logo"

    invoke-static {p0, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 705
    instance-of v7, v2, Landroid/widget/ImageView;

    if-eqz v7, :cond_8

    .line 706
    check-cast v2, Landroid/widget/ImageView;

    const v7, 0x3f3851ec    # 0.72f

    invoke-static {v2, v7}, Lapp/patches/ui/MeUiHelper;->applyGrayscaleLogo(Landroid/widget/ImageView;F)V

    .line 709
    :cond_8
    const-string v2, "miku_cw_all_badge_left"

    invoke-static {p0, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 710
    instance-of v7, v2, Landroid/widget/TextView;

    if-eqz v7, :cond_a

    .line 711
    check-cast v2, Landroid/widget/TextView;

    if-eqz v0, :cond_9

    const-string v7, "\u0939\u093f\u0938\u094d\u091f\u094d\u0930\u0940"

    goto :goto_5

    :cond_9
    const-string v7, "History"

    :goto_5
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    :cond_a
    const-string v2, "miku_cw_all_border"

    invoke-static {p0, p1, v2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 715
    if-eqz v2, :cond_c

    .line 716
    if-eqz v1, :cond_b

    const v1, 0x4cffffff    # 1.3421772E8f

    goto :goto_6

    :cond_b
    const v1, 0x40ffffff    # 7.9999995f

    :goto_6
    invoke-static {p1, v6, v1}, Lapp/patches/ui/MeUiHelper;->makeInsetBorderOverlay(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 719
    :cond_c
    const-string v1, "miku_cw_all_card_title"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 720
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_e

    .line 721
    check-cast v1, Landroid/widget/TextView;

    if-eqz v0, :cond_d

    const-string v2, "\u0935\u0949\u091a \u0939\u093f\u0938\u094d\u091f\u094d\u0930\u0940"

    goto :goto_7

    :cond_d
    const-string v2, "Watch History"

    :goto_7
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 724
    :cond_e
    const-string v1, "miku_cw_all_card_sub"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 725
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_10

    .line 726
    check-cast v1, Landroid/widget/TextView;

    .line 727
    if-eqz v0, :cond_f

    const-string v2, "\u0926\u0947\u0916\u0947 \u0917\u090f \u0938\u092d\u0940 \u0935\u0940\u0921\u093f\u092f\u094b \u0926\u0947\u0916\u0947\u0902"

    goto :goto_8

    .line 728
    :cond_f
    const-string v2, "See everything you have watched"

    .line 726
    :goto_8
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 731
    :cond_10
    const-string v1, "miku_cw_all_cta_text"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 732
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_12

    .line 733
    check-cast v1, Landroid/widget/TextView;

    if-eqz v0, :cond_11

    const-string v0, "\u092a\u0942\u0930\u0940 \u0938\u0942\u091a\u0940 \u0926\u0947\u0916\u0947\u0902"

    goto :goto_9

    :cond_11
    const-string v0, "Show All List"

    :goto_9
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 736
    :cond_12
    invoke-virtual {p0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 737
    invoke-virtual {p0, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 738
    invoke-virtual {p0, v4}, Landroid/view/View;->setClickable(Z)V

    .line 739
    invoke-virtual {p0, v4}, Landroid/view/View;->setFocusable(Z)V

    .line 741
    const-string v0, "miku_cw_all_cta"

    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 742
    if-eqz p0, :cond_13

    .line 743
    invoke-virtual {p0, v5}, Landroid/view/View;->setClickable(Z)V

    .line 744
    invoke-virtual {p0, v5}, Landroid/view/View;->setFocusable(Z)V

    .line 745
    const p1, 0x3f6b851f    # 0.92f

    invoke-static {p0, p1, v5}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 746
    if-eqz p2, :cond_13

    .line 747
    new-instance p1, Lapp/patches/ui/MeUiHelper$7;

    invoke-direct {p1, p2}, Lapp/patches/ui/MeUiHelper$7;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 755
    :cond_13
    return-void

    .line 671
    :cond_14
    :goto_a
    return-void
.end method

.method private static styleHeaderPill(Landroid/view/View;Landroid/content/Context;)V
    .locals 5

    .line 2188
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_2

    .line 2191
    :cond_0
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 2192
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2193
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2194
    const v3, 0x4479c000    # 999.0f

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2195
    if-eqz v0, :cond_1

    const/high16 v4, -0x1000000

    goto :goto_0

    :cond_1
    const v4, 0x16ffffff

    :goto_0
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2196
    const/4 v4, 0x1

    invoke-static {p1, v4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-eqz v0, :cond_2

    const v0, 0x2cffffff

    goto :goto_1

    :cond_2
    const v0, 0x24ffffff

    :goto_1
    invoke-virtual {v1, p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2197
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2198
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2199
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2200
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2201
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v2, 0x28ffffff

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-direct {v0, v2, v1, p1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2202
    return-void

    .line 2189
    :cond_3
    :goto_2
    return-void
.end method

.method public static styleHistorySection(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 514
    if-nez p0, :cond_0

    .line 515
    return-void

    .line 517
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 518
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result v1

    .line 520
    const/16 v2, 0x8

    if-eqz p3, :cond_1

    .line 521
    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 522
    const/4 v3, 0x0

    invoke-virtual {p3, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 524
    :cond_1
    if-eqz p2, :cond_2

    .line 525
    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 527
    :cond_2
    const-string p2, "icIV"

    invoke-static {p0, v0, p2}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 528
    const-string p2, "arrowIV"

    invoke-static {p0, v0, p2}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 530
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 531
    instance-of p3, p2, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v3, 0x0

    if-eqz p3, :cond_3

    .line 532
    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 533
    iget p3, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz p3, :cond_3

    .line 534
    iput v3, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 535
    invoke-virtual {p0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
    :cond_3
    const-string p2, "titleTv"

    invoke-static {p0, v0, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 540
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_5

    .line 541
    check-cast p2, Landroid/widget/TextView;

    .line 542
    if-eqz v1, :cond_4

    const-string p3, "\u0926\u0947\u0916\u0928\u093e \u091c\u093e\u0930\u0940 \u0930\u0916\u0947\u0902"

    goto :goto_0

    :cond_4
    const-string p3, "Continue Watching"

    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 543
    const p3, -0xa0a09

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 546
    :cond_5
    const-string p2, "miku_cw_all_pill"

    invoke-static {p0, v0, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 547
    const-string p3, "miku_cw_all_text"

    invoke-static {p0, v0, p3}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 548
    instance-of v4, p3, Landroid/widget/TextView;

    if-eqz v4, :cond_7

    .line 549
    check-cast p3, Landroid/widget/TextView;

    if-eqz v1, :cond_6

    const-string v4, "\u0938\u092d\u0940"

    goto :goto_1

    :cond_6
    const-string v4, "All"

    :goto_1
    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 552
    :cond_7
    const/4 p3, 0x1

    if-eqz p4, :cond_8

    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    move v4, p3

    goto :goto_2

    :cond_8
    move v4, v3

    .line 553
    :goto_2
    if-eqz v4, :cond_9

    invoke-interface {p4}, Ljava/util/List;->size()I

    .line 555
    :cond_9
    if-eqz p2, :cond_b

    .line 556
    if-eqz v4, :cond_a

    move p4, v3

    goto :goto_3

    :cond_a
    move p4, v2

    :goto_3
    invoke-virtual {p2, p4}, Landroid/view/View;->setVisibility(I)V

    .line 557
    invoke-static {p2, v0}, Lapp/patches/ui/MeUiHelper;->styleHeaderPill(Landroid/view/View;Landroid/content/Context;)V

    .line 558
    const p4, 0x3f6b851f    # 0.92f

    invoke-static {p2, p4, p3}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 559
    new-instance p4, Lapp/patches/ui/MeUiHelper$4;

    invoke-direct {p4, p0}, Lapp/patches/ui/MeUiHelper$4;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 567
    :cond_b
    const-string p2, "miku_cw_empty_card"

    invoke-static {p0, v0, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 568
    if-eqz p2, :cond_11

    .line 569
    if-eqz v4, :cond_c

    move p4, v2

    goto :goto_4

    :cond_c
    move p4, v3

    :goto_4
    invoke-virtual {p2, p4}, Landroid/view/View;->setVisibility(I)V

    .line 570
    if-nez v4, :cond_11

    .line 571
    invoke-static {v0}, Lapp/patches/ui/MeUiHelper;->makeInsetRowDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 572
    const-string p4, "miku_cw_empty_title"

    invoke-static {p2, v0, p4}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p4

    .line 573
    instance-of v5, p4, Landroid/widget/TextView;

    if-eqz v5, :cond_e

    .line 574
    check-cast p4, Landroid/widget/TextView;

    if-eqz v1, :cond_d

    const-string v5, "\u0905\u092d\u0940 \u0915\u094b\u0908 \u0926\u0947\u0916\u0928\u0947 \u0915\u093e \u0907\u0924\u093f\u0939\u093e\u0938 \u0928\u0939\u0940\u0902"

    goto :goto_5

    :cond_d
    const-string v5, "No watch history yet"

    :goto_5
    invoke-virtual {p4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 576
    :cond_e
    const-string p4, "miku_cw_empty_sub"

    invoke-static {p2, v0, p4}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p4

    .line 577
    instance-of v5, p4, Landroid/widget/TextView;

    if-eqz v5, :cond_10

    .line 578
    check-cast p4, Landroid/widget/TextView;

    .line 579
    if-eqz v1, :cond_f

    const-string v1, "\u091c\u094b \u0935\u0940\u0921\u093f\u092f\u094b \u0914\u0930 \u090f\u092a\u093f\u0938\u094b\u0921 \u0906\u092a \u0926\u0947\u0916\u0947\u0902\u0917\u0947, \u0935\u0947 \u092f\u0939\u093e\u0901 \u0926\u093f\u0916\u0947\u0902\u0917\u0947"

    goto :goto_6

    .line 580
    :cond_f
    const-string v1, "Videos and episodes you watch will appear here"

    .line 578
    :goto_6
    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 582
    :cond_10
    new-instance p4, Lapp/patches/ui/MeUiHelper$5;

    invoke-direct {p4, p0}, Lapp/patches/ui/MeUiHelper$5;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 591
    :cond_11
    instance-of p2, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p2, :cond_13

    .line 592
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 593
    if-eqz v4, :cond_12

    move v2, v3

    :cond_12
    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 594
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    .line 595
    const/16 p2, 0x10

    invoke-static {v0, p2}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result p2

    .line 596
    const/4 p4, 0x2

    invoke-static {v0, p4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, p4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p1, p2, v1, p2, v2}, Landroidx/recyclerview/widget/RecyclerView;->setPadding(IIII)V

    .line 597
    invoke-virtual {p1, p4}, Landroidx/recyclerview/widget/RecyclerView;->setOverScrollMode(I)V

    .line 598
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    .line 599
    invoke-static {p1, p3}, Lapp/patches/ui/MeUiHelper;->attachStartSnapCarousel(Landroidx/recyclerview/widget/RecyclerView;Z)V

    .line 600
    invoke-static {p0, p1, v0, v4}, Lapp/patches/ui/MeUiHelper;->syncContinueWatchingFooter(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Z)V

    .line 601
    new-instance p0, Lapp/patches/ui/MeUiHelper$6;

    invoke-direct {p0, p1}, Lapp/patches/ui/MeUiHelper$6;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 608
    :cond_13
    return-void
.end method

.method public static styleMeIconItem(Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;I)V
    .locals 6

    .line 1239
    if-eqz p1, :cond_14

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 1242
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 1243
    const-string p3, "getModuleName"

    invoke-static {p2, p3}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1244
    const-string v0, "getDes"

    invoke-static {p2, v0}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1246
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1247
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 1248
    nop

    .line 1249
    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v4, -0x2

    if-eq v3, v4, :cond_1

    .line 1250
    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1251
    move v3, v2

    goto :goto_0

    .line 1249
    :cond_1
    move v3, v1

    .line 1253
    :goto_0
    instance-of v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_2

    .line 1254
    move-object v4, v0

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1255
    iget v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz v5, :cond_2

    .line 1256
    iput v1, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1257
    move v3, v2

    .line 1260
    :cond_2
    if-eqz v3, :cond_3

    .line 1261
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1265
    :cond_3
    const-string v0, "miku_wl_container"

    invoke-static {p1, p0, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1266
    const-string v3, "miku_row_container"

    invoke-static {p1, p0, v3}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1268
    const-string v4, "want_to_see"

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/16 v5, 0x8

    if-eqz v4, :cond_6

    .line 1269
    if-eqz v3, :cond_4

    .line 1270
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1272
    :cond_4
    if-eqz v0, :cond_5

    .line 1273
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1274
    invoke-static {p1, v0, p2, p0}, Lapp/patches/ui/MeUiHelper;->bindInlineWatchlistSection(Landroid/view/View;Landroid/view/View;Ljava/lang/String;Landroid/content/Context;)V

    .line 1276
    :cond_5
    return-void

    .line 1279
    :cond_6
    if-eqz v0, :cond_7

    .line 1280
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1282
    :cond_7
    if-eqz v3, :cond_8

    .line 1283
    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1286
    :cond_8
    const-string p2, "bgView"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 1287
    const-string v0, "divider"

    invoke-static {p1, p0, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1288
    if-eqz p2, :cond_9

    .line 1289
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->makeOfficialWebsiteDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1291
    :cond_9
    if-eqz v0, :cond_a

    .line 1292
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1296
    :cond_a
    new-instance p2, Lapp/patches/ui/MeUiHelper$14;

    invoke-direct {p2}, Lapp/patches/ui/MeUiHelper$14;-><init>()V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1305
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1306
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 1307
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 1308
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 1310
    const-string p2, "miku_row_icon_badge"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 1311
    if-eqz p2, :cond_b

    .line 1312
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1313
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1314
    const v1, 0x14ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1315
    invoke-static {p0, v2}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v2, 0x22ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1316
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1319
    :cond_b
    const-string p2, "icIV"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 1320
    instance-of v0, p2, Landroid/widget/ImageView;

    if-eqz v0, :cond_c

    .line 1321
    check-cast p2, Landroid/widget/ImageView;

    const v0, -0x171710

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1324
    :cond_c
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result p2

    .line 1325
    const-string v0, "titleTv"

    invoke-static {p1, p0, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1326
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_e

    .line 1327
    check-cast v0, Landroid/widget/TextView;

    .line 1328
    const v1, -0xa0a09

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1329
    const-string v1, "website_redirect"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e

    .line 1330
    if-eqz p2, :cond_d

    const-string p3, "\u0906\u0927\u093f\u0915\u093e\u0930\u093f\u0915 \u0935\u0947\u092c\u0938\u093e\u0907\u091f"

    goto :goto_1

    :cond_d
    const-string p3, "Official Website"

    :goto_1
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1334
    :cond_e
    const-string p3, "miku_row_sub"

    invoke-static {p1, p0, p3}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 1335
    instance-of v0, p3, Landroid/widget/TextView;

    if-eqz v0, :cond_10

    .line 1336
    check-cast p3, Landroid/widget/TextView;

    if-eqz p2, :cond_f

    .line 1337
    const-string v0, "\u0905\u092a\u0921\u0947\u091f, \u091a\u0947\u0902\u091c\u0932\u0949\u0917 \u0914\u0930 \u0930\u093f\u0932\u0940\u091c\u093c \u2022 naitiktuxx"

    goto :goto_2

    .line 1338
    :cond_f
    const-string v0, "naitiktuxx.github.io/mikupatches"

    .line 1336
    :goto_2
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1341
    :cond_10
    const-string p3, "miku_row_cta_text"

    invoke-static {p1, p0, p3}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 1342
    instance-of v0, p3, Landroid/widget/TextView;

    if-eqz v0, :cond_12

    .line 1343
    check-cast p3, Landroid/widget/TextView;

    if-eqz p2, :cond_11

    const-string p2, "\u0916\u094b\u0932\u0947\u0902"

    goto :goto_3

    :cond_11
    const-string p2, "Open"

    :goto_3
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1345
    :cond_12
    const-string p2, "miku_row_cta_pill"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 1346
    if-eqz p2, :cond_13

    .line 1347
    invoke-static {p2, p0}, Lapp/patches/ui/MeUiHelper;->styleHeaderPill(Landroid/view/View;Landroid/content/Context;)V

    .line 1350
    :cond_13
    const-string p2, "desTv"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 1351
    const-string p2, "newBadgeTv"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 1352
    const-string p2, "setting_tv_tips"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 1353
    const-string p2, "image_red_tips"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 1354
    const-string p2, "arrowIV"

    invoke-static {p1, p0, p2}, Lapp/patches/ui/MeUiHelper;->hideViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 1355
    return-void

    .line 1240
    :cond_14
    :goto_4
    return-void
.end method

.method private static styleWlViewAllCard(Landroid/view/View;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V
    .locals 10

    .line 1733
    if-eqz p0, :cond_14

    if-nez p1, :cond_0

    goto/16 :goto_a

    .line 1736
    :cond_0
    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result p3

    .line 1737
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 1739
    const-string v1, "miku_wl_all_card"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1740
    const/high16 v2, -0x1000000

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    .line 1742
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "setCardBackgroundColor"

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 1743
    if-eqz v0, :cond_1

    move v6, v2

    goto :goto_0

    :cond_1
    const v6, -0xedede8

    :goto_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1745
    goto :goto_1

    .line 1744
    :catchall_0
    move-exception v1

    .line 1748
    :cond_2
    :goto_1
    const-string v1, "miku_wl_all_bg"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1749
    const/16 v5, 0xe

    if-eqz v1, :cond_6

    .line 1750
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 1753
    if-eqz v0, :cond_3

    const v8, -0xf1f0ec

    goto :goto_2

    :cond_3
    const v8, -0xe8e7e0

    .line 1754
    :goto_2
    if-eqz v0, :cond_4

    const v9, -0xf9f9f8

    goto :goto_3

    :cond_4
    const v9, -0xeeede8

    .line 1755
    :goto_3
    if-eqz v0, :cond_5

    goto :goto_4

    :cond_5
    const v2, -0xf3f2ee

    :goto_4
    filled-new-array {v8, v9, v2}, [I

    move-result-object v2

    invoke-direct {v6, v7, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1757
    invoke-virtual {v6, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1758
    invoke-static {p1, v5}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v6, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1759
    invoke-virtual {v1, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1762
    :cond_6
    const-string v1, "miku_wl_all_orb"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1763
    const/4 v2, 0x0

    if-eqz v1, :cond_7

    .line 1764
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1767
    :cond_7
    const-string v1, "miku_wl_all_brand_logo"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1768
    instance-of v6, v1, Landroid/widget/ImageView;

    if-eqz v6, :cond_8

    .line 1769
    check-cast v1, Landroid/widget/ImageView;

    const v6, 0x3f3851ec    # 0.72f

    invoke-static {v1, v6}, Lapp/patches/ui/MeUiHelper;->applyGrayscaleLogo(Landroid/widget/ImageView;F)V

    .line 1772
    :cond_8
    const-string v1, "miku_wl_all_border"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1773
    if-eqz v1, :cond_a

    .line 1774
    if-eqz v0, :cond_9

    const v0, 0x4cffffff    # 1.3421772E8f

    goto :goto_5

    :cond_9
    const v0, 0x40ffffff    # 7.9999995f

    :goto_5
    invoke-static {p1, v5, v0}, Lapp/patches/ui/MeUiHelper;->makeInsetBorderOverlay(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1777
    :cond_a
    const-string v0, "miku_wl_all_badge"

    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1778
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_c

    .line 1779
    check-cast v0, Landroid/widget/TextView;

    if-eqz p3, :cond_b

    const-string v1, "\u0938\u0947\u0935\u094d\u0921"

    goto :goto_6

    :cond_b
    const-string v1, "Saved"

    :goto_6
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1782
    :cond_c
    const-string v0, "miku_wl_all_title"

    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1783
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_e

    .line 1784
    check-cast v0, Landroid/widget/TextView;

    if-eqz p3, :cond_d

    const-string v1, "\u092e\u0947\u0930\u0940 \u0938\u0942\u091a\u0940"

    goto :goto_7

    :cond_d
    const-string v1, "Watchlist"

    :goto_7
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1787
    :cond_e
    const-string v0, "miku_wl_all_sub"

    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1788
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_10

    .line 1789
    check-cast v0, Landroid/widget/TextView;

    if-eqz p3, :cond_f

    const-string v1, "\u0938\u0947\u0935 \u0915\u0940 \u0917\u0908 \u092b\u093f\u0932\u094d\u092e\u0947\u0902 \u0935 \u0936\u094b"

    goto :goto_8

    :cond_f
    const-string v1, "Saved movies & shows"

    :goto_8
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1792
    :cond_10
    const-string v0, "miku_wl_all_cta_text"

    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1793
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_12

    .line 1794
    check-cast v0, Landroid/widget/TextView;

    if-eqz p3, :cond_11

    const-string p3, "\u0938\u092d\u0940 \u0926\u0947\u0916\u0947\u0902"

    goto :goto_9

    :cond_11
    const-string p3, "View All"

    :goto_9
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1797
    :cond_12
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1798
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1799
    invoke-virtual {p0, v3}, Landroid/view/View;->setClickable(Z)V

    .line 1800
    invoke-virtual {p0, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 1802
    const-string p3, "miku_wl_all_cta"

    invoke-static {p0, p1, p3}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 1803
    if-eqz p0, :cond_13

    .line 1804
    invoke-virtual {p0, v4}, Landroid/view/View;->setClickable(Z)V

    .line 1805
    invoke-virtual {p0, v4}, Landroid/view/View;->setFocusable(Z)V

    .line 1806
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1807
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleX(F)V

    .line 1808
    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    .line 1809
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    .line 1810
    const p1, 0x3f6b851f    # 0.92f

    invoke-static {p0, p1, v4}, Lapp/patches/ui/MeUiHelper;->attachInwardPress(Landroid/view/View;FZ)V

    .line 1811
    if-eqz p2, :cond_13

    .line 1812
    new-instance p1, Lapp/patches/ui/MeUiHelper$18;

    invoke-direct {p1, p2}, Lapp/patches/ui/MeUiHelper$18;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1820
    :cond_13
    return-void

    .line 1734
    :cond_14
    :goto_a
    return-void
.end method

.method private static syncActivityDockDotFromWindow(Landroid/app/Activity;)V
    .locals 5

    .line 414
    const-string v0, "id"

    if-nez p0, :cond_0

    .line 415
    return-void

    .line 418
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getClass"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 419
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 420
    :goto_0
    if-nez v1, :cond_2

    .line 421
    return-void

    .line 423
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->hasDeniedPermission(Landroid/content/Context;)Z

    move-result v2

    .line 424
    const-string v3, "miku_dock_perm_dot"

    invoke-static {p0, v3, v0}, Lapp/patches/ui/MeUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 425
    const-string v4, "bottom_tab_layout"

    invoke-static {p0, v4, v0}, Lapp/patches/ui/MeUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 426
    if-nez v4, :cond_3

    .line 427
    const-string v4, "tab_layout"

    invoke-static {p0, v4, v0}, Lapp/patches/ui/MeUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    :cond_3
    invoke-static {v1, v3, v2, p0}, Lapp/patches/ui/MeUiHelper;->updateTaggedMeDockDot(Landroid/view/View;IZLandroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 432
    goto :goto_1

    .line 431
    :catchall_0
    move-exception p0

    .line 433
    :goto_1
    return-void
.end method

.method public static syncActivityDockPermissionDot(Landroid/app/Activity;Landroid/view/View;I)V
    .locals 6

    .line 390
    if-eqz p0, :cond_2

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    if-gez p2, :cond_0

    goto :goto_1

    .line 394
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getTabAt"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 395
    if-eqz p1, :cond_1

    .line 396
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v0, "view"

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 397
    if-eqz p1, :cond_1

    .line 398
    invoke-static {p0, p1, v2}, Lapp/patches/ui/MeUiHelper;->syncDockTabPermissionDot(Landroid/content/Context;Landroid/view/View;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 402
    :cond_1
    goto :goto_0

    .line 401
    :catchall_0
    move-exception p0

    .line 403
    :goto_0
    return-void

    .line 391
    :cond_2
    :goto_1
    return-void
.end method

.method private static syncContinueWatchingFooter(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Z)V
    .locals 5

    .line 615
    if-eqz p1, :cond_b

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 618
    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    .line 619
    instance-of v1, v0, Lcom/chad/library/adapter/base/BaseQuickAdapter;

    if-nez v1, :cond_1

    .line 620
    return-void

    .line 622
    :cond_1
    check-cast v0, Lcom/chad/library/adapter/base/BaseQuickAdapter;

    .line 623
    const v1, 0x5f4d4b36

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    .line 624
    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_2

    check-cast v2, Landroid/view/View;

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 626
    :goto_0
    if-nez p3, :cond_4

    .line 627
    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->r0()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 628
    invoke-virtual {v0, v2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->I0(Landroid/view/View;)V

    .line 630
    :cond_3
    return-void

    .line 633
    :cond_4
    const/4 p3, 0x0

    if-nez v2, :cond_6

    .line 634
    const-string v2, "item_miku_cw_view_all_card"

    const-string v3, "layout"

    invoke-static {p2, v2, v3}, Lapp/patches/ui/MeUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 635
    if-nez v2, :cond_5

    .line 636
    return-void

    .line 638
    :cond_5
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-virtual {v3, v2, p1, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 639
    invoke-virtual {p1, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setTag(ILjava/lang/Object;)V

    .line 642
    :cond_6
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 643
    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 644
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 645
    int-to-float p1, p1

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v3, 0x122

    invoke-static {p2, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x163

    invoke-static {p2, v4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p1, v3, v4}, Lapp/patches/ui/MeUiHelper;->clamp(III)I

    move-result p1

    .line 646
    const/16 v3, 0x38

    invoke-static {p2, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    sub-int v3, v1, v3

    .line 647
    const/16 v4, 0xf0

    invoke-static {p2, v4}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 648
    const/16 v3, 0x20

    invoke-static {p2, v3}, Lapp/patches/ui/MeUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    sub-int v3, v1, v3

    .line 651
    :cond_7
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 652
    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 653
    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 655
    invoke-static {v2, p2, p0}, Lapp/patches/ui/MeUiHelper;->styleCwViewAllFooter(Landroid/view/View;Landroid/content/Context;Landroid/view/View;)V

    .line 657
    invoke-virtual {v0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->r0()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-nez p0, :cond_9

    .line 658
    :cond_8
    invoke-virtual {v0, v2, p3, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->b1(Landroid/view/View;II)I

    .line 660
    :cond_9
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    if-eqz p0, :cond_a

    .line 661
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 662
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->clearViewBlur(Landroid/view/View;)V

    .line 663
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 664
    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleX(F)V

    .line 665
    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    .line 667
    :cond_a
    return-void

    .line 616
    :cond_b
    :goto_1
    return-void
.end method

.method public static syncDockTabPermissionDot(Landroid/content/Context;Landroid/view/View;Z)V
    .locals 1

    .line 374
    if-eqz p1, :cond_4

    if-nez p0, :cond_0

    goto :goto_1

    .line 377
    :cond_0
    const-string v0, "miku_dock_perm_dot"

    invoke-static {p1, p0, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 378
    if-nez p1, :cond_1

    .line 379
    return-void

    .line 381
    :cond_1
    if-eqz p2, :cond_3

    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->hasDeniedPermission(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->isUpdateAvailable(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 382
    :cond_2
    const p2, -0xebebe8

    invoke-static {p0, p2}, Lapp/patches/ui/MeUiHelper;->makeRedDotDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 383
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 385
    :cond_3
    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 387
    :goto_0
    return-void

    .line 375
    :cond_4
    :goto_1
    return-void
.end method

.method public static syncMainActivityDockDot(Landroid/app/Activity;)V
    .locals 1

    .line 406
    if-eqz p0, :cond_0

    .line 407
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/MeUiHelper;->sActiveActivityRef:Ljava/lang/ref/WeakReference;

    .line 408
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->triggerUpdateCheck(Landroid/content/Context;Z)V

    .line 410
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->syncActivityDockDotFromWindow(Landroid/app/Activity;)V

    .line 411
    return-void
.end method

.method public static syncOledState(Ljava/lang/Object;Landroid/view/View;)V
    .locals 3

    .line 328
    if-nez p1, :cond_0

    .line 329
    return-void

    .line 331
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->resolveContext(Ljava/lang/Object;Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 332
    if-nez p0, :cond_1

    .line 333
    return-void

    .line 335
    :cond_1
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 336
    :goto_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lapp/patches/ui/MeUiHelper;->sActiveMeRootRef:Ljava/lang/ref/WeakReference;

    .line 337
    if-eqz v0, :cond_3

    .line 338
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lapp/patches/ui/MeUiHelper;->sActiveActivityRef:Ljava/lang/ref/WeakReference;

    .line 340
    :cond_3
    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->applyOledSurface(Landroid/content/Context;Landroid/view/View;Landroid/app/Activity;)V

    .line 341
    const-string v1, "miku_me_header_title"

    invoke-static {p1, p0, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 342
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_5

    .line 343
    check-cast v1, Landroid/widget/TextView;

    invoke-static {}, Lapp/patches/ui/MeUiHelper;->isHindi()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "\u092e\u0948\u0902"

    goto :goto_1

    :cond_4
    const-string v2, "Me"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    :cond_5
    invoke-static {p1, p0}, Lapp/patches/ui/MeUiHelper;->syncSettingsRedDot(Landroid/view/View;Landroid/content/Context;)V

    .line 346
    const-string v1, "contentList"

    invoke-static {p1, p0, v1}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p0}, Lapp/patches/ui/MeUiHelper;->refreshChildListColors(Landroid/view/View;Landroid/content/Context;)V

    .line 347
    if-eqz v0, :cond_6

    .line 348
    invoke-static {v0}, Lapp/patches/ui/MeUiHelper;->syncActivityDockDotFromWindow(Landroid/app/Activity;)V

    .line 350
    :cond_6
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->invalidateBlurView(Landroid/view/View;)V

    .line 351
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->triggerUpdateCheck(Landroid/content/Context;Z)V

    .line 352
    return-void
.end method

.method private static syncSettingsRedDot(Landroid/view/View;Landroid/content/Context;)V
    .locals 2

    .line 355
    const-string v0, "miku_me_settings_dot"

    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->findViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 356
    if-nez p0, :cond_0

    .line 357
    return-void

    .line 359
    :cond_0
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->hasDeniedPermission(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->isUpdateAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 360
    :goto_1
    if-eqz v0, :cond_4

    .line 361
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/high16 v0, -0x1000000

    goto :goto_2

    :cond_3
    const v0, -0xf4f4f1

    :goto_2
    invoke-static {p1, v0}, Lapp/patches/ui/MeUiHelper;->makeRedDotDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 362
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 364
    :cond_4
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 366
    :goto_3
    return-void
.end method

.method public static tagAndSyncMeDockTab(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 452
    if-eqz p1, :cond_0

    .line 453
    const-string v0, "miku_me_dock_tab"

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 454
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lapp/patches/ui/MeUiHelper;->syncDockTabPermissionDot(Landroid/content/Context;Landroid/view/View;Z)V

    .line 456
    :cond_0
    return-void
.end method

.method private static triggerUpdateCheck(Landroid/content/Context;Z)V
    .locals 5

    .line 160
    if-nez p0, :cond_0

    .line 161
    return-void

    .line 164
    :cond_0
    :try_start_0
    const-string v0, "app.patches.ui.MikuUpdateHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 165
    const-string v1, "checkForUpdateAsync"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    goto :goto_0

    .line 166
    :catchall_0
    move-exception p0

    .line 168
    :goto_0
    return-void
.end method

.method private static buildWidthOssUrl(Ljava/lang/String;I)Ljava/lang/String;
    .locals 9

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    if-gtz p1, :cond_1

    const/16 p1, 0x2d0

    :cond_1
    :try_start_0
    sget-object v0, Lej/g;->a:Lej/g;

    move-object v1, p0

    move v2, p1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v0 .. v8}, Lej/g;->d(Ljava/lang/String;IZZIZZI)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    return-object v0

    :catchall_0
    move-exception v0

    :cond_2
    return-object p0
.end method

.method private static configureCleanGlideBuilder(Lcom/bumptech/glide/RequestBuilder;Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/RequestBuilder;
    .locals 1

    sget-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->dontAnimate()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholder(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    :cond_0
    check-cast p0, Lcom/bumptech/glide/RequestBuilder;

    return-object p0
.end method

.method private static resolveCardCover(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lapp/patches/ui/MeUiHelper;->sCwFallbackCovers:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const/4 v3, 0x0

    aget-object v2, v0, v3

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    return-object v2

    :cond_3
    if-eqz v2, :cond_6

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    move-object v0, p1

    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_4
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_6

    return-object v2

    :cond_6
    return-object p1
.end method

.method private static resolveCardThumb(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    return-object p1

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lapp/patches/ui/MeUiHelper;->sCwFallbackCovers:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    aget-object p0, p0, v0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    return-object p0

    :cond_2
    return-object p1
.end method

.method public static ensureHistoryRecyclerSetup(Landroidx/recyclerview/widget/RecyclerView;Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v0

    if-nez v0, :cond_2

    if-nez p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    :cond_1
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V

    :cond_2
    if-eqz p2, :cond_3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    if-eq p1, p2, :cond_3

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    :cond_3
    return-void
.end method

.method public static submitHistoryAdapterIfChanged(Lcom/chad/library/adapter/base/BaseQuickAdapter;Ljava/util/List;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/patches/ui/MeUiHelper;->sameHistoryListContent(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->n1(Ljava/util/Collection;)V

    return-void
.end method

.method private static sameHistoryListContent(Ljava/util/List;Ljava/util/List;)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_8

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-ne v3, v4, :cond_2

    goto/16 :goto_1

    :cond_2
    if-eqz v3, :cond_7

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v3}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    return v0

    :cond_4
    const-string v5, "getProgress"

    const-wide/16 v8, 0x0

    invoke-static {v3, v5, v8, v9}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v6

    invoke-static {v4, v5, v8, v9}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v8

    cmp-long v5, v6, v8

    if-eqz v5, :cond_5

    return v0

    :cond_5
    const-string v5, "getEp"

    invoke-static {v3, v5, v0}, Lapp/patches/ui/MeUiHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v4, v5, v0}, Lapp/patches/ui/MeUiHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v5

    if-ne v6, v5, :cond_7

    const-string v5, "getSe"

    invoke-static {v3, v5, v0}, Lapp/patches/ui/MeUiHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v4, v5, v0}, Lapp/patches/ui/MeUiHelper;->invokeInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v5

    if-ne v6, v5, :cond_7

    const-string v5, "getCoverUrl"

    invoke-static {v3, v5}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lapp/patches/ui/MeUiHelper;->safeEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v5, "getTitle"

    invoke-static {v3, v5}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v5}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lapp/patches/ui/MeUiHelper;->safeEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    return v0

    :cond_6
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    return v0

    :cond_8
    const/4 v0, 0x1

    :cond_9
    :goto_2
    return v0
.end method

.method public static dedupeContinueWatchingList(Ljava/util/List;)Ljava/util/List;
    .locals 14

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_a

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const-wide/16 v12, 0x0

    const/4 v4, 0x0

    :goto_1
    add-int/lit8 v5, v2, -0x1

    if-ge v4, v5, :cond_5

    move v5, v4

    const-string v11, "getTimeStamp"

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v11, v12, v13}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v6

    add-int/lit8 v8, v4, 0x1

    :goto_2
    if-ge v8, v2, :cond_4

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v11, v12, v13}, Lapp/patches/ui/MeUiHelper;->invokeLong(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long v3, v9, v6

    if-lez v3, :cond_3

    move v5, v8

    move-wide v6, v9

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_4
    if-eq v5, v4, :cond_4_end

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v1, v4, v6}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v1, v5, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_4_end
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v2, :cond_a

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v7, :cond_7

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v5}, Lapp/patches/ui/MeUiHelper;->isSameContinueWatchingEntry(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-static {v9, v5}, Lapp/patches/ui/MeUiHelper;->recordMergedDuplicate(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x1

    goto :goto_5

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_7
    :goto_5
    if-nez v6, :cond_8

    invoke-static {v5}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lapp/patches/ui/MeUiHelper;->sCwFallbackCovers:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v7, Lapp/patches/ui/MeUiHelper;->sCwMergedSiblings:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_a
    :goto_6
    return-object v0
.end method

.method private static isSameContinueWatchingEntry(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v4

    :cond_2
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->getEntrySubjectId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->getEntrySubjectId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    if-ne v3, v5, :cond_3

    return v4

    :cond_3
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->getEntryDubs(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->getEntryDubs(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    if-eqz v5, :cond_4

    invoke-interface {v5, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    return v4

    :cond_4
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    if-eqz v3, :cond_5

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    return v4

    :cond_5
    if-eqz v3, :cond_8

    if-eqz v5, :cond_8

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    return v4

    :cond_8
    const-string v3, "getTitle"

    invoke-static {p0, v3}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/patches/ui/MeUiHelper;->normalizeCwTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v3}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/patches/ui/MeUiHelper;->normalizeCwTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_2

    :cond_9
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1

    :cond_a
    const-string v1, "getPlayMode"

    invoke-static {p0, v1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lapp/patches/ui/MeUiHelper;->safeEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c

    :cond_b
    :goto_1
    return v4

    :cond_c
    :goto_2
    return v0
.end method

.method private static getEntrySubjectId(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    const-string v0, "getSubjectId"

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "getCollectionId"

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static getEntryDubs(Ljava/lang/Object;)Ljava/util/List;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getDubs"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_1

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    :cond_1
    return-object v0
.end method

.method private static normalizeCwTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string v0, "\\s*[\\[\\(][^\\]\\)]*[\\]\\)]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static safeEquals(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    :cond_0
    if-nez p1, :cond_1

    move-object p1, v0

    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static recordMergedDuplicate(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 7

    if-eqz p0, :cond_a

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lapp/patches/ui/MeUiHelper;->sCwMergedSiblings:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "getCoverUrl"

    invoke-static {p0, v1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "getThumbnail"

    invoke-static {p0, v3}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v3}, Lapp/patches/ui/MeUiHelper;->invokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v3, Lapp/patches/ui/MeUiHelper;->sCwFallbackCovers:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    const/4 v5, 0x0

    if-nez v4, :cond_2

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object p0, v4, v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    :goto_0
    aget-object p0, v4, v5

    const-string v6, "http"

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    aput-object v1, v4, v5

    goto :goto_1

    :cond_4
    aget-object p0, v4, v5

    if-eqz p0, :cond_5

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    :cond_5
    if-eqz v1, :cond_6

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    const/4 p0, 0x0

    aput-object v1, v4, p0

    :cond_6
    :goto_1
    aget-object p0, v4, v2

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    :cond_7
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    aput-object p1, v4, v2

    goto :goto_2

    :cond_8
    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_9

    aput-object v1, v4, v2

    :cond_9
    :goto_2
    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    :goto_3
    return-void
.end method

.method private static deleteMergedSiblingsFromDbSync(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 2

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->playBeanKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lapp/patches/ui/MeUiHelper;->sCwMergedSiblings:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p0, v0}, Lapp/patches/ui/MeUiHelper;->deletePlayBeanSingleSync(Landroid/content/Context;Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static updateTaggedMeDockDot(Landroid/view/View;IZLandroid/content/Context;)V
    .locals 2

    .line 436
    if-nez p0, :cond_0

    .line 437
    return-void

    .line 439
    :cond_0
    const-string v0, "miku_me_dock_tab"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 440
    const/4 p1, 0x1

    invoke-static {p3, p0, p1}, Lapp/patches/ui/MeUiHelper;->syncDockTabPermissionDot(Landroid/content/Context;Landroid/view/View;Z)V

    .line 441
    return-void

    .line 443
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 444
    check-cast p0, Landroid/view/ViewGroup;

    .line 445
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 446
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->updateTaggedMeDockDot(Landroid/view/View;IZLandroid/content/Context;)V

    .line 445
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 449
    :cond_2
    return-void
.end method
