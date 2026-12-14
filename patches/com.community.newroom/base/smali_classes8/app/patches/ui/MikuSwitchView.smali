.class public final Lapp/patches/ui/MikuSwitchView;
.super Landroid/view/View;
.source "MikuSwitchView.java"


# static fields
.field private static final COLOR_TRACK_OFF:I = -0xc5c5c0

.field private static final COLOR_TRACK_ON:I = -0x1af6ec


# instance fields
.field private mAnimator:Landroid/animation/ValueAnimator;

.field private mChecked:Z

.field private mProgress:F

.field private final mRect:Landroid/graphics/RectF;

.field private final mThumbPaint:Landroid/graphics/Paint;

.field private final mTrackPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 31
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lapp/patches/ui/MikuSwitchView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 35
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lapp/patches/ui/MikuSwitchView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 23
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mTrackPaint:Landroid/graphics/Paint;

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mThumbPaint:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mRect:Landroid/graphics/RectF;

    .line 40
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mThumbPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 41
    return-void
.end method

.method static synthetic access$002(Lapp/patches/ui/MikuSwitchView;F)F
    .locals 0

    .line 18
    iput p1, p0, Lapp/patches/ui/MikuSwitchView;->mProgress:F

    return p1
.end method

.method private static blendColor(IIF)I
    .locals 5

    .line 121
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 122
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 123
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 124
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 125
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 126
    invoke-static {v1, v2, v3, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method public isChecked()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lapp/patches/ui/MikuSwitchView;->mChecked:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 102
    invoke-virtual {p0}, Lapp/patches/ui/MikuSwitchView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 103
    invoke-virtual {p0}, Lapp/patches/ui/MikuSwitchView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 104
    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_1

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v1, v3

    .line 108
    iget-object v5, p0, Lapp/patches/ui/MikuSwitchView;->mTrackPaint:Landroid/graphics/Paint;

    const v6, -0x1af6ec

    iget v7, p0, Lapp/patches/ui/MikuSwitchView;->mProgress:F

    const v8, -0xc5c5c0

    invoke-static {v8, v6, v7}, Lapp/patches/ui/MikuSwitchView;->blendColor(IIF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 109
    iget-object v5, p0, Lapp/patches/ui/MikuSwitchView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v5, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 110
    iget-object v2, p0, Lapp/patches/ui/MikuSwitchView;->mRect:Landroid/graphics/RectF;

    iget-object v5, p0, Lapp/patches/ui/MikuSwitchView;->mTrackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 112
    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v1

    .line 113
    mul-float v5, v2, v3

    sub-float/2addr v1, v5

    div-float/2addr v1, v3

    .line 114
    add-float v3, v2, v1

    .line 115
    sub-float/2addr v0, v2

    sub-float/2addr v0, v1

    .line 116
    sub-float/2addr v0, v3

    iget v2, p0, Lapp/patches/ui/MikuSwitchView;->mProgress:F

    mul-float/2addr v0, v2

    add-float/2addr v3, v0

    .line 117
    iget-object v0, p0, Lapp/patches/ui/MikuSwitchView;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 118
    return-void

    .line 105
    :cond_1
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 45
    invoke-virtual {p0}, Lapp/patches/ui/MikuSwitchView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 46
    nop

    .line 47
    invoke-virtual {p0}, Lapp/patches/ui/MikuSwitchView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 46
    const/4 v2, 0x1

    const/high16 v3, 0x42300000    # 44.0f

    invoke-static {v2, v3, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 48
    const/high16 v2, 0x41c80000    # 25.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 49
    nop

    .line 50
    invoke-static {v1, p1}, Lapp/patches/ui/MikuSwitchView;->resolveSize(II)I

    move-result p1

    .line 51
    invoke-static {v0, p2}, Lapp/patches/ui/MikuSwitchView;->resolveSize(II)I

    move-result p2

    .line 49
    invoke-virtual {p0, p1, p2}, Lapp/patches/ui/MikuSwitchView;->setMeasuredDimension(II)V

    .line 52
    return-void
.end method

.method public setChecked(Z)V
    .locals 1

    .line 59
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 60
    return-void
.end method

.method public setChecked(ZZ)V
    .locals 3

    .line 71
    iget-boolean v0, p0, Lapp/patches/ui/MikuSwitchView;->mChecked:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_1

    .line 72
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput v1, p0, Lapp/patches/ui/MikuSwitchView;->mProgress:F

    .line 73
    invoke-virtual {p0}, Lapp/patches/ui/MikuSwitchView;->invalidate()V

    .line 74
    return-void

    .line 76
    :cond_1
    iput-boolean p1, p0, Lapp/patches/ui/MikuSwitchView;->mChecked:Z

    .line 77
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    .line 78
    :goto_1
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_3

    .line 79
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 80
    const/4 p1, 0x0

    iput-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    .line 82
    :cond_3
    if-eqz p2, :cond_5

    invoke-virtual {p0}, Lapp/patches/ui/MikuSwitchView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    .line 87
    :cond_4
    iget p1, p0, Lapp/patches/ui/MikuSwitchView;->mProgress:F

    const/4 p2, 0x2

    new-array p2, p2, [F

    const/4 v0, 0x0

    aput p1, p2, v0

    const/4 p1, 0x1

    aput v1, p2, p1

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    .line 88
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xaa

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 89
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 90
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lapp/patches/ui/MikuSwitchView$1;

    invoke-direct {p2, p0}, Lapp/patches/ui/MikuSwitchView$1;-><init>(Lapp/patches/ui/MikuSwitchView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 97
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 98
    return-void

    .line 83
    :cond_5
    :goto_2
    iput v1, p0, Lapp/patches/ui/MikuSwitchView;->mProgress:F

    .line 84
    invoke-virtual {p0}, Lapp/patches/ui/MikuSwitchView;->invalidate()V

    .line 85
    return-void
.end method

.method public setCheckedAnimated(Z)V
    .locals 1

    .line 67
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 68
    return-void
.end method

.method public setCheckedInstant(Z)V
    .locals 1

    .line 63
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 64
    return-void
.end method
