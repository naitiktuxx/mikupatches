.class Lcom/miku/tc/BlurEngine$BackdropGlassFrame;
.super Landroid/widget/FrameLayout;
.source "BlurEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/BlurEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BackdropGlassFrame"
.end annotation


# instance fields
.field private final clipPath:Landroid/graphics/Path;

.field private cornerPx:F

.field private customFillColor:I

.field private glassAlpha:F

.field private final isCircle:Z

.field private final rectF:Landroid/graphics/RectF;

.field private final rimGlowPaint:Landroid/graphics/Paint;

.field private shaderDark:Z

.field private shaderH:I

.field private shaderW:I

.field private final sheenPaint:Landroid/graphics/Paint;

.field private skipGlass:Z

.field private spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

.field private final srcRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final strokePaint:Landroid/graphics/Paint;

.field private surface:I

.field private final tintPaint:Landroid/graphics/Paint;


# direct methods
.method static bridge synthetic -$$Nest$fgetcornerPx(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)F
    .locals 0

    iget p0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisCircle(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Landroid/view/View;ZF)V
    .locals 4

    .line 509
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 491
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    .line 492
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    .line 493
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    .line 494
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    .line 495
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    .line 496
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    .line 499
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    .line 500
    const/4 v2, -0x1

    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 501
    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderH:I

    .line 502
    iput-boolean v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderDark:Z

    .line 505
    const/4 v2, 0x0

    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    .line 510
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->srcRef:Ljava/lang/ref/WeakReference;

    .line 511
    iput-boolean p3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    .line 512
    iput p4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 513
    invoke-virtual {p0, v2}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setWillNotDraw(Z)V

    .line 514
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 515
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 516
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    const p3, 0x3f333333    # 0.7f

    mul-float/2addr p3, p1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 517
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 518
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    const p3, 0x3f59999a    # 0.85f

    mul-float/2addr p1, p3

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 519
    iget-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 520
    invoke-virtual {p0, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToOutline(Z)V

    .line 521
    new-instance p1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;

    invoke-direct {p1, p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;-><init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)V

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 538
    return-void
.end method

.method private applySurfaceShadow()V
    .locals 3

    .line 573
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_7

    iget-boolean v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    if-eqz v0, :cond_0

    goto :goto_5

    .line 574
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    .line 575
    iget v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 577
    const/high16 v0, -0x76000000

    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineAmbientShadowColor(I)V

    .line 578
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineSpotShadowColor(I)V

    goto :goto_4

    .line 579
    :cond_1
    iget v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 581
    if-eqz v0, :cond_2

    const/high16 v0, 0x14000000

    goto :goto_0

    :cond_2
    const/high16 v0, 0xd000000

    .line 582
    :goto_0
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineAmbientShadowColor(I)V

    .line 583
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineSpotShadowColor(I)V

    goto :goto_3

    .line 584
    :cond_3
    iget v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_6

    .line 586
    if-eqz v0, :cond_4

    const/high16 v1, 0x44000000    # 512.0f

    goto :goto_1

    :cond_4
    const/high16 v1, 0x26000000

    :goto_1
    invoke-virtual {p0, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineAmbientShadowColor(I)V

    .line 587
    if-eqz v0, :cond_5

    const v0, -0x77555556

    goto :goto_2

    :cond_5
    const/high16 v0, -0x80000000

    :goto_2
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineSpotShadowColor(I)V

    goto :goto_4

    .line 584
    :cond_6
    :goto_3
    nop

    .line 589
    :goto_4
    return-void

    .line 573
    :cond_7
    :goto_5
    return-void
.end method

.method private dp(F)F
    .locals 2

    .line 628
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private ensureShaders(IIZ)V
    .locals 29

    .line 632
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    iget v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    if-ne v4, v1, :cond_0

    iget v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderH:I

    if-ne v4, v2, :cond_0

    iget-boolean v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderDark:Z

    if-ne v4, v3, :cond_0

    return-void

    .line 633
    :cond_0
    iput v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 634
    iput v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderH:I

    .line 635
    iput-boolean v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderDark:Z

    .line 636
    invoke-direct {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->applySurfaceShadow()V

    .line 637
    int-to-float v1, v1

    .line 638
    int-to-float v6, v2

    .line 639
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    const v11, 0x1effffff

    const v14, 0x52ffffff

    const/4 v5, 0x0

    const/high16 v16, 0x3f000000    # 0.5f

    const/4 v7, 0x3

    const/16 v9, 0xff

    if-eqz v2, :cond_1

    .line 640
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    .line 641
    iget v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    .line 642
    iget v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    .line 643
    const p2, 0x3d23d70a    # 0.04f

    iget-object v12, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    add-int/lit8 v8, v2, 0x18

    .line 646
    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    const v19, 0x3f51eb85    # 0.82f

    add-int/lit8 v13, v3, 0x18

    invoke-static {v9, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    const v20, 0x3e3851ec    # 0.18f

    add-int/lit8 v15, v4, 0x18

    invoke-static {v9, v15}, Ljava/lang/Math;->min(II)I

    move-result v9

    const/16 v15, 0xe8

    invoke-static {v15, v8, v13, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    .line 647
    const/16 v9, 0xda

    invoke-static {v9, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    add-int/lit8 v2, v2, -0x12

    .line 648
    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v3, v3, -0x12

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v4, v4, -0x12

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/16 v5, 0xe4

    invoke-static {v5, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    filled-new-array {v8, v9, v2}, [I

    move-result-object v2

    new-array v8, v7, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v15, v7

    const/high16 v10, 0x3f800000    # 1.0f

    const v13, 0xffffff

    move-object v7, v2

    move-object/from16 v2, v17

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 643
    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 653
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/RadialGradient;

    mul-float v22, v1, v16

    mul-float v23, v6, p2

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v6

    .line 654
    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v24

    const v3, 0x48ffffff

    const v4, 0x16ffffff

    filled-new-array {v3, v4, v13}, [I

    move-result-object v25

    new-array v3, v15, [F

    fill-array-data v3, :array_1

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v26, v3

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 653
    move-object/from16 v3, v21

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 659
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0x28ffffff

    filled-new-array {v14, v11, v3}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_2

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 665
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v20

    mul-float v6, v1, v19

    const v1, 0x6affffff

    filled-new-array {v13, v1, v13}, [I

    move-result-object v8

    new-array v9, v15, [F

    fill-array-data v9, :array_3

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 671
    return-void

    .line 673
    :cond_1
    move v15, v7

    const p2, 0x3d23d70a    # 0.04f

    const/high16 v10, 0x3f800000    # 1.0f

    const v13, 0xffffff

    const v19, 0x3f51eb85    # 0.82f

    const v20, 0x3e3851ec    # 0.18f

    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v4, 0x1

    const v7, 0x3da3d70a    # 0.08f

    const/high16 v8, 0x437f0000    # 255.0f

    const/4 v12, 0x0

    if-ne v2, v4, :cond_7

    .line 675
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x3fa00000    # 1.25f

    invoke-direct {v0, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v4

    const/high16 v11, 0x3fc00000    # 1.5f

    invoke-static {v11, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 676
    if-eqz v3, :cond_2

    const v2, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_2
    const/high16 v2, 0x3e800000    # 0.25f

    :goto_0
    mul-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 677
    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    const v7, 0x3d75c28f    # 0.06f

    :goto_1
    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 678
    if-eqz v3, :cond_4

    const v7, 0x3e75c28f    # 0.24f

    move/from16 v20, v7

    :cond_4
    mul-float v20, v20, v8

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 679
    iget-object v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    .line 682
    invoke-static {v2, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 683
    invoke-static {v4, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    .line 684
    invoke-static {v7, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    filled-new-array {v2, v4, v7}, [I

    move-result-object v9

    move/from16 v18, v10

    new-array v10, v15, [F

    fill-array-data v10, :array_4

    move-object v4, v11

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v5

    const/4 v5, 0x0

    move-object v7, v8

    move v8, v6

    const/4 v6, 0x0

    move-object/from16 v16, v7

    const/4 v7, 0x0

    move v14, v2

    move-object/from16 v2, v16

    move/from16 v3, v18

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 679
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 690
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 691
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v1

    const v5, 0x3f6147ae    # 0.88f

    mul-float v6, v1, v5

    .line 693
    if-eqz p3, :cond_5

    const v1, 0x52ffffff

    goto :goto_2

    :cond_5
    const v1, 0x70ffffff

    :goto_2
    filled-new-array {v13, v1, v13}, [I

    move-result-object v8

    new-array v9, v15, [F

    fill-array-data v9, :array_5

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 691
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 698
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 699
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_6

    const v2, -0xe1e1e2

    goto :goto_3

    :cond_6
    const v2, -0x50506

    :goto_3
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 700
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 701
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 702
    return-void

    .line 704
    :cond_7
    move v14, v5

    move v3, v10

    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v4, 0x2

    const v10, 0xaffffff

    if-ne v2, v4, :cond_9

    .line 706
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 707
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_8

    goto :goto_4

    :cond_8
    const/high16 v10, 0xf000000

    :goto_4
    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 708
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 709
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 710
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 711
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 712
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 713
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 714
    return-void

    .line 716
    :cond_9
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v4, 0x4

    if-ne v2, v4, :cond_e

    .line 718
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 719
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_a

    const v2, -0xdfdfe0

    goto :goto_5

    :cond_a
    const v2, -0xa0a0b

    :goto_5
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 720
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 721
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 723
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {v0, v2}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v2

    const v3, 0x3f99999a    # 1.2f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 724
    if-eqz p3, :cond_b

    move/from16 v1, v20

    goto :goto_6

    :cond_b
    const v1, 0x3e0f5c29    # 0.14f

    :goto_6
    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 725
    if-eqz p3, :cond_c

    const v2, 0x3d4ccccd    # 0.05f

    goto :goto_7

    :cond_c
    move/from16 v2, p2

    :goto_7
    mul-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 726
    if-eqz p3, :cond_d

    const v7, 0x3db851ec    # 0.09f

    :cond_d
    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 727
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    .line 730
    invoke-static {v1, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    .line 731
    invoke-static {v2, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 732
    invoke-static {v3, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    filled-new-array {v1, v2, v3}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_6

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    move-object v2, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 727
    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 737
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 738
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 739
    return-void

    .line 741
    :cond_e
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-ne v2, v15, :cond_13

    .line 743
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 744
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_f

    const v2, -0xf0f0f1

    goto :goto_8

    :cond_f
    const/4 v2, -0x1

    :goto_8
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 745
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 746
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 748
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    const v2, 0x3f666666    # 0.9f

    invoke-direct {v0, v2}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v2

    const v3, 0x3f99999a    # 1.2f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 749
    if-eqz p3, :cond_10

    const v1, 0x3e23d70a    # 0.16f

    goto :goto_9

    :cond_10
    const v1, 0x3ee66666    # 0.45f

    :goto_9
    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 750
    if-eqz p3, :cond_11

    const v2, 0x3dcccccd    # 0.1f

    goto :goto_a

    :cond_11
    const v2, 0x3e23d70a    # 0.16f

    :goto_a
    mul-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 751
    if-eqz p3, :cond_12

    goto :goto_b

    :cond_12
    const v7, 0x3e4ccccd    # 0.2f

    :goto_b
    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 752
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    .line 755
    invoke-static {v1, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    .line 756
    invoke-static {v2, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 757
    invoke-static {v3, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    filled-new-array {v1, v2, v3}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_7

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    move-object v2, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 752
    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 762
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 763
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 764
    return-void

    .line 766
    :cond_13
    nop

    .line 792
    iget-object v12, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    .line 766
    const v18, 0x3f733333    # 0.95f

    if-eqz p3, :cond_14

    .line 767
    new-instance v2, Landroid/graphics/LinearGradient;

    const v4, 0x52121214

    const v5, 0x6218181a

    const v7, 0x6c1a1a1c

    filled-new-array {v7, v4, v5}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v4, v3

    const/4 v3, 0x0

    move v5, v4

    const/4 v4, 0x0

    move/from16 v17, v5

    const/4 v5, 0x0

    move/from16 v13, v17

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 773
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v22, Landroid/graphics/RadialGradient;

    mul-float v23, v1, v16

    mul-float v3, v6, v18

    .line 774
    invoke-static {v13, v3}, Ljava/lang/Math;->max(FF)F

    move-result v25

    const v3, 0x10ffffff

    const v4, 0x4ffffff

    filled-new-array {v3, v4, v14}, [I

    move-result-object v26

    new-array v3, v15, [F

    fill-array-data v3, :array_9

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v24, 0x0

    move-object/from16 v27, v3

    invoke-direct/range {v22 .. v28}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 773
    move-object/from16 v3, v22

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 779
    iget-object v12, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0x30ffffff

    filled-new-array {v3, v10, v11}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_a

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 785
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v20

    mul-float v6, v1, v19

    const v1, 0x28ffffff

    const v13, 0xffffff

    filled-new-array {v13, v1, v13}, [I

    move-result-object v8

    new-array v9, v15, [F

    fill-array-data v9, :array_b

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_c

    .line 792
    :cond_14
    move v13, v3

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, -0x79090908

    const v4, -0x67000001

    const v5, -0x55000001

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_c

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 798
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v22, Landroid/graphics/RadialGradient;

    mul-float v23, v1, v16

    mul-float v3, v6, v18

    .line 799
    invoke-static {v13, v3}, Ljava/lang/Math;->max(FF)F

    move-result v25

    const v3, 0x14ffffff

    const v4, 0x52ffffff

    const v13, 0xffffff

    filled-new-array {v4, v3, v13}, [I

    move-result-object v26

    new-array v3, v15, [F

    fill-array-data v3, :array_d

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v24, 0x0

    move-object/from16 v27, v3

    invoke-direct/range {v22 .. v28}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 798
    move-object/from16 v3, v22

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 804
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/high16 v3, 0x18000000

    const/high16 v4, 0x20000000

    const v5, -0x47000001

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_e

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 810
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v20

    mul-float v6, v1, v19

    const v1, -0x3b000001    # -2047.9999f

    const v13, 0xffffff

    filled-new-array {v13, v1, v13}, [I

    move-result-object v8

    new-array v9, v15, [F

    fill-array-data v9, :array_f

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 817
    :goto_c
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x3cf5c28f    # 0.03f
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_d
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_e
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_f
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 565
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 566
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->setBounds(IIII)V

    .line 567
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    invoke-virtual {v0, p1}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->handleTouch(Landroid/view/MotionEvent;)V

    .line 569
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method getSpotlight()Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;
    .locals 1

    .line 560
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    .line 821
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    if-eqz v2, :cond_0

    return-void

    .line 822
    :cond_0
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v2

    .line 823
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v3

    .line 824
    if-lez v2, :cond_12

    if-gtz v3, :cond_1

    goto/16 :goto_c

    .line 825
    :cond_1
    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v4

    .line 826
    invoke-direct {v0, v2, v3, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->ensureShaders(IIZ)V

    .line 827
    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->srcRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 828
    iget-boolean v6, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    const/high16 v7, 0x3f000000    # 0.5f

    if-eqz v6, :cond_2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v7

    goto :goto_0

    :cond_2
    iget v6, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 829
    :goto_0
    iget-object v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    int-to-float v9, v2

    int-to-float v10, v3

    const/4 v11, 0x0

    invoke-virtual {v8, v11, v11, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 830
    iget-object v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-static {v8, v9, v10, v6}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 832
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 833
    iget-object v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v1, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 834
    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    const v12, 0x3ca3d70a    # 0.02f

    cmpl-float v8, v8, v12

    const/4 v12, 0x1

    if-lez v8, :cond_3

    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    invoke-static {v0, v5, v1, v8}, Lcom/miku/tc/BlurEngine;->drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;I)Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v12

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    .line 835
    :goto_1
    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x2

    const/high16 v15, 0x437f0000    # 255.0f

    if-eq v8, v12, :cond_b

    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v12, 0x4

    if-eq v8, v12, :cond_b

    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v12, 0x3

    if-ne v8, v12, :cond_4

    goto/16 :goto_7

    .line 841
    :cond_4
    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-ne v8, v14, :cond_9

    .line 843
    nop

    .line 847
    iget-object v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    .line 843
    if-nez v5, :cond_6

    .line 844
    if-eqz v4, :cond_5

    const v4, -0xe0e0e1

    goto :goto_2

    :cond_5
    const v4, -0x101011

    :goto_2
    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 845
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v5, v15

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_5

    .line 847
    :cond_6
    const/high16 v12, 0xf000000

    if-eqz v4, :cond_7

    const v5, 0xaffffff

    goto :goto_3

    :cond_7
    move v5, v12

    :goto_3
    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 848
    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz v4, :cond_8

    const v16, 0xaffffff

    goto :goto_4

    :cond_8
    move/from16 v16, v12

    :goto_4
    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    int-to-float v4, v4

    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 850
    :goto_5
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_8

    .line 852
    :cond_9
    iget v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    if-eqz v5, :cond_a

    goto :goto_6

    :cond_a
    const/high16 v5, 0x3fa00000    # 1.25f

    mul-float/2addr v4, v5

    invoke-static {v13, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    :goto_6
    mul-float/2addr v4, v15

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 853
    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 854
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 855
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v5, v15

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 856
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_8

    .line 837
    :cond_b
    :goto_7
    if-nez v5, :cond_c

    .line 838
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v5, v15

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 839
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 858
    :cond_c
    :goto_8
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 860
    iget v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-ne v4, v14, :cond_d

    .line 861
    return-void

    .line 864
    :cond_d
    iget-object v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    mul-float/2addr v4, v7

    .line 865
    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v8, v15

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 866
    iget v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-eqz v5, :cond_e

    iget-boolean v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-nez v5, :cond_e

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v7

    sub-float/2addr v2, v7

    cmpg-float v2, v6, v2

    if-gez v2, :cond_e

    .line 867
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 868
    invoke-virtual {v1, v4, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 869
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    sub-float v5, v9, v3

    sub-float v3, v10, v3

    sub-float v7, v6, v4

    invoke-static {v11, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v2, v5, v3, v7}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 870
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 871
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 872
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-static {v2, v9, v10, v6}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    goto :goto_9

    .line 874
    :cond_e
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    sub-float v3, v9, v4

    sub-float/2addr v10, v4

    invoke-virtual {v2, v4, v4, v3, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 875
    sub-float/2addr v6, v4

    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 876
    iget-object v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 880
    :goto_9
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    const v3, 0x3dcccccd    # 0.1f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_11

    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 881
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 882
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 883
    invoke-static {v13, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 884
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v4, v15

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 885
    iget-boolean v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-eqz v2, :cond_f

    const v2, 0x3e75c28f    # 0.24f

    goto :goto_a

    :cond_f
    const v2, 0x3e23d70a    # 0.16f

    :goto_a
    mul-float/2addr v2, v9

    iget-boolean v4, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-eqz v4, :cond_10

    const v4, 0x3f428f5c    # 0.76f

    goto :goto_b

    :cond_10
    const v4, 0x3f570a3d    # 0.84f

    :goto_b
    mul-float/2addr v4, v9

    iget-object v6, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 886
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 888
    :cond_11
    return-void

    .line 824
    :cond_12
    :goto_c
    return-void
.end method

.method setCornerRadius(F)V
    .locals 2

    .line 612
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 613
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 614
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidateOutline()V

    .line 615
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 617
    :cond_0
    return-void
.end method

.method setCustomFillColor(I)V
    .locals 1

    .line 592
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    if-eq v0, p1, :cond_0

    .line 593
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    .line 594
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 595
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 597
    :cond_0
    return-void
.end method

.method setGlassAlpha(F)V
    .locals 2

    .line 620
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 621
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 622
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    .line 623
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 625
    :cond_0
    return-void
.end method

.method setSkipGlass(Z)V
    .locals 1

    .line 600
    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    .line 601
    if-eqz p1, :cond_0

    .line 602
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToOutline(Z)V

    .line 603
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 604
    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipChildren(Z)V

    .line 605
    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToPadding(Z)V

    .line 606
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setWillNotDraw(Z)V

    .line 608
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 609
    return-void
.end method

.method setSpotlight(Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;)V
    .locals 2

    .line 550
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    if-eqz v0, :cond_0

    .line 551
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    .line 553
    :cond_0
    iput-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    .line 554
    if-eqz p1, :cond_1

    .line 555
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewGroupOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 557
    :cond_1
    return-void
.end method

.method setSurface(I)V
    .locals 1

    .line 541
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-eq v0, p1, :cond_0

    .line 542
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    .line 543
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 544
    invoke-direct {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->applySurfaceShadow()V

    .line 545
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 547
    :cond_0
    return-void
.end method
