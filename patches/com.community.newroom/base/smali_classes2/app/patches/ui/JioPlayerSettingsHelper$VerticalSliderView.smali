.class final Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;
.super Landroid/view/View;
.source "JioPlayerSettingsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VerticalSliderView"
.end annotation


# instance fields
.field private final fillPaint:Landroid/graphics/Paint;

.field private progress:I

.field private final rect:Landroid/graphics/RectF;

.field private final trackPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 750
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 744
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->trackPaint:Landroid/graphics/Paint;

    .line 745
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->fillPaint:Landroid/graphics/Paint;

    .line 746
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->rect:Landroid/graphics/RectF;

    .line 747
    const/4 p1, 0x0

    iput p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->progress:I

    .line 751
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->trackPaint:Landroid/graphics/Paint;

    const v0, 0x52ffffff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 752
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->fillPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 753
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 761
    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->getWidth()I

    move-result v0

    .line 762
    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->getHeight()I

    move-result v1

    .line 763
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto :goto_1

    .line 764
    :cond_0
    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40600000    # 3.5f

    invoke-static {v2, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$100(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    .line 765
    int-to-float v0, v0

    sub-float/2addr v0, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    .line 766
    mul-float/2addr v3, v2

    .line 768
    iget-object v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->rect:Landroid/graphics/RectF;

    add-float/2addr v2, v0

    int-to-float v1, v1

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 769
    iget-object v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->rect:Landroid/graphics/RectF;

    iget-object v6, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 771
    iget v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->progress:I

    const/16 v6, 0x64

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v4, v7

    .line 772
    cmpl-float v5, v4, v5

    if-lez v5, :cond_2

    .line 773
    iget-object v5, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->fillPaint:Landroid/graphics/Paint;

    iget v7, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->progress:I

    if-le v7, v6, :cond_1

    const v6, -0x1af6ec

    goto :goto_0

    :cond_1
    const/4 v6, -0x1

    :goto_0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 774
    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    mul-float/2addr v5, v1

    .line 775
    iget-object v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4, v0, v5, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 776
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 778
    :cond_2
    return-void

    .line 763
    :cond_3
    :goto_1
    return-void
.end method

.method setProgress(I)V
    .locals 1

    .line 756
    const/16 v0, 0xc8

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->progress:I

    .line 757
    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->invalidate()V

    .line 758
    return-void
.end method
