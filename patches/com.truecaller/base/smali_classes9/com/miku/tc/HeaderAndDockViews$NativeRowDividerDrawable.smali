.class final Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NativeRowDividerDrawable"
.end annotation


# instance fields
.field private final leftPx:I

.field private final paint:Landroid/graphics/Paint;

.field private final rightMarginPx:I


# direct methods
.method constructor <init>(III)V
    .locals 1

    .line 392
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 390
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->paint:Landroid/graphics/Paint;

    .line 393
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->leftPx:I

    .line 394
    iput p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->rightMarginPx:I

    .line 395
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 396
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->paint:Landroid/graphics/Paint;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 397
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 401
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 402
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v5, v1, v2

    .line 403
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->leftPx:I

    add-int/2addr v1, v2

    int-to-float v4, v1

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->rightMarginPx:I

    sub-int/2addr v0, v1

    int-to-float v6, v0

    iget-object v8, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->paint:Landroid/graphics/Paint;

    move v7, v5

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 404
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 408
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 407
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
