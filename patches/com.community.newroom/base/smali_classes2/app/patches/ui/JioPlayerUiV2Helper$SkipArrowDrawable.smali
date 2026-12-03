.class public final Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "JioPlayerUiV2Helper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPlayerUiV2Helper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SkipArrowDrawable"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private animPhase:F

.field private final density:F

.field private final forward:Z

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 75
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 70
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    .line 72
    const/4 v0, 0x0

    iput v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->animPhase:F

    .line 76
    iput-boolean p2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->forward:Z

    .line 77
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 78
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p1, 0x40400000    # 3.0f

    :goto_0
    iput p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->density:F

    .line 79
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    .line 80
    iget-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 81
    iget-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    iget-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    iget p2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->density:F

    const v0, 0x40066666    # 2.1f

    mul-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 83
    iget-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 84
    iget-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 85
    return-void
.end method

.method static synthetic access$102(Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;F)F
    .locals 0

    .line 67
    iput p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->animPhase:F

    return p1
.end method

.method private bellOffset(FFF)F
    .locals 3

    .line 117
    cmpg-float v0, p1, p2

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 118
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v2, v0, p2

    .line 119
    sub-float/2addr p1, p2

    const p2, 0x3c23d70a    # 0.01f

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    div-float/2addr p1, p2

    .line 120
    cmpg-float p2, p1, v1

    if-lez p2, :cond_2

    cmpl-float p2, p1, v0

    if-ltz p2, :cond_1

    goto :goto_0

    .line 122
    :cond_1
    float-to-double p1, p1

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    double-to-float p1, p1

    mul-float/2addr p1, p3

    return p1

    .line 120
    :cond_2
    :goto_0
    return v1
.end method

.method private drawChevron(Landroid/graphics/Canvas;FFFFZ)V
    .locals 3

    .line 153
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 154
    nop

    .line 159
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    .line 154
    const v1, 0x3ecccccd    # 0.4f

    const v2, 0x3f19999a    # 0.6f

    if-eqz p6, :cond_0

    .line 155
    mul-float/2addr v2, p4

    sub-float p6, p2, v2

    sub-float v2, p3, p5

    invoke-virtual {v0, p6, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 156
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    mul-float/2addr p4, v1

    add-float/2addr p2, p4

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 157
    iget-object p2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    add-float/2addr p3, p5

    invoke-virtual {p2, p6, p3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 159
    :cond_0
    mul-float/2addr v2, p4

    add-float/2addr v2, p2

    sub-float p6, p3, p5

    invoke-virtual {v0, v2, p6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 160
    iget-object p6, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    mul-float/2addr p4, v1

    sub-float/2addr p2, p4

    invoke-virtual {p6, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 161
    iget-object p2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    add-float/2addr p3, p5

    invoke-virtual {p2, v2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 163
    :goto_0
    iget-object p2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->path:Landroid/graphics/Path;

    iget-object p3, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 164
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 127
    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 128
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 129
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 130
    if-lez v1, :cond_4

    if-gtz v2, :cond_0

    goto :goto_3

    .line 132
    :cond_0
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    int-to-float v1, v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, v1, v4

    add-float/2addr v3, v5

    .line 133
    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    int-to-float v2, v2

    mul-float v5, v2, v4

    add-float v9, v0, v5

    .line 134
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 135
    const v1, 0x3e428f5c    # 0.19f

    mul-float v10, v0, v1

    .line 136
    const v1, 0x3e570a3d    # 0.21f

    mul-float v11, v0, v1

    .line 137
    nop

    .line 138
    iget-boolean v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->forward:Z

    if-eqz v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/high16 v0, -0x40800000    # -1.0f

    .line 141
    :goto_0
    iget v1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->animPhase:F

    iget v2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->density:F

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v2, v5

    const/4 v5, 0x0

    invoke-direct {p0, v1, v5, v2}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->bellOffset(FFF)F

    move-result v1

    mul-float/2addr v1, v0

    .line 142
    iget v2, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->animPhase:F

    iget v5, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->density:F

    const/high16 v6, 0x40a00000    # 5.0f

    mul-float/2addr v5, v6

    const v6, 0x3e0f5c29    # 0.14f

    invoke-direct {p0, v2, v6, v5}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->bellOffset(FFF)F

    move-result v2

    mul-float/2addr v2, v0

    .line 145
    iget-boolean v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->forward:Z

    if-eqz v0, :cond_2

    mul-float v0, v10, v4

    add-float/2addr v0, v3

    goto :goto_1

    :cond_2
    mul-float v0, v10, v4

    sub-float v0, v3, v0

    .line 146
    :goto_1
    iget-boolean v5, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->forward:Z

    mul-float/2addr v4, v10

    if-eqz v5, :cond_3

    sub-float/2addr v3, v4

    goto :goto_2

    :cond_3
    add-float/2addr v3, v4

    .line 148
    :goto_2
    add-float v8, v0, v1

    iget-boolean v12, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->forward:Z

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v12}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->drawChevron(Landroid/graphics/Canvas;FFFFZ)V

    .line 149
    add-float v8, v3, v2

    iget-boolean v12, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->forward:Z

    invoke-direct/range {v6 .. v12}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->drawChevron(Landroid/graphics/Canvas;FFFFZ)V

    .line 150
    return-void

    .line 130
    :cond_4
    :goto_3
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 168
    const/4 v0, -0x3

    return v0
.end method

.method public playPulse()V
    .locals 3

    .line 88
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 91
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    .line 92
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x1a4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 93
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3f99999a    # 1.2f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 94
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$1;

    invoke-direct {v1, p0}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$1;-><init>(Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 101
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$2;

    invoke-direct {v1, p0}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$2;-><init>(Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 113
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 114
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .locals 1

    .line 166
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->invalidateSelf()V

    return-void
.end method
