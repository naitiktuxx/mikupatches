.class final Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "InfoCircleDrawable"
.end annotation


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final sizePx:I

.field private final stroke:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 827
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 824
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    .line 825
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->fill:Landroid/graphics/Paint;

    .line 828
    const/high16 v0, 0x42380000    # 46.0f

    invoke-static {p1, v0}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->sizePx:I

    .line 829
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 830
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 831
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 832
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 833
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->fill:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 834
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 841
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 842
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 843
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    .line 844
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    int-to-float v4, v2

    .line 845
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    int-to-float v0, v0

    .line 846
    const/high16 v2, 0x42380000    # 46.0f

    div-float/2addr v1, v2

    .line 848
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    const v3, 0x4029999a    # 2.65f

    mul-float/2addr v3, v1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 849
    const v2, 0x41aa6666    # 21.3f

    mul-float/2addr v2, v1

    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 850
    const v2, 0x41233333    # 10.2f

    mul-float/2addr v2, v1

    sub-float v2, v0, v2

    const v3, 0x3fd33333    # 1.65f

    mul-float/2addr v3, v1

    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 851
    const v2, 0x40666666    # 3.6f

    mul-float/2addr v2, v1

    sub-float v5, v0, v2

    const v2, 0x411ccccd    # 9.8f

    mul-float/2addr v1, v2

    add-float v7, v0, v1

    iget-object v8, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    move v6, v4

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 852
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 837
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->sizePx:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 836
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->sizePx:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 856
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 854
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 855
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
