.class final Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ProfileCircleDrawable"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(I)V
    .locals 2

    .line 536
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 534
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    .line 537
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 538
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 539
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    const v0, 0x3fe66666    # 1.8f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 540
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 544
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 545
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 546
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 547
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 548
    const/high16 v0, 0x41100000    # 9.0f

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 549
    const/high16 v0, 0x40400000    # 3.0f

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41180000    # 9.5f

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 550
    const/4 v11, 0x0

    iget-object v12, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    const v5, 0x40d9999a    # 6.8f

    const/high16 v6, 0x41600000    # 14.0f

    const v7, 0x4189999a    # 17.2f

    const/high16 v8, 0x41b80000    # 23.0f

    const/high16 v9, 0x43430000    # 195.0f

    const/high16 v10, 0x43160000    # 150.0f

    move-object v4, p1

    invoke-virtual/range {v4 .. v12}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 551
    invoke-virtual {v4}, Landroid/graphics/Canvas;->restore()V

    .line 552
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 556
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 554
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 555
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
