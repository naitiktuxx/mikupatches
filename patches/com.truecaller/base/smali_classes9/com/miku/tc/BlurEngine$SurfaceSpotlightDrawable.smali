.class final Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "BlurEngine.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/BlurEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SurfaceSpotlightDrawable"
.end annotation


# instance fields
.field private final additive:Z

.field private final clip:Landroid/graphics/Path;

.field private cornerRadius:F

.field private final ctx:Landroid/content/Context;

.field private final endIntensityDark:F

.field private final endIntensityLight:F

.field private final endRadiusPx:F

.field private extinguishing:Z

.field private lastNs:J

.field private final paint:Landroid/graphics/Paint;

.field private progress:F

.field private running:Z

.field private final startRadiusPx:F

.field private target:F

.field private vel:F

.field private x:F

.field private y:F


# direct methods
.method constructor <init>(Landroid/content/Context;ZFFFFF)V
    .locals 2

    .line 369
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 361
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->paint:Landroid/graphics/Paint;

    .line 362
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->clip:Landroid/graphics/Path;

    .line 370
    iput-object p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->ctx:Landroid/content/Context;

    .line 371
    iput-boolean p2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->additive:Z

    .line 372
    iput p3, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->endIntensityDark:F

    .line 373
    iput p4, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->endIntensityLight:F

    .line 374
    iput p5, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->startRadiusPx:F

    .line 375
    iput p6, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->endRadiusPx:F

    .line 376
    iput p7, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->cornerRadius:F

    .line 377
    return-void
.end method

