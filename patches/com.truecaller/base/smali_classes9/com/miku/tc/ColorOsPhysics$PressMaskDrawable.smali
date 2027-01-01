.class final Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ColorOsPhysics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/ColorOsPhysics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PressMaskDrawable"
.end annotation


# instance fields
.field private final allowMinPress:Z

.field private final clip:Landroid/graphics/Path;

.field private final dark:Z

.field private final isCircle:Z

.field private isPressed:Z

.field private final marginHPx:F

.field private final paint:Landroid/graphics/Paint;

.field private pendingRelease:Z

.field private final progress:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final radiusPx:F


# direct methods
.method public static synthetic $r8$lambda$VKLEgl8hFVkSHhenp9S3iMyF8ws(Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->onProgress(F)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;ZFF)V
    .locals 6

    .line 654
    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;-><init>(Landroid/content/Context;ZFFZ)V

    .line 655
    return-void
.end method

.method constructor <init>(Landroid/content/Context;ZFFZ)V
    .locals 6

    .line 657
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 647
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->paint:Landroid/graphics/Paint;

    .line 648
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->clip:Landroid/graphics/Path;

    .line 658
    invoke-static {p1}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->dark:Z

    .line 659
    iput-boolean p2, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->isCircle:Z

    .line 660
    iput-boolean p5, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->allowMinPress:Z

    .line 661
    iput p3, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->marginHPx:F

    .line 662
    iput p4, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->radiusPx:F

    .line 663
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->paint:Landroid/graphics/Paint;

    iget-boolean p2, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->dark:Z

    if-eqz p2, :cond_0

    const p2, 0x33ffffff

    goto :goto_0

    :cond_0
    const/high16 p2, 0x1f000000

    :goto_0
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 664
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 665
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    const p1, 0x3e99999a    # 0.3f

    invoke-static {p1}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v2

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v3

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable$0;

    invoke-direct {v5, p0}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable$0;-><init>(Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;)V

    const/4 v1, 0x0

    const v4, 0x3b03126f    # 0.002f

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->progress:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 666
    return-void
.end method

.method private onProgress(F)V
    .locals 2

    .line 669
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smclamp(FFF)F

    move-result p1

    .line 670
    iget-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->pendingRelease:Z

    if-eqz v0, :cond_0

    const v0, 0x3f333333    # 0.7f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    .line 671
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->pendingRelease:Z

    .line 672
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->progress:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v1}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 674
    :cond_0
    iget-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->dark:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x33

    goto :goto_0

    :cond_1
    const/16 v0, 0x1f

    .line 675
    :goto_0
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->paint:Landroid/graphics/Paint;

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 676
    invoke-virtual {p0}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->invalidateSelf()V

    .line 677
    return-void
.end method


# virtual methods
.method clearImmediate()V
    .locals 2

    .line 696
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->isPressed:Z

    .line 697
    iput-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->pendingRelease:Z

    .line 698
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->progress:Lcom/miku/tc/ColorOsPhysics$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/miku/tc/ColorOsPhysics$Spring;->snap(F)V

    .line 699
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 702
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    .line 703
    if-gtz v0, :cond_0

    return-void

    .line 704
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 705
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 706
    :cond_1
    iget-boolean v1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->isCircle:Z

    const/high16 v2, 0x3f000000    # 0.5f

    if-eqz v1, :cond_2

    .line 707
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    .line 708
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 709
    goto :goto_0

    .line 710
    :cond_2
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->marginHPx:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    sub-float/2addr v1, v3

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 711
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    .line 712
    cmpg-float v5, v1, v3

    if-lez v5, :cond_4

    cmpg-float v3, v4, v3

    if-gtz v3, :cond_3

    goto :goto_1

    .line 713
    :cond_3
    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->radiusPx:F

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float/2addr v5, v2

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 714
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 715
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v5, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->marginHPx:F

    add-float/2addr v3, v5

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 716
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->clip:Landroid/graphics/Path;

    invoke-static {v0, v1, v4, v2}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 717
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->clip:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 718
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 720
    :goto_0
    return-void

    .line 712
    :cond_4
    :goto_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 723
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 721
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 722
    return-void
.end method

.method setPressed(Z)V
    .locals 2

    .line 680
    iget-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->isPressed:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 681
    :cond_0
    iput-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->isPressed:Z

    .line 682
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 683
    iput-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->pendingRelease:Z

    .line 684
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->progress:Lcom/miku/tc/ColorOsPhysics$Spring;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    goto :goto_0

    .line 685
    :cond_1
    iget-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->allowMinPress:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->progress:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget p1, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    const v1, 0x3f333333    # 0.7f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_2

    .line 687
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->pendingRelease:Z

    goto :goto_0

    .line 689
    :cond_2
    iput-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->pendingRelease:Z

    .line 690
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->progress:Lcom/miku/tc/ColorOsPhysics$Spring;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 692
    :goto_0
    return-void
.end method
