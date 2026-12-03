.class public Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PlayPauseMorphDrawable.java"


# instance fields
.field private mAnimator:Landroid/animation/ValueAnimator;

.field private mIsPlaying:Z

.field private final mLeftPath:Landroid/graphics/Path;

.field private final mPaint:Landroid/graphics/Paint;

.field private mProgress:F

.field private final mRightPath:Landroid/graphics/Path;

.field private mTargetProgress:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 24
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mProgress:F

    .line 17
    iput v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mTargetProgress:F

    .line 18
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mIsPlaying:Z

    .line 20
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    .line 21
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    .line 25
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    .line 26
    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 27
    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 28
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p1, 0x40400000    # 3.0f

    .line 30
    :goto_0
    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/CornerPathEffect;

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr p1, v2

    invoke-direct {v1, p1}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)V

    .line 31
    return-void
.end method

.method static synthetic access$002(Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;F)F
    .locals 0

    .line 15
    iput p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mProgress:F

    return p1
.end method

.method private static lerp(FFF)F
    .locals 0

    .line 34
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 17

    .line 78
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 79
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 80
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    .line 81
    if-lez v3, :cond_1

    if-gtz v4, :cond_0

    goto/16 :goto_0

    .line 83
    :cond_0
    iget v5, v2, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    int-to-float v3, v3

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, v3, v6

    add-float/2addr v5, v7

    .line 84
    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    int-to-float v4, v4

    mul-float v7, v4, v6

    add-float/2addr v2, v7

    .line 86
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const v4, 0x3f2e147b    # 0.68f

    mul-float/2addr v3, v4

    .line 87
    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v3

    .line 90
    const v7, 0x3e6b851f    # 0.23f

    mul-float/2addr v7, v3

    sub-float v7, v5, v7

    .line 91
    const v8, 0x3e8a3d71    # 0.27f

    mul-float/2addr v8, v3

    add-float/2addr v8, v5

    .line 92
    add-float v9, v7, v8

    mul-float/2addr v9, v6

    .line 93
    sub-float v10, v2, v4

    .line 94
    add-float v11, v2, v4

    .line 95
    mul-float/2addr v4, v6

    .line 98
    const v6, 0x3e0a3d71    # 0.135f

    mul-float/2addr v6, v3

    .line 99
    const v12, 0x3dae147b    # 0.085f

    mul-float/2addr v3, v12

    .line 100
    sub-float v12, v5, v3

    .line 101
    sub-float v13, v12, v6

    .line 102
    add-float/2addr v5, v3

    .line 103
    add-float/2addr v6, v5

    .line 105
    iget v3, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mProgress:F

    .line 108
    iget-object v14, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    invoke-virtual {v14}, Landroid/graphics/Path;->reset()V

    .line 109
    iget-object v14, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    invoke-static {v7, v13, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v15

    move/from16 v16, v4

    invoke-static {v10, v10, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v4

    invoke-virtual {v14, v15, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 110
    iget-object v4, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    invoke-static {v9, v12, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v14

    sub-float v15, v2, v16

    invoke-static {v15, v10, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v1

    invoke-virtual {v4, v14, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 111
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    invoke-static {v9, v12, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v4

    add-float v12, v2, v16

    invoke-static {v12, v11, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v14

    invoke-virtual {v1, v4, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 112
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    invoke-static {v7, v13, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v4

    invoke-static {v11, v11, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v7

    invoke-virtual {v1, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 113
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 116
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 117
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    invoke-static {v9, v5, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v4

    invoke-static {v15, v10, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v7

    invoke-virtual {v1, v4, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 118
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    invoke-static {v8, v6, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v4

    invoke-static {v2, v10, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v7

    invoke-virtual {v1, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 119
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    invoke-static {v8, v6, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v4

    invoke-static {v2, v11, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v2

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 120
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    invoke-static {v9, v5, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v2

    invoke-static {v12, v11, v3}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->lerp(FFF)F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 121
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 123
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mLeftPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 124
    iget-object v1, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mRightPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 125
    return-void

    .line 81
    :cond_1
    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 141
    const/4 v0, -0x3

    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 38
    iget-boolean v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mIsPlaying:Z

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 130
    invoke-virtual {p0}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->invalidateSelf()V

    .line 131
    return-void
.end method

.method public setColor(I)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 43
    invoke-virtual {p0}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->invalidateSelf()V

    .line 44
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 136
    invoke-virtual {p0}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->invalidateSelf()V

    .line 137
    return-void
.end method

.method public setPlaying(ZZ)V
    .locals 5

    .line 47
    if-eqz p1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 48
    :goto_0
    iget-boolean v1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mIsPlaying:Z

    const/4 v2, 0x0

    const v3, 0x3a83126f    # 0.001f

    const/4 v4, 0x1

    if-ne v1, p1, :cond_2

    iget v1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mTargetProgress:F

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v3

    if-lez v1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v1, v4

    .line 49
    :goto_2
    iput-boolean p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mIsPlaying:Z

    .line 50
    iput v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mTargetProgress:F

    .line 51
    if-nez v1, :cond_3

    iget p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mProgress:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v3

    if-gez p1, :cond_3

    .line 52
    return-void

    .line 54
    :cond_3
    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_4

    .line 55
    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 56
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    .line 58
    :cond_4
    if-nez p2, :cond_5

    .line 59
    iput v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mProgress:F

    .line 60
    invoke-virtual {p0}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->invalidateSelf()V

    .line 61
    return-void

    .line 63
    :cond_5
    iget p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mProgress:F

    const/4 p2, 0x2

    new-array p2, p2, [F

    aput p1, p2, v2

    aput v0, p2, v4

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    .line 64
    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 65
    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const v0, 0x3fa66666    # 1.3f

    invoke-direct {p2, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 66
    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable$1;

    invoke-direct {p2, p0}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable$1;-><init>(Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 73
    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 74
    return-void
.end method
