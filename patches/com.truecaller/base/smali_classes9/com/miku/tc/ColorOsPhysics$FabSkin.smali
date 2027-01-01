.class final Lcom/miku/tc/ColorOsPhysics$FabSkin;
.super Landroid/graphics/drawable/Drawable;
.source "ColorOsPhysics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/ColorOsPhysics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FabSkin"
.end annotation


# instance fields
.field private final body:Landroid/graphics/Paint;

.field private final rim:Landroid/graphics/Paint;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 613
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 614
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    .line 615
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->rim:Landroid/graphics/Paint;

    return-void
.end method

.method synthetic constructor <init>(Lcom/miku/tc/ColorOsPhysics-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/miku/tc/ColorOsPhysics$FabSkin;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 629
    invoke-virtual {p0}, Lcom/miku/tc/ColorOsPhysics$FabSkin;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 630
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 631
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v3

    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 632
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 633
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 636
    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 11

    .line 618
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p1

    .line 619
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v0, v4

    sub-float v5, p1, v4

    add-float v7, p1, v4

    const v4, -0xd750c9

    const v6, -0xcb45bd

    const v8, -0xd954cc

    const v9, -0xdb57cd

    filled-new-array {v8, v9, v4, v6}, [I

    move-result-object v8

    const/4 v4, 0x4

    new-array v9, v4, [F

    fill-array-data v9, :array_0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 622
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    const v3, 0x3e051eb8    # 0.13f

    mul-float/2addr v3, v0

    const v4, 0x3d8f5c29    # 0.07f

    mul-float/2addr v4, v0

    const v5, 0x5a1fb832

    invoke-virtual {v1, v3, v6, v4, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 623
    iget-object v8, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->rim:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/RadialGradient;

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v0

    sub-float v3, p1, v3

    const p1, 0x3f1eb852    # 0.62f

    mul-float v4, v0, p1

    const p1, 0x70ff80

    const v0, 0x5570ff80

    filled-new-array {p1, p1, v0}, [I

    move-result-object v5

    const/4 p1, 0x3

    new-array v6, p1, [F

    fill-array-data v6, :array_1

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 626
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .locals 0

    .line 634
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 635
    return-void
.end method
