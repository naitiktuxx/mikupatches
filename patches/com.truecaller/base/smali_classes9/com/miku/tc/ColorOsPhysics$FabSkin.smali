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


# static fields
.field private static final AMBIENT_COLOR:I = 0x1e000000

.field private static final FILL_DARK:I = -0xdb4dce

.field private static final FILL_LIGHT:I = -0xff42ed

.field private static final GLOW_RADIUS_RATIO:F = 0.805f

.field private static final GLOW_SHIFT_Y_RATIO:F = 0.6f


# instance fields
.field private ambRadius:F

.field private ambShiftY:F

.field private final ambient:Landroid/graphics/Paint;

.field private final body:Landroid/graphics/Paint;

.field private final ctx:Landroid/content/Context;

.field private final dark:Z

.field private final glow:Landroid/graphics/Paint;

.field private glowRadius:F

.field private glowShiftY:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 753
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 745
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambient:Landroid/graphics/Paint;

    .line 746
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glow:Landroid/graphics/Paint;

    .line 747
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    .line 754
    iput-object p1, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ctx:Landroid/content/Context;

    .line 755
    invoke-static {p1}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->dark:Z

    .line 756
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->dark:Z

    if-eqz v0, :cond_0

    const v0, -0xdb4dce

    goto :goto_0

    :cond_0
    const v0, -0xff42ed

    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 757
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 758
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 795
    invoke-virtual {p0}, Lcom/miku/tc/ColorOsPhysics$FabSkin;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 796
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 797
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    .line 798
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    .line 799
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    .line 800
    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambShiftY:F

    add-float/2addr v3, v2

    iget v4, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambRadius:F

    iget-object v5, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambient:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 801
    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowShiftY:F

    add-float/2addr v3, v2

    iget v4, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowRadius:F

    iget-object v5, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glow:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 802
    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->body:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 803
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 806
    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 21

    .line 761
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    .line 762
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    .line 763
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    .line 764
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v9

    .line 765
    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v1

    iput v2, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowShiftY:F

    .line 766
    const v2, 0x3f4e147b    # 0.805f

    mul-float/2addr v1, v2

    iput v1, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowRadius:F

    .line 767
    iget-boolean v1, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->dark:Z

    const/4 v10, 0x0

    if-eqz v1, :cond_0

    const/16 v1, 0x17

    goto :goto_0

    :cond_0
    move v1, v10

    .line 768
    :goto_0
    iget-boolean v2, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->dark:Z

    if-eqz v2, :cond_1

    const/16 v2, 0x75

    goto :goto_1

    :cond_1
    const/16 v2, 0x85

    .line 769
    :goto_1
    iget-boolean v4, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->dark:Z

    const/16 v5, 0x21

    const/16 v6, 0xd

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    move v4, v6

    .line 770
    :goto_2
    iget-object v11, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glow:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/RadialGradient;

    iget v8, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowShiftY:F

    add-float/2addr v8, v9

    iget v12, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowRadius:F

    .line 771
    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 773
    const/16 v14, 0x80

    invoke-static {v14, v1, v2, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v15

    .line 774
    const/16 v14, 0x64

    invoke-static {v14, v1, v2, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v16

    .line 775
    const/16 v14, 0x48

    invoke-static {v14, v1, v2, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v17

    .line 776
    invoke-static {v5, v1, v2, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v18

    .line 777
    invoke-static {v6, v1, v2, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v19

    .line 778
    invoke-static {v10, v1, v2, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v20

    filled-new-array/range {v15 .. v20}, [I

    move-result-object v6

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    move v4, v8

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v7

    move v5, v12

    move-object v7, v1

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 770
    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 784
    iget v1, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowShiftY:F

    iput v1, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambShiftY:F

    .line 785
    iget v1, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->glowRadius:F

    iput v1, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambRadius:F

    .line 786
    iget-object v1, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambient:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    iget v4, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambShiftY:F

    add-float/2addr v4, v9

    iget v5, v0, Lcom/miku/tc/ColorOsPhysics$FabSkin;->ambRadius:F

    .line 787
    invoke-static {v13, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v6, 0x1e000000

    filled-new-array {v6, v10}, [I

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [F

    fill-array-data v7, :array_1

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 786
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 792
    return-void

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f1eb852    # 0.62f
        0x3f3ae148    # 0.73f
        0x3f59999a    # 0.85f
        0x3f70a3d7    # 0.94f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .locals 0

    .line 804
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 805
    return-void
.end method
