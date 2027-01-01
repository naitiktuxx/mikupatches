.class final Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HdPillDrawable"
.end annotation


# instance fields
.field private final bg:Landroid/graphics/Paint;

.field private final hPx:I

.field private final radiusPx:F

.field private final text:Landroid/graphics/Paint;

.field private final wPx:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 639
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 636
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->bg:Landroid/graphics/Paint;

    .line 637
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    .line 640
    const/high16 v0, 0x42140000    # 37.0f

    invoke-static {p1, v0}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->wPx:I

    .line 641
    const/high16 v0, 0x41d80000    # 27.0f

    invoke-static {p1, v0}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->hPx:I

    .line 642
    const/high16 v0, 0x40900000    # 4.5f

    invoke-static {p1, v0}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->radiusPx:F

    .line 643
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->bg:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 644
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 645
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 646
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    const/16 p3, 0x2bc

    invoke-static {p3}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 647
    iget-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    const/high16 p3, 0x419c0000    # 19.5f

    invoke-static {p1, p3}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 648
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 655
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 656
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v1

    iget v7, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->radiusPx:F

    iget v8, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->radiusPx:F

    iget-object v9, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->bg:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 657
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    int-to-float p1, p1

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->descent()F

    move-result v1

    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    add-float/2addr v1, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    sub-float/2addr p1, v1

    .line 658
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    const-string v3, "HD"

    invoke-virtual {v2, v3, v0, p1, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 659
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 651
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->hPx:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 650
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->wPx:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 663
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 661
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->bg:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 662
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->bg:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
