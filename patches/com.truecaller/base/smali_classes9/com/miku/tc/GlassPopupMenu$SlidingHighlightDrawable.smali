.class final Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "GlassPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/GlassPopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SlidingHighlightDrawable"
.end annotation


# instance fields
.field private final alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final clip:Landroid/graphics/Path;

.field private final dark:Z

.field private hasPos:Z

.field private final heightSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final marginHPx:F

.field private final paint:Landroid/graphics/Paint;

.field private final radiusPx:F

.field private final topSpring:Lcom/miku/tc/ColorOsPhysics$Spring;


# direct methods
.method constructor <init>(ZFF)V
    .locals 7

    .line 740
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 733
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->paint:Landroid/graphics/Paint;

    .line 734
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->clip:Landroid/graphics/Path;

    .line 741
    iput-boolean p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->dark:Z

    .line 742
    iput p2, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->marginHPx:F

    .line 743
    iput p3, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->radiusPx:F

    .line 744
    iget-object p2, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->paint:Landroid/graphics/Paint;

    if-eqz p1, :cond_0

    const p1, 0x33ffffff

    goto :goto_0

    :cond_0
    const/high16 p1, 0x1f000000

    :goto_0
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 745
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 746
    const p1, 0x3e3851ec    # 0.18f

    invoke-static {p1}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v2

    .line 747
    nop

    .line 748
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$1;

    invoke-direct {v5, p0}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$1;-><init>(Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;)V

    const/4 v1, 0x0

    const v3, 0x3f5c28f6    # 0.86f

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->topSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 751
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$2;

    invoke-direct {v5, p0}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$2;-><init>(Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;)V

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->heightSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 754
    new-instance v1, Lcom/miku/tc/ColorOsPhysics$Spring;

    const p1, 0x3e23d70a    # 0.16f

    invoke-static {p1}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v3

    new-instance v6, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$3;

    invoke-direct {v6, p0}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable$3;-><init>(Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;)V

    const/4 v2, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3b03126f    # 0.002f

    invoke-direct/range {v1 .. v6}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 757
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 778
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v0, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 779
    const v2, 0x3ba3d70a    # 0.005f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_0

    return-void

    .line 780
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 781
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->marginHPx:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 782
    iget-object v4, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->heightSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v4, v4, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 783
    cmpg-float v5, v3, v1

    if-lez v5, :cond_3

    cmpg-float v1, v4, v1

    if-gtz v1, :cond_1

    goto :goto_1

    .line 784
    :cond_1
    iget-boolean v1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->dark:Z

    if-eqz v1, :cond_2

    const/16 v1, 0x33

    goto :goto_0

    :cond_2
    const/16 v1, 0x1f

    .line 785
    :goto_0
    iget-object v5, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->paint:Landroid/graphics/Paint;

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 786
    iget v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->radiusPx:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v1, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 787
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 788
    iget v1, v2, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v5, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->marginHPx:F

    add-float/2addr v1, v5

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget-object v5, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->topSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v5, v5, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    add-float/2addr v2, v5

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 789
    iget-object v1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->clip:Landroid/graphics/Path;

    invoke-static {v1, v3, v4, v0}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 790
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->clip:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 791
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 792
    return-void

    .line 783
    :cond_3
    :goto_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 795
    const/4 v0, -0x3

    return v0
.end method

.method hide()V
    .locals 3

    .line 773
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v1, 0x3e75c28f    # 0.24f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 774
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 775
    return-void
.end method

.method moveTo(FF)V
    .locals 2

    .line 760
    iget-boolean v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->hasPos:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v0, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    goto :goto_0

    .line 765
    :cond_0
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->topSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 766
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->heightSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, p2}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    goto :goto_1

    .line 761
    :cond_1
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->hasPos:Z

    .line 762
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->topSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1}, Lcom/miku/tc/ColorOsPhysics$Spring;->snap(F)V

    .line 763
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->heightSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, p2}, Lcom/miku/tc/ColorOsPhysics$Spring;->snap(F)V

    .line 768
    :goto_1
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    const p2, 0x3e0f5c29    # 0.14f

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 769
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$SlidingHighlightDrawable;->alphaSpring:Lcom/miku/tc/ColorOsPhysics$Spring;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 770
    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 793
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 794
    return-void
.end method
