.class final Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "VoBadgeDrawable"
.end annotation


# instance fields
.field private final botSizePx:F

.field private final bottom:Ljava/lang/String;

.field private final hPx:I

.field private final paint:Landroid/graphics/Paint;

.field private final top:Ljava/lang/String;

.field private final topSizePx:F

.field private final wPx:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 596
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 594
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    .line 597
    iput-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->top:Ljava/lang/String;

    .line 598
    iput-object p3, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->bottom:Ljava/lang/String;

    .line 599
    const-string v0, "WiFi"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 600
    const/high16 v1, 0x41940000    # 18.5f

    invoke-static {p1, v1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->topSizePx:F

    .line 601
    if-eqz v0, :cond_0

    const/high16 v1, 0x41840000    # 16.5f

    :cond_0
    invoke-static {p1, v1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->botSizePx:F

    .line 602
    const/high16 v1, 0x41f80000    # 31.0f

    invoke-static {p1, v1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->hPx:I

    .line 603
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 604
    iget-object p4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 605
    iget-object p4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x2bc

    invoke-static {v1}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 606
    iget-object p4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    if-eqz v0, :cond_1

    const v1, 0x3f733333    # 0.95f

    goto :goto_0

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTextScaleX(F)V

    .line 607
    iget-object p4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->topSizePx:F

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 608
    iget-object p4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    .line 609
    iget-object p4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->botSizePx:F

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 610
    iget-object p4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p3

    .line 611
    if-eqz v0, :cond_2

    const/high16 p4, 0x42100000    # 36.0f

    goto :goto_1

    :cond_2
    const/high16 p4, 0x41d80000    # 27.0f

    :goto_1
    invoke-static {p1, p4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-int p2, p2

    add-int/lit8 p2, p2, 0x2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->wPx:I

    .line 612
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 619
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 620
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    .line 621
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->topSizePx:F

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 622
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->top:Ljava/lang/String;

    iget v3, v0, Landroid/graphics/Rect;->top:I

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 623
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->botSizePx:F

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 624
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->bottom:Ljava/lang/String;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v5, v3}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v0, v3

    int-to-float v0, v0

    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 625
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 615
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->hPx:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 614
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->wPx:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 629
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 627
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
