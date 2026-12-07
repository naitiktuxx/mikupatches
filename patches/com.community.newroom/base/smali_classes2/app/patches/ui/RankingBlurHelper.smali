.class public final Lapp/patches/ui/RankingBlurHelper;
.super Ljava/lang/Object;
.source "RankingBlurHelper.java"


# static fields
.field private static final KEY_BOUNCE_ATTACHED:I = 0x5f4d4b11

.field private static final KEY_CIRCLE_OUTLINE:I = 0x5f4d4b12

.field private static final PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

.field private static final PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;


# direct methods
.method static bridge synthetic -$$Nest$sfgetPRESS_DOWN_INTERP()Landroid/view/animation/DecelerateInterpolator;
    .locals 1

    sget-object v0, Lapp/patches/ui/RankingBlurHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPRESS_UP_INTERP()Landroid/view/animation/OvershootInterpolator;
    .locals 1

    sget-object v0, Lapp/patches/ui/RankingBlurHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/RankingBlurHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    .line 23
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3fe66666    # 1.8f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/RankingBlurHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyListTopPadding(Landroid/view/View;)V
    .locals 4

    .line 169
    if-nez p0, :cond_0

    .line 170
    return-void

    .line 172
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 173
    invoke-static {v0}, Lapp/patches/ui/RankingBlurHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0x2e

    invoke-static {v0, v2}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    add-int/2addr v1, v0

    .line 174
    nop

    .line 175
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 177
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 178
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 174
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 180
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 181
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 183
    :cond_1
    return-void
.end method

.method public static attachBounce(Landroid/view/View;)V
    .locals 5

    .line 235
    if-nez p0, :cond_0

    .line 236
    return-void

    .line 239
    :cond_0
    :try_start_0
    const-string v0, "com.miku.animation.BounceAnimationHelper"

    .line 242
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 239
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 244
    const-string v1, "attachTouchBounce"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/view/View;

    aput-object v4, v3, v2

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 245
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    return-void

    .line 247
    :catchall_0
    move-exception v0

    .line 250
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4b11

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 251
    return-void

    .line 253
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 254
    new-instance v0, Lapp/patches/ui/RankingBlurHelper$2;

    invoke-direct {v0}, Lapp/patches/ui/RankingBlurHelper$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 279
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 294
    if-nez p0, :cond_0

    .line 295
    mul-int/lit8 p1, p1, 0x3

    return p1

    .line 297
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 298
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static findBlurView(Landroid/view/View;)Landroid/view/View;
    .locals 6

    .line 220
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 221
    return-object v1

    .line 223
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 224
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 225
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 226
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 227
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 228
    return-object v3

    .line 225
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 231
    :cond_2
    return-object v1
.end method

.method public static getSidebarTopPaddingDp(Landroid/content/Context;)F
    .locals 2

    .line 157
    if-nez p0, :cond_0

    .line 158
    const/high16 p0, 0x42900000    # 72.0f

    return p0

    .line 160
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 161
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1

    .line 162
    const/high16 v0, 0x3f800000    # 1.0f

    .line 164
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/RankingBlurHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result p0

    .line 165
    int-to-float p0, p0

    div-float/2addr p0, v0

    const/high16 v0, 0x42380000    # 46.0f

    add-float/2addr p0, v0

    return p0
.end method

.method private static getStatusBarHeightPx(Landroid/content/Context;)I
    .locals 4

    .line 282
    if-nez p0, :cond_0

    .line 283
    const/4 p0, 0x0

    return p0

    .line 285
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 286
    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 287
    if-lez v1, :cond_1

    .line 288
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 290
    :cond_1
    const/16 v0, 0x18

    invoke-static {p0, v0}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static makeCircularView(Landroid/view/View;)V
    .locals 3

    .line 186
    if-eqz p0, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4b12

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 190
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 191
    new-instance v0, Lapp/patches/ui/RankingBlurHelper$1;

    invoke-direct {v0}, Lapp/patches/ui/RankingBlurHelper$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 200
    return-void

    .line 187
    :cond_1
    :goto_0
    return-void
.end method

.method public static setupHeaderAndBounce(Landroid/view/View;Landroid/view/View;I)V
    .locals 3

    .line 28
    if-nez p1, :cond_0

    .line 29
    return-void

    .line 31
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 32
    if-lez p2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lapp/patches/ui/RankingBlurHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result p2

    .line 34
    :goto_0
    const/16 v1, 0x4c

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v0, p2, v1, v2}, Lapp/patches/ui/RankingBlurHelper;->sizeBlurHeader(Landroid/view/View;Landroid/content/Context;IIF)V

    .line 36
    const/4 p2, 0x4

    invoke-static {v0, p2}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setElevation(F)V

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 38
    if-eqz p0, :cond_2

    .line 39
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 42
    :cond_2
    if-eqz v0, :cond_3

    .line 43
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string p2, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "iv_back"

    invoke-virtual {p0, v1, p2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 44
    if-eqz p0, :cond_3

    .line 45
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/RankingBlurHelper;->attachBounce(Landroid/view/View;)V

    .line 48
    :cond_3
    return-void
.end method

.method public static setupOperateHeader(Landroid/view/View;Landroid/view/View;)V
    .locals 4

    .line 67
    if-nez p0, :cond_0

    .line 68
    return-void

    .line 70
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 71
    invoke-static {v0}, Lapp/patches/ui/RankingBlurHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v1

    .line 72
    const/16 v2, 0x40

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1, v2, v3}, Lapp/patches/ui/RankingBlurHelper;->sizeBlurHeader(Landroid/view/View;Landroid/content/Context;IIF)V

    .line 73
    if-eqz p1, :cond_1

    .line 74
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 75
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setElevation(F)V

    .line 76
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 77
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "iv_back"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 78
    if-eqz v0, :cond_1

    .line 79
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/RankingBlurHelper;->attachBounce(Landroid/view/View;)V

    .line 82
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 83
    return-void
