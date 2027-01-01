.class final Lcom/miku/tc/ColorOsPhysics$Light;
.super Landroid/graphics/drawable/Drawable;
.source "ColorOsPhysics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/ColorOsPhysics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Light"
.end annotation


# instance fields
.field a:F

.field private final clip:Landroid/graphics/Path;

.field private final paint:Landroid/graphics/Paint;

.field radius:F

.field x:F

.field y:F


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 589
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 590
    const/high16 v0, 0x43960000    # 300.0f

    iput v0, p0, Lcom/miku/tc/ColorOsPhysics$Light;->radius:F

    .line 591
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$Light;->paint:Landroid/graphics/Paint;

    .line 592
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$Light;->clip:Landroid/graphics/Path;

    return-void
.end method

.method synthetic constructor <init>(Lcom/miku/tc/ColorOsPhysics-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/miku/tc/ColorOsPhysics$Light;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 595
    iget v0, p0, Lcom/miku/tc/ColorOsPhysics$Light;->a:F

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return-void

    .line 596
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/ColorOsPhysics$Light;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 597
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v6, v1

    .line 598
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$Light;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    .line 599
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics$Light;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v5, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v7, v6, v1

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v8, v7

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 600
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$Light;->paint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$Light;->x:F

    iget v4, p0, Lcom/miku/tc/ColorOsPhysics$Light;->y:F

    const/high16 v5, 0x3f800000    # 1.0f

    iget v6, p0, Lcom/miku/tc/ColorOsPhysics$Light;->radius:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v6, 0x42180000    # 38.0f

    iget v7, p0, Lcom/miku/tc/ColorOsPhysics$Light;->a:F

    mul-float/2addr v7, v6

    float-to-int v6, v7

    .line 601
    const/16 v7, 0xff

    invoke-static {v6, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const v7, 0xffffff

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 600
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 602
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 603
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$Light;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 604
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$Light;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 605
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 606
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 609
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 607
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 608
    return-void
.end method
