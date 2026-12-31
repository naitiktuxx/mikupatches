.class final Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;
.super Landroid/view/View;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DockActiveCapsuleView"
.end annotation


# instance fields
.field private activeTab:I

.field private anim:Landroid/animation/ValueAnimator;

.field private final paint:Landroid/graphics/Paint;

.field private pos:F

.field private final strokePaint:Landroid/graphics/Paint;


# direct methods
.method static bridge synthetic -$$Nest$fputpos(Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;F)V
    .locals 0

    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->pos:F

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 341
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 334
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->paint:Landroid/graphics/Paint;

    .line 335
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->strokePaint:Landroid/graphics/Paint;

    .line 336
    const/4 v0, -0x1

    iput v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->activeTab:I

    .line 342
    invoke-static {p1}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    .line 343
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->paint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    const v2, 0x2affffff

    goto :goto_0

    :cond_0
    const/high16 v2, 0x1c000000

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 344
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->strokePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 345
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr p1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 346
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->strokePaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_1

    const v0, 0x1cffffff

    goto :goto_1

    :cond_1
    const/high16 v0, 0x16000000

    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 347
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    .line 374
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->getWidth()I

    move-result v1

    .line 375
    invoke-virtual {v0}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->getHeight()I

    move-result v2

    .line 376
    if-lez v1, :cond_1

    if-gtz v2, :cond_0

    goto :goto_0

    .line 377
    :cond_0
    invoke-virtual {v0}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v6, v3

    .line 378
    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v6

    sub-float/2addr v1, v3

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v1, v4

    .line 379
    iget v4, v0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->pos:F

    mul-float/2addr v4, v1

    add-float v5, v6, v4

    .line 380
    int-to-float v2, v2

    sub-float v3, v2, v3

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float v9, v3, v12

    .line 381
    add-float v7, v5, v1

    sub-float v8, v2, v6

    iget-object v11, v0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->paint:Landroid/graphics/Paint;

    move v10, v9

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 382
    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    mul-float/2addr v1, v12

    .line 383
    add-float v14, v5, v1

    add-float v15, v6, v1

    sub-float v16, v7, v1

    sub-float v17, v8, v1

    sub-float/2addr v9, v1

    const/4 v1, 0x0

    invoke-static {v1, v9}, Ljava/lang/Math;->max(FF)F

    move-result v18

    invoke-static {v1, v9}, Ljava/lang/Math;->max(FF)F

    move-result v19

    iget-object v1, v0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->strokePaint:Landroid/graphics/Paint;

    move-object/from16 v13, p1

    move-object/from16 v20, v1

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 384
    return-void

    .line 376
    :cond_1
    :goto_0
    return-void
.end method

.method setActiveTab(IZ)V
    .locals 3

    .line 350
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->activeTab:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->pos:F

    int-to-float v1, p1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3a83126f    # 0.001f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    return-void

    .line 351
    :cond_0
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->activeTab:I

    .line 352
    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 353
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 354
    :cond_1
    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->getWidth()I

    move-result p2

    if-gtz p2, :cond_2

    goto :goto_0

    .line 359
    :cond_2
    iget p2, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->pos:F

    new-array v0, v0, [F

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->anim:Landroid/animation/ValueAnimator;

    .line 360
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xf0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 361
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->anim:Landroid/animation/ValueAnimator;

    sget-object p2, Lcom/miku/tc/UiTheme;->EASE_OUT:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 362
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView$1;

    invoke-direct {p2, p0}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView$1;-><init>(Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 369
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 370
    return-void

    .line 355
    :cond_3
    :goto_0
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->pos:F

    .line 356
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->invalidate()V

    .line 357
    return-void
.end method