.end method

.method public static setupPlayListHeader(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 4

    .line 51
    if-nez p0, :cond_0

    .line 52
    return-void

    .line 54
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 55
    invoke-static {v0}, Lapp/patches/ui/RankingBlurHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v1

    .line 56
    const/16 v2, 0x44

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1, v2, v3}, Lapp/patches/ui/RankingBlurHelper;->sizeBlurHeader(Landroid/view/View;Landroid/content/Context;IIF)V

    .line 57
    if-eqz p1, :cond_1

    .line 58
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 59
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 60
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 62
    :cond_1
    invoke-static {p2}, Lapp/patches/ui/RankingBlurHelper;->attachBounce(Landroid/view/View;)V

    .line 63
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 64
    return-void
.end method

.method public static setupStaffFilmographyHeader(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 114
    if-eqz p0, :cond_0

    .line 115
    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 117
    :cond_0
    if-eqz p1, :cond_1

    .line 118
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 119
    invoke-static {p0}, Lapp/patches/ui/RankingBlurHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v0

    .line 120
    const/16 v1, 0x30

    invoke-static {p0, v1}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    add-int/2addr v0, p0

    invoke-virtual {p1, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 122
    :cond_1
    return-void
.end method

.method public static setupStaffHeader(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 4

    .line 87
    if-nez p0, :cond_0

    .line 88
    return-void

    .line 90
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 91
    invoke-static {v0}, Lapp/patches/ui/RankingBlurHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v1

    .line 92
    const/16 v2, 0x48

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Lapp/patches/ui/RankingBlurHelper;->sizeBlurHeader(Landroid/view/View;Landroid/content/Context;IIF)V

    .line 94
    if-eqz p1, :cond_2

    .line 95
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 96
    invoke-virtual {p1, v2, v1, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 97
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 98
    const/16 v3, 0x30

    invoke-static {v0, v3}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    add-int/2addr v1, v3

    .line 99
    if-eqz v2, :cond_1

    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v3, v1, :cond_1

    .line 100
    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 101
    invoke-virtual {p1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    :cond_1
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 104
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 107
    :cond_2
    invoke-static {p4}, Lapp/patches/ui/RankingBlurHelper;->makeCircularView(Landroid/view/View;)V

    .line 108
    invoke-static {p2}, Lapp/patches/ui/RankingBlurHelper;->attachBounce(Landroid/view/View;)V

    .line 109
    invoke-static {p3}, Lapp/patches/ui/RankingBlurHelper;->attachBounce(Landroid/view/View;)V

    .line 110
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 111
    return-void
.end method

.method private static sizeBlurHeader(Landroid/view/View;Landroid/content/Context;IIF)V
    .locals 1

    .line 204
    invoke-static {p0}, Lapp/patches/ui/RankingBlurHelper;->findBlurView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 205
    if-nez p0, :cond_0

    .line 206
    return-void

    .line 208
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 209
    invoke-static {p1, p3}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    add-int/2addr p2, p1

    .line 210
    if-eqz v0, :cond_1

    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p1, p2, :cond_1

    .line 211
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 212
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 215
    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusable(Z)V

    .line 216
    invoke-virtual {p0, p4}, Landroid/view/View;->setAlpha(F)V

    .line 217
    return-void
.end method

.method public static updateScrollBlurAlpha(Landroid/view/View;II)V
    .locals 1

    .line 125
    invoke-static {p0}, Lapp/patches/ui/RankingBlurHelper;->findBlurView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 126
    if-nez p0, :cond_0

    .line 127
    return-void

    .line 129
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3ba3d70a    # 0.005f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 130
    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    .line 132
    :cond_1
    return-void
.end method

.method public static updateStaffScrollBlurAlpha(Landroid/view/View;I)V
    .locals 4

    .line 135
    invoke-static {p0}, Lapp/patches/ui/RankingBlurHelper;->findBlurView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 136
    if-nez v0, :cond_0

    .line 137
    return-void

    .line 139
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 140
    const/16 v1, 0x28

    invoke-static {p0, v1}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 141
    const/16 v2, 0x9b

    invoke-static {p0, v2}, Lapp/patches/ui/RankingBlurHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 142
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    .line 144
    int-to-float v2, v1

    cmpg-float v3, p1, v2

    if-gtz v3, :cond_1

    .line 145
    const/4 p0, 0x0

    goto :goto_1

    .line 146
    :cond_1
    int-to-float v3, p0

    cmpl-float v3, p1, v3

    if-gez v3, :cond_3

    if-gt p0, v1, :cond_2

    goto :goto_0

    .line 149
    :cond_2
    sub-float/2addr p1, v2

    sub-int/2addr p0, v1

    int-to-float p0, p0

    div-float p0, p1, p0

    goto :goto_1

    .line 147
    :cond_3
    :goto_0
    const/high16 p0, 0x3f800000    # 1.0f

    .line 151
    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result p1

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v1, 0x3ba3d70a    # 0.005f

    cmpl-float p1, p1, v1

    if-lez p1, :cond_4

    .line 152
    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    .line 154
    :cond_4
    return-void
.end method
