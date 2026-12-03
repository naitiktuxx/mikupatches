.class final Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;
.super Landroid/view/View;
.source "PlayerV2FixesHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerV2FixesHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PortraitGestureBarView"
.end annotation


# instance fields
.field private final bgPaint:Landroid/graphics/Paint;

.field private final borderPaint:Landroid/graphics/Paint;

.field private final fillPaint:Landroid/graphics/Paint;

.field private final iconPaint:Landroid/graphics/Paint;

.field private final iconPath:Landroid/graphics/Path;

.field private isVolume:Z

.field private progress:I

.field private final rect:Landroid/graphics/RectF;

.field private final trackPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 541
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 530
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    .line 531
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    .line 532
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    .line 533
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    .line 534
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    .line 535
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    .line 536
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    .line 537
    const/4 p1, 0x0

    iput-boolean p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->isVolume:Z

    .line 538
    iput p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    .line 542
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    const v0, -0x66efede8

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 543
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 544
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    const v0, 0x36ffffff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 545
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 546
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v0

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 547
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 548
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 549
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 550
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    const v1, 0x52ffffff

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 551
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 552
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 553
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 554
    return-void
.end method

.method private dpF(F)F
    .locals 1

    .line 563
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 564
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40400000    # 3.0f

    :goto_0
    mul-float/2addr p1, v0

    return p1
.end method

.method private drawGlyph(Landroid/graphics/Canvas;FFF)V
    .locals 12

    .line 604
    move v6, p2

    move v7, p3

    const v1, 0x3dd70a3d    # 0.105f

    mul-float v1, v1, p4

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 605
    iget-boolean v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->isVolume:Z

    .line 623
    iget-object v3, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    .line 605
    if-nez v2, :cond_1

    .line 606
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 607
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 608
    const v1, 0x3e570a3d    # 0.21f

    mul-float v1, v1, p4

    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 609
    const/4 v1, 0x0

    move v8, v1

    :goto_0
    const/16 v1, 0x8

    if-ge v8, v1, :cond_0

    .line 610
    int-to-double v1, v8

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4010000000000000L    # 4.0

    div-double/2addr v1, v3

    .line 611
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 612
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 613
    const v2, 0x3ea3d70a    # 0.32f

    mul-float v2, v2, p4

    mul-float v4, v3, v2

    add-float/2addr v4, v6

    mul-float/2addr v2, v1

    add-float/2addr v2, v7

    const v5, 0x3ee147ae    # 0.44f

    mul-float v5, v5, p4

    mul-float/2addr v3, v5

    add-float/2addr v3, v6

    mul-float/2addr v1, v5

    add-float/2addr v1, v7

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    move v0, v4

    move v4, v1

    move v1, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 609
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 620
    :cond_0
    return-void

    .line 623
    :cond_1
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 624
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 625
    const v2, 0x3eb851ec    # 0.36f

    mul-float v2, v2, p4

    sub-float v2, v6, v2

    .line 626
    const v3, 0x3e23d70a    # 0.16f

    mul-float v3, v3, p4

    sub-float v4, v6, v3

    .line 627
    const v5, 0x3d75c28f    # 0.06f

    mul-float v5, v5, p4

    add-float/2addr v5, v6

    .line 628
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    const v9, 0x3e0f5c29    # 0.14f

    mul-float v9, v9, p4

    sub-float v10, v7, v9

    invoke-virtual {v8, v2, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 629
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v8, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 630
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    const v10, 0x3e99999a    # 0.3f

    mul-float v10, v10, p4

    sub-float v11, v7, v10

    invoke-virtual {v8, v5, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 631
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    add-float/2addr v10, v7

    invoke-virtual {v8, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 632
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    add-float/2addr v9, v7

    invoke-virtual {v8, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 633
    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v4, v2, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 634
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 635
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 637
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 638
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 639
    iget v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    if-gtz v1, :cond_2

    .line 640
    const v1, 0x3e3851ec    # 0.18f

    mul-float v1, v1, p4

    add-float/2addr v1, v6

    .line 641
    const v2, 0x3ec28f5c    # 0.38f

    mul-float v2, v2, p4

    add-float v3, v6, v2

    .line 642
    const v2, 0x3df5c28f    # 0.12f

    mul-float v2, v2, p4

    .line 643
    sub-float v4, v7, v2

    add-float/2addr v2, v7

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    move v0, v4

    move v4, v2

    move v2, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 644
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    move v0, v4

    move v4, v2

    move v2, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 645
    goto :goto_1

    .line 646
    :cond_2
    nop

    .line 647
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    const v1, 0x3ca3d70a    # 0.02f

    mul-float v1, v1, p4

    add-float v6, v5, v1

    sub-float v1, v6, v3

    sub-float v2, v7, v3

    add-float v4, v6, v3

    add-float/2addr v3, v7

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 648
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x3dc00000    # -48.0f

    const/high16 v3, 0x42c00000    # 96.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 649
    iget v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    const/16 v1, 0x23

    if-le v0, v1, :cond_3

    .line 650
    const v0, 0x3e8f5c29    # 0.28f

    mul-float v0, v0, p4

    .line 651
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    sub-float v2, v6, v0

    sub-float v3, v7, v0

    add-float/2addr v6, v0

    add-float/2addr v0, v7

    invoke-virtual {v1, v2, v3, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 652
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x3dc00000    # -48.0f

    const/high16 v3, 0x42c00000    # 96.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 655
    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 569
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->getWidth()I

    move-result v0

    .line 570
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->getHeight()I

    move-result v1

    .line 571
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto/16 :goto_1

    .line 573
    :cond_0
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 574
    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    int-to-float v0, v0

    sub-float v5, v0, v2

    int-to-float v1, v1

    sub-float v6, v1, v2

    invoke-virtual {v4, v2, v2, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 575
    mul-float/2addr v1, v3

    .line 576
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 577
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 579
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v2

    .line 580
    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v4

    .line 581
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v5

    .line 582
    nop

    .line 583
    mul-float v6, v4, v3

    add-float/2addr v6, v2

    .line 585
    invoke-direct {p0, p1, v6, v1, v4}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->drawGlyph(Landroid/graphics/Canvas;FFF)V

    .line 587
    add-float/2addr v4, v2

    add-float/2addr v4, v5

    .line 588
    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v5

    add-float/2addr v5, v4

    sub-float/2addr v0, v2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 589
    const v2, 0x40866666    # 4.2f

    invoke-direct {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v2

    .line 590
    mul-float/2addr v3, v2

    .line 591
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    sub-float v6, v1, v3

    add-float/2addr v1, v3

    invoke-virtual {v5, v4, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 592
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v7, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v3, v3, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 594
    iget v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    const/16 v7, 0x64

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v5, v8

    .line 595
    const/4 v8, 0x0

    cmpl-float v8, v5, v8

    if-lez v8, :cond_2

    .line 596
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    iget v9, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    if-le v9, v7, :cond_1

    const v7, -0x1af6ec

    goto :goto_0

    :cond_1
    const/4 v7, -0x1

    :goto_0
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 597
    sub-float v7, v0, v4

    mul-float/2addr v7, v5

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 598
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    add-float/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {v5, v4, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 599
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 601
    :cond_2
    return-void

    .line 571
    :cond_3
    :goto_1
    return-void
.end method

.method updateState(ZI)V
    .locals 0

    .line 557
    iput-boolean p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->isVolume:Z

    .line 558
    iput p2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    .line 559
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->invalidate()V

    .line 560
    return-void
.end method
