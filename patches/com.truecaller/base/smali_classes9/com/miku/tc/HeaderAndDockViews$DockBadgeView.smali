.class final Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;
.super Landroid/view/View;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/HeaderAndDockViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DockBadgeView"
.end annotation


# instance fields
.field private final bg:Landroid/graphics/Paint;

.field private count:I

.field private final text:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 773
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 768
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->bg:Landroid/graphics/Paint;

    .line 769
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    .line 774
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->bg:Landroid/graphics/Paint;

    const v1, -0xe57d01

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 775
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 776
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 777
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    const/16 v1, 0x258

    invoke-static {v1}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 778
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {p1, v1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 779
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->setVisibility(I)V

    .line 780
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 791
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->count:I

    if-gtz v0, :cond_0

    return-void

    .line 792
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->getWidth()I

    move-result v0

    .line 793
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->getHeight()I

    move-result v1

    .line 794
    if-lez v0, :cond_3

    if-gtz v1, :cond_1

    goto :goto_1

    .line 795
    :cond_1
    int-to-float v6, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v7, v6, v1

    .line 796
    int-to-float v5, v0

    iget-object v9, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->bg:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v8, v7

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 797
    iget p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->count:I

    const/16 v0, 0x63

    if-le p1, v0, :cond_2

    const-string p1, "99+"

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->count:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 798
    :goto_0
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result v0

    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    add-float/2addr v0, v3

    mul-float/2addr v0, v1

    sub-float/2addr v7, v0

    .line 799
    mul-float/2addr v5, v1

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->text:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v5, v7, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 800
    return-void

    .line 794
    :cond_3
    :goto_1
    return-void
.end method

.method setCount(I)V
    .locals 1

    .line 783
    iget v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->count:I

    if-ne v0, p1, :cond_0

    return-void

    .line 784
    :cond_0
    iput p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->count:I

    .line 785
    if-lez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->setVisibility(I)V

    .line 786
    invoke-virtual {p0}, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->invalidate()V

    .line 787
    return-void
.end method