.method private animateTo(F)V
    .locals 2

    .line 417
    iput p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->target:F

    .line 418
    iget-boolean p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->running:Z

    if-nez p1, :cond_0

    .line 419
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->running:Z

    .line 420
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->lastNs:J

    .line 421
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 423
    :cond_0
    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 6

    .line 427
    iget-boolean v0, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->extinguishing:Z

    if-eqz v0, :cond_0

    const v0, 0x3ecccccd    # 0.4f

    goto :goto_0

    :cond_0
    const v0, 0x3e19999a    # 0.15f

    .line 428
    :goto_0
    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v3, v0

    div-double/2addr v1, v3

    .line 429
    mul-double/2addr v1, v1

    double-to-float v0, v1

    .line 430
    float-to-double v1, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    .line 431
    iget-wide v2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->lastNs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    const v2, 0x3c888889

    goto :goto_1

    :cond_1
    iget-wide v2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->lastNs:J

    sub-long v2, p1, v2

    long-to-float v2, v2

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v2, v3

    const v3, 0x3d03126f    # 0.032f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 432
    :goto_1
    iput-wide p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->lastNs:J

    .line 433
    :goto_2
    const/4 p1, 0x0

    cmpl-float p2, v2, p1

    if-lez p2, :cond_2

    .line 434
    const p1, 0x3b83126f    # 0.004f

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 435
    iget v3, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->vel:F

    iget v4, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->target:F

    iget v5, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->progress:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v0

    iget v5, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->vel:F

    mul-float/2addr v5, v1

    sub-float/2addr v4, v5

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    iput v3, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->vel:F

    .line 436
    iget v3, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->progress:F

    iget v4, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->vel:F

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    iput v3, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->progress:F

    .line 433
    sub-float/2addr v2, p1

    goto :goto_2

    .line 438
    :cond_2
    iget p2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->target:F

    iget v0, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->progress:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v0, 0x3b03126f    # 0.002f

    cmpg-float p2, p2, v0

    if-gez p2, :cond_3

    iget p2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->vel:F

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v0, 0x3d4ccccd    # 0.05f

    cmpg-float p2, p2, v0

    if-gez p2, :cond_3

    .line 439
    iget p2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->target:F

    iput p2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->progress:F

    .line 440
    iput p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->vel:F

    .line 441
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->running:Z

    goto :goto_3

    .line 443
    :cond_3
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 445
    :goto_3
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->invalidateSelf()V

    .line 446
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 17

    .line 450
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->progress:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 451
    const v5, 0x3ba3d70a    # 0.005f

    cmpg-float v5, v2, v5

    if-gtz v5, :cond_0

    return-void

    .line 452
    :cond_0
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    .line 453
    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    return-void

    .line 454
    :cond_1
    iget-object v6, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->ctx:Landroid/content/Context;

    invoke-static {v6}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v6

    .line 455
    if-eqz v6, :cond_2

    iget v7, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->endIntensityDark:F

    goto :goto_0

    :cond_2
    iget v7, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->endIntensityLight:F

    :goto_0
    mul-float/2addr v7, v2

    .line 456
    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/16 v8, 0xff

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 457
    if-gtz v7, :cond_3

    return-void

    .line 458
    :cond_3
    iget v9, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->startRadiusPx:F

    iget v10, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->endRadiusPx:F

    iget v11, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->startRadiusPx:F

    sub-float/2addr v10, v11

    mul-float/2addr v10, v2

    add-float/2addr v9, v10

    .line 459
    iget-boolean v10, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->extinguishing:Z

    if-eqz v10, :cond_4

    iget v10, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->endRadiusPx:F

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v10, v11

    sub-float v2, v3, v2

    mul-float/2addr v10, v2

    add-float/2addr v9, v10

    .line 460
    :cond_4
    nop

    .line 461
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->paint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/RadialGradient;

    iget v11, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->x:F

    iget v12, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->y:F

    .line 462
    invoke-static {v3, v9}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 464
    invoke-static {v7, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    int-to-float v7, v7

    const v9, 0x3f570a3d    # 0.84f

    mul-float/2addr v9, v7

    .line 465
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v9, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v14, v7

    .line 466
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v14, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    const v15, 0x3e23d70a    # 0.16f

    mul-float/2addr v7, v15

    .line 467
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v7, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    .line 468
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    filled-new-array {v3, v9, v14, v7, v4}, [I

    move-result-object v14

    const/4 v3, 0x5

    new-array v15, v3, [F

    fill-array-data v15, :array_0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 461
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 473
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_6

    .line 474
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->paint:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->additive:Z

    if-eqz v3, :cond_5

    if-eqz v6, :cond_5

    sget-object v3, Landroid/graphics/BlendMode;->PLUS:Landroid/graphics/BlendMode;

    goto :goto_1

    :cond_5
    sget-object v3, Landroid/graphics/BlendMode;->OVERLAY:Landroid/graphics/BlendMode;

    :goto_1
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 476
    :cond_6
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->clip:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    iget v6, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->cornerRadius:F

    invoke-static {v2, v3, v4, v6}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 477
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 478
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 479
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 480
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 481
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 485
    const/4 v0, -0x3

    return v0
.end method

.method handleTouch(Landroid/view/MotionEvent;)V
    .locals 2

    .line 384
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 385
    if-nez v0, :cond_0

    .line 386
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->x:F

    .line 387
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->y:F

    .line 388
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->extinguishing:Z

    .line 389
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->animateTo(F)V

    goto :goto_0

    .line 390
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 391
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->x:F

    .line 392
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->y:F

    .line 393
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->invalidateSelf()V

    goto :goto_0

    .line 394
    :cond_1
    const/4 p1, 0x1

    if-eq v0, p1, :cond_2

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 395
    :cond_2
    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->extinguishing:Z

    .line 396
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->animateTo(F)V

    .line 398
    :cond_3
    :goto_0
    return-void
.end method

.method setActivePoint(FFZ)V
    .locals 0

    .line 401
    if-eqz p3, :cond_1

    .line 402
    iput p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->x:F

    .line 403
    iput p2, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->y:F

    .line 404
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->extinguishing:Z

    .line 405
    iget p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->target:F

    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    .line 406
    invoke-direct {p0, p2}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->animateTo(F)V

    goto :goto_0

    .line 408
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->invalidateSelf()V

    goto :goto_0

    .line 410
    :cond_1
    iget p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->target:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-gtz p1, :cond_2

    iget p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->progress:F

    const p3, 0x3ba3d70a    # 0.005f

    cmpl-float p1, p1, p3

    if-lez p1, :cond_3

    .line 411
    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->extinguishing:Z

    .line 412
    invoke-direct {p0, p2}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->animateTo(F)V

    .line 414
    :cond_3
    :goto_0
    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 483
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 484
    return-void
.end method

.method setCornerRadius(F)V
    .locals 0

    .line 380
    iput p1, p0, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->cornerRadius:F

    .line 381
    return-void
.end method
