.class final Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CallArrowDrawable"
.end annotation


# static fields
.field static final INCOMING:I = 0x0

.field static final INCOMING_WIFI:I = 0x3

.field static final MISSED:I = 0x2

.field static final MISSED_WIFI:I = 0x5

.field static final OUTGOING:I = 0x1

.field static final OUTGOING_WIFI:I = 0x4


# instance fields
.field private final fillPaint:Landroid/graphics/Paint;

.field private final kind:I

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(II)V
    .locals 2

    .line 688
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 685
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    .line 686
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 689
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->kind:I

    .line 690
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 691
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 692
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v0, 0x40666666    # 3.6f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 693
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 694
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 695
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 696
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->fillPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 697
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 701
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 702
    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 703
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 704
    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 705
    iget v2, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->kind:I

    const/4 v3, 0x3

    const/4 v9, 0x4

    if-eq v2, v3, :cond_3

    iget v2, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->kind:I

    if-eq v2, v9, :cond_3

    iget v2, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->kind:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_1

    goto :goto_0

    .line 723
    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v2, v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 724
    iget v1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->kind:I

    .line 730
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    .line 724
    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 725
    const v3, 0x40733333    # 3.8f

    const v4, 0x40733333    # 3.8f

    const v1, 0x41a33333    # 20.4f

    const v2, 0x41a33333    # 20.4f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 726
    const/high16 v4, 0x40600000    # 3.5f

    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x41733333    # 15.2f

    const/high16 v2, 0x40600000    # 3.5f

    const/high16 v3, 0x40600000    # 3.5f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 727
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40600000    # 3.5f

    const v2, 0x41733333    # 15.2f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 730
    :cond_2
    const v3, 0x41a1999a    # 20.2f

    const v4, 0x41a1999a    # 20.2f

    const/high16 v1, 0x40600000    # 3.5f

    const/high16 v2, 0x40600000    # 3.5f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 731
    const/high16 v4, 0x41a40000    # 20.5f

    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x410ccccd    # 8.8f

    const/high16 v2, 0x41a40000    # 20.5f

    const/high16 v3, 0x41a40000    # 20.5f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 732
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a40000    # 20.5f

    const v2, 0x410ccccd    # 8.8f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 706
    :cond_3
    :goto_0
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x420c0000    # 35.0f

    div-float/2addr v2, v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x41d80000    # 27.0f

    div-float/2addr v1, v3

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 707
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v2, 0x406ccccd    # 3.7f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 708
    const/4 v7, 0x0

    iget-object v8, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v1, -0x3f500000    # -5.5f

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41fc0000    # 31.5f

    const/high16 v4, 0x42240000    # 41.0f

    const/high16 v5, -0x3cfc0000    # -132.0f

    const/high16 v6, 0x42a80000    # 84.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 709
    iget-object v8, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, 0x41c40000    # 24.5f

    const/high16 v4, 0x42080000    # 34.0f

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 710
    const/high16 v1, 0x40400000    # 3.0f

    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->fillPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x41500000    # 13.0f

    const/high16 v4, 0x41a40000    # 20.5f

    invoke-virtual {p1, v3, v4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 711
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v2, 0x402ccccd    # 2.7f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 712
    iget v1, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->kind:I

    .line 717
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    .line 712
    if-ne v1, v9, :cond_4

    .line 713
    const v3, 0x41e9999a    # 29.2f

    const v4, 0x415ccccd    # 13.8f

    const v1, 0x41e9999a    # 29.2f

    const v2, 0x41c1999a    # 24.2f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 714
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x41cccccd    # 25.6f

    const/high16 v2, 0x418c0000    # 17.5f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 715
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x42033333    # 32.8f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 717
    :cond_4
    const v3, 0x41e9999a    # 29.2f

    const v4, 0x41c1999a    # 24.2f

    const v1, 0x41e9999a    # 29.2f

    const v2, 0x415ccccd    # 13.8f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 718
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x41cccccd    # 25.6f

    const/high16 v2, 0x41a40000    # 20.5f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 719
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x42033333    # 32.8f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 721
    :goto_1
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x40666666    # 3.6f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 735
    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 736
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 740
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 738
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 739
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
