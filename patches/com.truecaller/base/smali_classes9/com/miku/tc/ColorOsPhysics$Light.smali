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
    .locals 14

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

    int-to-float v1, v1

    .line 598
    iget v2, p0, Lcom/miku/tc/ColorOsPhysics$Light;->a:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 599
    const/high16 v4, 0x42180000    # 38.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 600
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_1

    .line 601
    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics$Light;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/BlendMode;->PLUS:Landroid/graphics/BlendMode;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 603
    :cond_1
    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics$Light;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, v1, v6

    invoke-static {v4, v5, v1, v7}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 605
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$Light;->paint:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/RadialGradient;

    iget v8, p0, Lcom/miku/tc/ColorOsPhysics$Light;->x:F

    iget v9, p0, Lcom/miku/tc/ColorOsPhysics$Light;->y:F

    iget v4, p0, Lcom/miku/tc/ColorOsPhysics$Light;->radius:F

    .line 606
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 608
    const/16 v3, 0xff

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    int-to-float v2, v2

    const v5, 0x3f570a3d    # 0.84f

    mul-float/2addr v5, v2

    .line 609
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v5, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    mul-float/2addr v6, v2

    .line 610
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const v11, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v11

    .line 611
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const v3, 0xffffff

    filled-new-array {v4, v5, v6, v2, v3}, [I

    move-result-object v11

    const/4 v2, 0x5

    new-array v12, v2, [F

    fill-array-data v12, :array_0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v7 .. v13}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 605
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 616
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 617
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$Light;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 618
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$Light;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 619
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 620
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 623
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 621
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 622
    return-void
.end method
