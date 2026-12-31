.class final Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "VectorIconDrawable"
.end annotation


# static fields
.field static final MORE:I = 0x1

.field static final SEARCH:I


# instance fields
.field private final kind:I

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(II)V
    .locals 2

    .line 501
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 499
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    .line 502
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->kind:I

    .line 503
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 504
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 505
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 509
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 510
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 511
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 512
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 513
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

    .line 514
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->kind:I

    .line 520
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    .line 514
    if-nez v0, :cond_1

    .line 515
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 516
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    const v1, 0x40066666    # 2.1f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 517
    const v0, 0x40c66666    # 6.2f

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 518
    const/high16 v7, 0x41a00000    # 20.0f

    iget-object v8, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    const v4, 0x41733333    # 15.2f

    const v5, 0x41733333    # 15.2f

    const/high16 v6, 0x41a00000    # 20.0f

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 520
    :cond_1
    move-object v3, p1

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 521
    const/high16 p1, 0x40c00000    # 6.0f

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x3fe00000    # 1.75f

    invoke-virtual {v3, v1, p1, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 522
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v1, v2, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 523
    const/high16 p1, 0x41900000    # 18.0f

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, p1, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 525
    :goto_0
    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    .line 526
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 530
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 528
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 529
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
