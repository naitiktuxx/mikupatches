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

    .line 480
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 462
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    .line 463
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    .line 464
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    .line 465
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    .line 466
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    .line 467
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    .line 470
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    .line 471
    const/4 v2, -0x1

    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 472
    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderH:I

    .line 473
    iput-boolean v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderDark:Z

    .line 476
    const/4 v2, 0x0

    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    .line 481
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->srcRef:Ljava/lang/ref/WeakReference;

    .line 482
    iput-boolean p3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    .line 483
    iput p4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 484
    invoke-virtual {p0, v2}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setWillNotDraw(Z)V

    .line 485
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 486
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 487
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    const p3, 0x3f333333    # 0.7f

    mul-float/2addr p3, p1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 488
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 489
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    const p3, 0x3f59999a    # 0.85f

    mul-float/2addr p1, p3

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 490
    iget-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 491
    invoke-virtual {p0, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToOutline(Z)V

    .line 492
    new-instance p1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;

    invoke-direct {p1, p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;-><init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)V

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 509
    return-void
.end method

.method private applySurfaceShadow()V
    .locals 3

    .line 540
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_7

    iget-boolean v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    if-eqz v0, :cond_0

    goto :goto_5

    .line 541
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    .line 542
    iget v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 544
    const/high16 v0, -0x76000000

    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineAmbientShadowColor(I)V

    .line 545
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineSpotShadowColor(I)V

    goto :goto_4

    .line 546
    :cond_1
    iget v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 548
    if-eqz v0, :cond_2

    const/high16 v0, 0x14000000

    goto :goto_0

    :cond_2
    const/high16 v0, 0xd000000

    .line 549
    :goto_0
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineAmbientShadowColor(I)V

    .line 550
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineSpotShadowColor(I)V

    goto :goto_3

    .line 551
    :cond_3
    iget v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_6

    .line 553
    if-eqz v0, :cond_4

    const/high16 v1, 0x44000000    # 512.0f

    goto :goto_1

    :cond_4
    const/high16 v1, 0x26000000

    :goto_1
    invoke-virtual {p0, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineAmbientShadowColor(I)V

    .line 554
    if-eqz v0, :cond_5

    const v0, -0x77555556

    goto :goto_2

    :cond_5
    const/high16 v0, -0x80000000

    :goto_2
    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineSpotShadowColor(I)V

    goto :goto_4

    .line 551
    :cond_6
    :goto_3
    nop

    .line 556
    :goto_4
    return-void

    .line 540
    :cond_7
    :goto_5
    return-void
.end method

.method private dp(F)F
    .locals 2

    .line 595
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
    .locals 28

    .line 599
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

    .line 600
    :cond_0
    iput v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 601
    iput v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderH:I

    .line 602
    iput-boolean v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderDark:Z

    .line 603
    invoke-direct {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->applySurfaceShadow()V

    .line 604
    int-to-float v1, v1

    .line 605
    int-to-float v6, v2

    .line 606
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    const v11, 0x1effffff

    const v12, 0x52ffffff

    const/4 v15, 0x0

    const/high16 v16, 0x3f000000    # 0.5f

    const/4 v5, 0x3

    const/16 v8, 0xff

    if-eqz v2, :cond_1

    .line 607
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    .line 608
    iget v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    .line 609
    iget v9, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v9}, Landroid/graphics/Color;->blue(I)I

    move-result v9

    .line 610
    const p1, 0x3f51eb85    # 0.82f

    iget-object v13, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    add-int/lit8 v4, v2, 0x18

    .line 613
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v7, v3, 0x18

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const v19, 0x3e3851ec    # 0.18f

    add-int/lit8 v14, v9, 0x18

    invoke-static {v8, v14}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/16 v14, 0xe8

    invoke-static {v14, v4, v7, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    .line 614
    const/16 v7, 0xda

    invoke-static {v7, v2, v3, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    add-int/lit8 v2, v2, -0x12

    .line 615
    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v3, v3, -0x12

    invoke-static {v15, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v9, v9, -0x12

    invoke-static {v15, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/16 v9, 0xe4

    invoke-static {v9, v2, v3, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    filled-new-array {v4, v7, v2}, [I

    move-result-object v7

    new-array v8, v5, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v2, v5

    const/4 v5, 0x0

    move v15, v2

    move-object/from16 v2, v17

    const/high16 v10, 0x3f800000    # 1.0f

    const v14, 0xffffff

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 610
    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 620
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/RadialGradient;

    mul-float v21, v1, v16

    const v3, 0x3d23d70a    # 0.04f

    mul-float v22, v6, v3

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v6

    .line 621
    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v23

    const v3, 0x48ffffff

    const v4, 0x16ffffff

    filled-new-array {v3, v4, v14}, [I

    move-result-object v24

    new-array v3, v15, [F

    fill-array-data v3, :array_1

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v25, v3

    invoke-direct/range {v20 .. v26}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 620
    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 626
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0x28ffffff

    filled-new-array {v12, v11, v3}, [I

    move-result-object v7

    new-array v8, v15, [F

    fill-array-data v8, :array_2

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 632
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v19

    mul-float v6, v1, p1

    const v1, 0x6affffff

    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v15, [F

    fill-array-data v9, :array_3

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 638
    return-void

    .line 640
    :cond_1
    move v13, v5

    const p1, 0x3f51eb85    # 0.82f

    const/high16 v10, 0x3f800000    # 1.0f

    const v14, 0xffffff

    const v19, 0x3e3851ec    # 0.18f

    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v4, 0x1

    const/high16 v5, 0x3fa00000    # 1.25f

    const/high16 v7, 0x3fc00000    # 1.5f

    const v9, 0x3d75c28f    # 0.06f

    const/4 v12, 0x0

    const/high16 v18, 0x437f0000    # 255.0f

    if-ne v2, v4, :cond_7

    .line 642
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 643
    if-eqz v3, :cond_2

    const v2, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_2
    const/high16 v2, 0x3e800000    # 0.25f

    :goto_0
    mul-float v2, v2, v18

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 644
    if-eqz v3, :cond_3

    const v9, 0x3da3d70a    # 0.08f

    :cond_3
    mul-float v9, v9, v18

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 645
    if-eqz v3, :cond_4

    const v5, 0x3e75c28f    # 0.24f

    move/from16 v19, v5

    :cond_4
    mul-float v19, v19, v18

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 646
    iget-object v7, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    .line 649
    invoke-static {v2, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 650
    invoke-static {v4, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    .line 651
    invoke-static {v5, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    filled-new-array {v2, v4, v5}, [I

    move-result-object v2

    move/from16 v18, v10

    new-array v10, v13, [F

    fill-array-data v10, :array_4

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    move v8, v6

    const/4 v6, 0x0

    move-object v4, v7

    const/4 v7, 0x0

    move-object v3, v9

    move-object v9, v2

    move-object v2, v4

    move-object v4, v3

    move/from16 v3, v18

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 646
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 657
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 658
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v1

    const v5, 0x3f6147ae    # 0.88f

    mul-float v6, v1, v5

    .line 660
    if-eqz p3, :cond_5

    const v1, 0x52ffffff

    goto :goto_1

    :cond_5
    const v1, 0x70ffffff

    :goto_1
    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v13, [F

    fill-array-data v9, :array_5

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 658
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 665
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 666
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_6

    const v2, -0xe1e1e2

    goto :goto_2

    :cond_6
    const v2, -0x50506

    :goto_2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 667
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 668
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 669
    return-void

    .line 671
    :cond_7
    move v3, v10

    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_d

    .line 673
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 674
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_8

    const v4, 0x1fffffff

    goto :goto_3

    :cond_8
    const/high16 v4, 0xf000000

    :goto_3
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 675
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 676
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 678
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v0, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 679
    if-eqz p3, :cond_9

    const v2, 0x3e851eb8    # 0.26f

    goto :goto_4

    :cond_9
    const v2, 0x3e6147ae    # 0.22f

    :goto_4
    mul-float v2, v2, v18

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 680
    if-eqz p3, :cond_a

    goto :goto_5

    :cond_a
    const v9, 0x3d4ccccd    # 0.05f

    :goto_5
    mul-float v9, v9, v18

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 681
    if-eqz p3, :cond_b

    move/from16 v5, v19

    goto :goto_6

    :cond_b
    const v5, 0x3e0f5c29    # 0.14f

    :goto_6
    mul-float v5, v5, v18

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 682
    iget-object v12, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/LinearGradient;

    .line 685
    invoke-static {v2, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 686
    invoke-static {v4, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    .line 687
    invoke-static {v5, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    filled-new-array {v2, v4, v5}, [I

    move-result-object v9

    new-array v10, v13, [F

    fill-array-data v10, :array_6

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    move v8, v6

    const/4 v6, 0x0

    move-object v4, v7

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 682
    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 692
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    const v4, 0x3f666666    # 0.9f

    invoke-direct {v0, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 693
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v19

    mul-float v6, v1, p1

    .line 695
    if-eqz p3, :cond_c

    const v1, 0x3cffffff    # 0.031249998f

    goto :goto_7

    :cond_c
    const v1, 0x60ffffff

    :goto_7
    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v13, [F

    fill-array-data v9, :array_7

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 693
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 699
    return-void

    .line 701
    :cond_d
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-ne v2, v13, :cond_13

    .line 703
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 704
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_e

    const v3, -0xcccccd

    goto :goto_8

    :cond_e
    const/4 v3, -0x1

    :goto_8
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 705
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 706
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 708
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->dp(F)F

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 709
    if-eqz p3, :cond_f

    const v2, 0x3e6147ae    # 0.22f

    goto :goto_9

    :cond_f
    const v2, 0x3ee66666    # 0.45f

    :goto_9
    mul-float v2, v2, v18

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 710
    if-eqz p3, :cond_10

    goto :goto_a

    :cond_10
    const v9, 0x3e23d70a    # 0.16f

    :goto_a
    mul-float v9, v9, v18

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 711
    if-eqz p3, :cond_11

    const v4, 0x3dcccccd    # 0.1f

    goto :goto_b

    :cond_11
    const v4, 0x3e4ccccd    # 0.2f

    :goto_b
    mul-float v4, v4, v18

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 712
    iget-object v12, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    .line 715
    invoke-static {v2, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 716
    invoke-static {v3, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    .line 717
    invoke-static {v4, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    filled-new-array {v2, v3, v4}, [I

    move-result-object v9

    new-array v10, v13, [F

    fill-array-data v10, :array_8

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v5

    const/4 v5, 0x0

    move v8, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 712
    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 722
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v1

    const v5, 0x3f5c28f6    # 0.86f

    mul-float v6, v1, v5

    .line 724
    if-eqz p3, :cond_12

    const v1, 0x34ffffff

    goto :goto_c

    :cond_12
    const v1, -0x7f000001

    :goto_c
    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v13, [F

    fill-array-data v9, :array_9

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 722
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 728
    return-void

    .line 730
    :cond_13
    nop

    .line 756
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    .line 730
    if-eqz p3, :cond_14

    .line 731
    new-instance v2, Landroid/graphics/LinearGradient;

    const v4, 0x52121214

    const v5, 0x6218181a

    const v7, 0x6c1a1a1c

    filled-new-array {v7, v4, v5}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_a

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v18, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move/from16 v12, v18

    const v20, 0x3f733333    # 0.95f

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 737
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/RadialGradient;

    mul-float v22, v1, v16

    mul-float v3, v6, v20

    .line 738
    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v24

    const v3, 0x10ffffff

    const v4, 0x4ffffff

    filled-new-array {v3, v4, v15}, [I

    move-result-object v25

    new-array v3, v13, [F

    fill-array-data v3, :array_b

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v23, 0x0

    move-object/from16 v26, v3

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 737
    move-object/from16 v3, v21

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 743
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0x30ffffff

    const v4, 0xaffffff

    filled-new-array {v3, v4, v11}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_c

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 749
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v19

    mul-float v6, v1, p1

    const v1, 0x28ffffff

    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v13, [F

    fill-array-data v9, :array_d

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_d

    .line 756
    :cond_14
    move v12, v3

    const v20, 0x3f733333    # 0.95f

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, -0x79090908

    const v4, -0x67000001

    const v5, -0x55000001

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_e

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 762
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/RadialGradient;

    mul-float v22, v1, v16

    mul-float v3, v6, v20

    .line 763
    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v24

    const v3, 0x14ffffff

    const v4, 0x52ffffff

    filled-new-array {v4, v3, v14}, [I

    move-result-object v25

    new-array v3, v13, [F

    fill-array-data v3, :array_f

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v23, 0x0

    move-object/from16 v26, v3

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 762
    move-object/from16 v3, v21

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 768
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/high16 v3, 0x18000000

    const/high16 v4, 0x20000000

    const v5, -0x47000001

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_10

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 774
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v19

    mul-float v6, v1, p1

    const v1, -0x3b000001    # -2047.9999f

    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v13, [F

    fill-array-data v9, :array_11

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 781
    :goto_d
    return-void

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
        0x3d4ccccd    # 0.05f
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_d
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_e
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_f
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_10
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_11
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 532
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 533
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->setBounds(IIII)V

    .line 534
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    invoke-virtual {v0, p1}, Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;->handleTouch(Landroid/view/MotionEvent;)V

    .line 536
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 785
    move-object v0, p1

    iget-boolean v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    if-eqz v1, :cond_0

    return-void

    .line 786
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v1

    .line 787
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v2

    .line 788
    if-lez v1, :cond_e

    if-gtz v2, :cond_1

    goto/16 :goto_8

    .line 789
    :cond_1
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v3

    .line 790
    invoke-direct {p0, v1, v2, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->ensureShaders(IIZ)V

    .line 791
    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->srcRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 792
    iget-boolean v5, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    const/high16 v6, 0x3f000000    # 0.5f

    if-eqz v5, :cond_2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v6

    goto :goto_0

    :cond_2
    iget v5, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 793
    :goto_0
    iget-object v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    int-to-float v8, v1

    int-to-float v9, v2

    const/4 v10, 0x0

    invoke-virtual {v7, v10, v10, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 794
    iget-object v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-static {v7, v8, v9, v5}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 796
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 797
    iget-object v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v7}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 798
    iget v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    const v11, 0x3ca3d70a    # 0.02f

    cmpl-float v7, v7, v11

    const/4 v11, 0x1

    if-lez v7, :cond_3

    iget v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    invoke-static {p0, v4, p1, v7}, Lcom/miku/tc/BlurEngine;->drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;I)Z

    move-result v4

    if-eqz v4, :cond_3

    move v4, v11

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    .line 799
    :goto_1
    iget v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x437f0000    # 255.0f

    if-ne v7, v11, :cond_4

    .line 801
    if-nez v4, :cond_9

    .line 802
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v4, v13

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 803
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_4

    .line 805
    :cond_4
    iget v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v11, 0x2

    if-ne v7, v11, :cond_6

    .line 807
    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    if-eqz v3, :cond_5

    const v3, 0x1fffffff

    goto :goto_2

    :cond_5
    const/high16 v3, 0xf000000

    :goto_2
    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    int-to-float v3, v3

    iget v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 808
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_4

    .line 809
    :cond_6
    iget v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    const/4 v7, 0x3

    if-ne v3, v7, :cond_7

    .line 810
    if-nez v4, :cond_9

    .line 811
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v4, v13

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 812
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_4

    .line 815
    :cond_7
    iget v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    if-eqz v4, :cond_8

    goto :goto_3

    :cond_8
    const/high16 v4, 0x3fa00000    # 1.25f

    mul-float/2addr v3, v4

    invoke-static {v12, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    :goto_3
    mul-float/2addr v3, v13

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 816
    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 817
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 818
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v4, v13

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 819
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 821
    :cond_9
    :goto_4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 823
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    mul-float/2addr v3, v6

    .line 824
    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    iget v7, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v7, v13

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 825
    iget v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-eqz v4, :cond_a

    iget-boolean v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-nez v4, :cond_a

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v6

    sub-float/2addr v1, v6

    cmpg-float v1, v5, v1

    if-gez v1, :cond_a

    .line 826
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 827
    invoke-virtual {p1, v3, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 828
    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    sub-float v4, v8, v2

    sub-float v2, v9, v2

    sub-float v6, v5, v3

    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v1, v4, v2, v6}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 829
    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 830
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 831
    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-static {v1, v8, v9, v5}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    goto :goto_5

    .line 833
    :cond_a
    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    sub-float v2, v8, v3

    sub-float/2addr v9, v3

    invoke-virtual {v1, v3, v3, v2, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 834
    sub-float/2addr v5, v3

    invoke-static {v10, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 835
    iget-object v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 839
    :goto_5
    iget v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    const v2, 0x3dcccccd    # 0.1f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_d

    .line 840
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 841
    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 842
    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 843
    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v3, v13

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 844
    iget-boolean v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-eqz v1, :cond_b

    const v1, 0x3e75c28f    # 0.24f

    goto :goto_6

    :cond_b
    const v1, 0x3e23d70a    # 0.16f

    :goto_6
    mul-float/2addr v1, v8

    iget-boolean v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-eqz v3, :cond_c

    const v3, 0x3f428f5c    # 0.76f

    goto :goto_7

    :cond_c
    const v3, 0x3f570a3d    # 0.84f

    :goto_7
    mul-float/2addr v3, v8

    iget-object v5, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 845
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 847
    :cond_d
    return-void

    .line 788
    :cond_e
    :goto_8
    return-void
.end method

.method setCornerRadius(F)V
    .locals 2

    .line 579
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 580
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 581
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidateOutline()V

    .line 582
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 584
    :cond_0
    return-void
.end method

.method setCustomFillColor(I)V
    .locals 1

    .line 559
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    if-eq v0, p1, :cond_0

    .line 560
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    .line 561
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 562
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 564
    :cond_0
    return-void
.end method

.method setGlassAlpha(F)V
    .locals 2

    .line 587
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 588
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 589
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    .line 590
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 592
    :cond_0
    return-void
.end method

.method setSkipGlass(Z)V
    .locals 1

    .line 567
    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    .line 568
    if-eqz p1, :cond_0

    .line 569
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToOutline(Z)V

    .line 570
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 571
    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipChildren(Z)V

    .line 572
    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToPadding(Z)V

    .line 573
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setWillNotDraw(Z)V

    .line 575
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 576
    return-void
.end method

.method setSpotlight(Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;)V
    .locals 2

    .line 521
    iget-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    if-eqz v0, :cond_0

    .line 522
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    .line 524
    :cond_0
    iput-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->spotlight:Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;

    .line 525
    if-eqz p1, :cond_1

    .line 526
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewGroupOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 528
    :cond_1
    return-void
.end method

.method setSurface(I)V
    .locals 1

    .line 512
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    if-eq v0, p1, :cond_0

    .line 513
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->surface:I

    .line 514
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 515
    invoke-direct {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->applySurfaceShadow()V

    .line 516
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 518
    :cond_0
    return-void
.end method
