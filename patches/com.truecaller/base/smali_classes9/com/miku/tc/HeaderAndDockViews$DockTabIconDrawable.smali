.class final Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DockTabIconDrawable"
.end annotation


# instance fields
.field private final cutPaint:Landroid/graphics/Paint;

.field private final filled:Z

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final tab:I


# direct methods
.method constructor <init>(IZI)V
    .locals 2

    .line 418
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 414
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    .line 415
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->cutPaint:Landroid/graphics/Paint;

    .line 416
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    .line 419
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->tab:I

    .line 420
    iput-boolean p2, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->filled:Z

    .line 421
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 422
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    if-eqz p2, :cond_0

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    goto :goto_0

    :cond_0
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_0
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 423
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    const p2, 0x3ff33333    # 1.9f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 424
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 425
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 426
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->cutPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 427
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 22

    .line 431
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 432
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 433
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 434
    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v2, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 435
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41c00000    # 24.0f

    div-float/2addr v3, v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 436
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 437
    iget v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->tab:I

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, 0x41a00000    # 20.0f

    if-nez v2, :cond_1

    .line 438
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v5, 0x40d33333    # 6.6f

    const v6, 0x412ccccd    # 10.8f

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 439
    iget-object v7, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v12, 0x41533333    # 13.2f

    const v13, 0x418b3333    # 17.4f

    const/high16 v8, 0x41000000    # 8.0f

    const v9, 0x4159999a    # 13.6f

    const v10, 0x41266666    # 10.4f

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 440
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v5, 0x41766666    # 15.4f

    const v6, 0x41733333    # 15.2f

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 441
    iget-object v7, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v12, 0x41840000    # 16.5f

    const v13, 0x416e6666    # 14.9f

    const v8, 0x417b3333    # 15.7f

    const v9, 0x416e6666    # 14.9f

    const v10, 0x4180cccd    # 16.1f

    const v11, 0x416ccccd    # 14.8f

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 442
    iget-object v14, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v19, 0x41a00000    # 20.0f

    const/high16 v20, 0x41780000    # 15.5f

    const v15, 0x418ccccd    # 17.6f

    const v16, 0x4174cccd    # 15.3f

    const v17, 0x41966666    # 18.8f

    const/high16 v18, 0x41780000    # 15.5f

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 443
    iget-object v5, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v10, 0x41a80000    # 21.0f

    const/high16 v11, 0x41840000    # 16.5f

    const v6, 0x41a4cccd    # 20.6f

    const/high16 v7, 0x41780000    # 15.5f

    const/high16 v8, 0x41a80000    # 21.0f

    const v9, 0x417e6666    # 15.9f

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 444
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v5, 0x41a80000    # 21.0f

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 445
    iget-object v6, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v11, 0x41a00000    # 20.0f

    const/high16 v12, 0x41a80000    # 21.0f

    const/high16 v7, 0x41a80000    # 21.0f

    const v8, 0x41a4cccd    # 20.6f

    const v9, 0x41a4cccd    # 20.6f

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 446
    iget-object v13, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v18, 0x40400000    # 3.0f

    const/high16 v19, 0x40800000    # 4.0f

    const v14, 0x4129999a    # 10.6f

    const/high16 v15, 0x41a80000    # 21.0f

    const/high16 v16, 0x40400000    # 3.0f

    const v17, 0x41566666    # 13.4f

    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 447
    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v9, 0x40800000    # 4.0f

    const/high16 v10, 0x40400000    # 3.0f

    const/high16 v5, 0x40400000    # 3.0f

    const v6, 0x4059999a    # 3.4f

    const v7, 0x4059999a    # 3.4f

    const/high16 v8, 0x40400000    # 3.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 448
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v4, 0x40f00000    # 7.5f

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 449
    iget-object v5, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v10, 0x41080000    # 8.5f

    const/high16 v11, 0x40800000    # 4.0f

    const v6, 0x4101999a    # 8.1f

    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v8, 0x41080000    # 8.5f

    const v9, 0x4059999a    # 3.4f

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 450
    iget-object v12, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v17, 0x4111999a    # 9.1f

    const/high16 v18, 0x40f00000    # 7.5f

    const/high16 v13, 0x41080000    # 8.5f

    const v14, 0x40a66666    # 5.2f

    const v15, 0x410b3333    # 8.7f

    const v16, 0x40cccccd    # 6.4f

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 451
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v7, 0x410ccccd    # 8.8f

    const v8, 0x4109999a    # 8.6f

    const v3, 0x41133333    # 9.2f

    const v4, 0x40fccccd    # 7.9f

    const v5, 0x4111999a    # 9.1f

    const v6, 0x4104cccd    # 8.3f

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 452
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 453
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 454
    :cond_1
    iget v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->tab:I

    const/4 v5, 0x1

    const/high16 v7, 0x41400000    # 12.0f

    if-ne v2, v5, :cond_3

    .line 455
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v7, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 456
    iget-object v8, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v13, 0x40200000    # 2.5f

    const v14, 0x4138cccd    # 11.55f

    const/high16 v9, 0x40d80000    # 6.75f

    const/high16 v10, 0x40400000    # 3.0f

    const/high16 v11, 0x40200000    # 2.5f

    const v12, 0x40da3d71    # 6.82f

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 457
    iget-object v15, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v20, 0x4098f5c3    # 4.78f

    const v21, 0x41888f5c    # 17.07f

    const/high16 v16, 0x40200000    # 2.5f

    const v17, 0x415a6666    # 13.65f

    const v18, 0x40566666    # 3.35f

    const v19, 0x417947ae    # 15.58f

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 458
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v3, 0x40666666    # 3.6f

    const v4, 0x41a4cccd    # 20.6f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 459
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const v3, 0x40fe6666    # 7.95f

    const v4, 0x419a6666    # 19.3f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 460
    iget-object v8, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v13, 0x41400000    # 12.0f

    const v14, 0x41a0cccd    # 20.1f

    const v9, 0x4115999a    # 9.35f

    const v10, 0x419eb852    # 19.84f

    const v11, 0x412a3d71    # 10.64f

    const v12, 0x41a0cccd    # 20.1f

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 461
    iget-object v15, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v20, 0x41ac0000    # 21.5f

    const v21, 0x4138cccd    # 11.55f

    const/high16 v16, 0x418a0000    # 17.25f

    const v17, 0x41a0cccd    # 20.1f

    const/high16 v18, 0x41ac0000    # 21.5f

    const v19, 0x41823d71    # 16.28f

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 462
    iget-object v8, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v14, 0x40400000    # 3.0f

    const/high16 v9, 0x41ac0000    # 21.5f

    const v10, 0x40da3d71    # 6.82f

    const/high16 v11, 0x418a0000    # 17.25f

    const/high16 v12, 0x40400000    # 3.0f

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 463
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 464
    iget-boolean v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->filled:Z

    const v8, 0x4181999a    # 16.2f

    const v9, 0x40f9999a    # 7.8f

    const v10, 0x4138cccd    # 11.55f

    if-eqz v2, :cond_2

    .line 465
    const/high16 v5, 0x41c00000    # 24.0f

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v2

    .line 466
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 467
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->cutPaint:Landroid/graphics/Paint;

    const v4, 0x3faccccd    # 1.35f

    invoke-virtual {v1, v9, v10, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 468
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->cutPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v10, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 469
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->cutPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v10, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 470
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 471
    goto :goto_0

    .line 472
    :cond_2
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 473
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 474
    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 475
    const v3, 0x3f933333    # 1.15f

    invoke-virtual {v1, v9, v10, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 476
    invoke-virtual {v1, v7, v10, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 477
    invoke-virtual {v1, v8, v10, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 478
    goto :goto_0

    .line 480
    :cond_3
    const v2, 0x40733333    # 3.8f

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v1, v7, v5, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 481
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 482
    iget-object v5, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v10, 0x41400000    # 12.0f

    const/high16 v11, 0x41580000    # 13.5f

    const/high16 v6, 0x40a00000    # 5.0f

    const v7, 0x417ccccd    # 15.8f

    const v8, 0x41033333    # 8.2f

    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 483
    iget-object v12, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    const/high16 v17, 0x41980000    # 19.0f

    const/high16 v18, 0x41a00000    # 20.0f

    const v13, 0x417ccccd    # 15.8f

    const/high16 v14, 0x41580000    # 13.5f

    const/high16 v15, 0x41980000    # 19.0f

    const v16, 0x417ccccd    # 15.8f

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 484
    iget-boolean v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->filled:Z

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 485
    :cond_4
    iget-object v2, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 487
    :goto_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 488
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 492
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 490
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
