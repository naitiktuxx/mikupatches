.class final Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "JioPlayerSettingsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GestureGlyphDrawable"
.end annotation


# instance fields
.field private final isMuted:Z

.field private final isVolume:Z

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(ZZ)V
    .locals 2

    .line 787
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 784
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    .line 785
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    .line 788
    iput-boolean p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->isVolume:Z

    .line 789
    iput-boolean p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->isMuted:Z

    .line 790
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 791
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 792
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 793
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 796
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    .line 797
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v8, v2

    .line 798
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v9, v2

    .line 799
    iget v2, v7, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v10, v8, v3

    add-float v11, v2, v10

    .line 800
    iget v2, v7, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float/2addr v3, v9

    add-float v12, v2, v3

    .line 801
    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v8

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 802
    iget-boolean v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->isVolume:Z

    .line 817
    iget-object v4, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    .line 802
    if-nez v3, :cond_0

    .line 804
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 805
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 806
    const v2, 0x3e570a3d    # 0.21f

    mul-float/2addr v2, v8

    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 807
    const/4 v2, 0x0

    move v7, v2

    :goto_0
    const/16 v2, 0x8

    if-ge v7, v2, :cond_2

    .line 808
    int-to-double v2, v7

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    div-double/2addr v2, v4

    .line 809
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3ea3d70a    # 0.32f

    mul-float v6, v8, v5

    mul-float/2addr v4, v6

    add-float/2addr v4, v11

    .line 810
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v6, v13

    mul-float/2addr v5, v9

    mul-float/2addr v6, v5

    add-float/2addr v6, v12

    .line 811
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v5, v13

    const v10, 0x3ee147ae    # 0.44f

    mul-float v13, v8, v10

    mul-float/2addr v5, v13

    add-float/2addr v5, v11

    .line 812
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v10, v9

    mul-float/2addr v2, v10

    add-float/2addr v2, v12

    .line 813
    move v3, v6

    iget-object v6, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    move v15, v5

    move v5, v2

    move v2, v4

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 807
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 817
    :cond_0
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 818
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 819
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    iget v6, v7, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    const v11, 0x3ec28f5c    # 0.38f

    mul-float/2addr v11, v9

    add-float/2addr v6, v11

    invoke-virtual {v3, v4, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 820
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v6, 0x3eae147b    # 0.34f

    mul-float/2addr v6, v8

    add-float/2addr v4, v6

    iget v12, v7, Landroid/graphics/Rect;->top:I

    int-to-float v12, v12

    add-float/2addr v12, v11

    invoke-virtual {v3, v4, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 821
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v11, 0x3f0f5c29    # 0.56f

    mul-float/2addr v11, v8

    add-float/2addr v4, v11

    iget v12, v7, Landroid/graphics/Rect;->top:I

    int-to-float v12, v12

    const v13, 0x3e4ccccd    # 0.2f

    mul-float/2addr v13, v9

    add-float/2addr v12, v13

    invoke-virtual {v3, v4, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 822
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v4, v11

    iget v11, v7, Landroid/graphics/Rect;->top:I

    int-to-float v11, v11

    const v12, 0x3f4ccccd    # 0.8f

    mul-float/2addr v12, v9

    add-float/2addr v11, v12

    invoke-virtual {v3, v4, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 823
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v4, v6

    iget v6, v7, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    const v11, 0x3f1eb852    # 0.62f

    mul-float/2addr v11, v9

    add-float/2addr v6, v11

    invoke-virtual {v3, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 824
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v4, v5

    iget v5, v7, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float/2addr v5, v11

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 825
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 826
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 828
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 829
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 830
    iget-boolean v2, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->isMuted:Z

    const v11, 0x3f6147ae    # 0.88f

    if-eqz v2, :cond_1

    .line 831
    iget v2, v7, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    const v3, 0x3f2e147b    # 0.68f

    mul-float v10, v8, v3

    add-float/2addr v2, v10

    iget v3, v7, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    const v4, 0x3eb851ec    # 0.36f

    mul-float v12, v9, v4

    add-float/2addr v3, v12

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    mul-float/2addr v8, v11

    add-float/2addr v4, v8

    iget v5, v7, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    const v6, 0x3f23d70a    # 0.64f

    mul-float/2addr v9, v6

    add-float/2addr v5, v9

    iget-object v6, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 832
    iget v1, v7, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    add-float v2, v1, v8

    iget v1, v7, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    add-float v3, v1, v12

    iget v1, v7, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    add-float v4, v1, v10

    iget v1, v7, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    add-float v5, v1, v9

    iget-object v6, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 834
    :cond_1
    new-instance v2, Landroid/graphics/RectF;

    iget v1, v7, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    add-float/2addr v1, v10

    iget v3, v7, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    const v4, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v4, v9

    add-float/2addr v3, v4

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v5, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    iget v5, v7, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    const v6, 0x3f2b851f    # 0.67f

    mul-float/2addr v9, v6

    add-float/2addr v5, v9

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 835
    const/4 v5, 0x0

    iget-object v6, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x3dc00000    # -48.0f

    const/high16 v4, 0x42c00000    # 96.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 836
    new-instance v2, Landroid/graphics/RectF;

    iget v1, v7, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    add-float/2addr v1, v10

    iget v3, v7, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    add-float/2addr v3, v13

    iget v4, v7, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    mul-float/2addr v8, v11

    add-float/2addr v4, v8

    iget v5, v7, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float/2addr v5, v12

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 837
    const/4 v5, 0x0

    iget-object v6, v0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x3dc00000    # -48.0f

    const/high16 v4, 0x42c00000    # 96.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 840
    :cond_2
    :goto_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 845
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 842
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 843
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
