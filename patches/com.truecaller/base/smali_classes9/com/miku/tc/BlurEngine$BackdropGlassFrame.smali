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
    .locals 3

    .line 254
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 238
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    .line 239
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    .line 240
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    .line 241
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    .line 242
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    .line 243
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    .line 246
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    .line 247
    const/4 v2, -0x1

    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 248
    iput v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderH:I

    .line 249
    iput-boolean v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderDark:Z

    .line 255
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->srcRef:Ljava/lang/ref/WeakReference;

    .line 256
    iput-boolean p3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    .line 257
    iput p4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 258
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setWillNotDraw(Z)V

    .line 259
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 260
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 261
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    const p3, 0x3f333333    # 0.7f

    mul-float/2addr p3, p1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 262
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 263
    iget-object p2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    const p3, 0x3f59999a    # 0.85f

    mul-float/2addr p1, p3

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 264
    iget-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 265
    invoke-virtual {p0, v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToOutline(Z)V

    .line 266
    new-instance p1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;

    invoke-direct {p1, p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;-><init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)V

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 276
    return-void
.end method

.method private ensureShaders(IIZ)V
    .locals 27

    .line 315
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

    .line 316
    :cond_0
    iput v1, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 317
    iput v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderH:I

    .line 318
    iput-boolean v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderDark:Z

    .line 319
    int-to-float v1, v1

    .line 320
    int-to-float v6, v2

    .line 321
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    const v11, 0x1effffff

    const v12, 0x52ffffff

    const/4 v15, 0x0

    const/high16 v16, 0x3f000000    # 0.5f

    const/4 v5, 0x3

    if-eqz v2, :cond_1

    .line 322
    iget v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    .line 323
    iget v3, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    .line 324
    iget v8, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    invoke-static {v8}, Landroid/graphics/Color;->blue(I)I

    move-result v8

    .line 325
    iget-object v9, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    add-int/lit8 v4, v2, 0x18

    .line 328
    const/16 v7, 0xff

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const v18, 0x3f51eb85    # 0.82f

    add-int/lit8 v13, v3, 0x18

    invoke-static {v7, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    const v19, 0x3e3851ec    # 0.18f

    add-int/lit8 v14, v8, 0x18

    invoke-static {v7, v14}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/16 v14, 0xe8

    invoke-static {v14, v4, v13, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    .line 329
    const/16 v7, 0xda

    invoke-static {v7, v2, v3, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    add-int/lit8 v2, v2, -0x12

    .line 330
    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v3, v3, -0x12

    invoke-static {v15, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v8, v8, -0x12

    invoke-static {v15, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/16 v13, 0xe4

    invoke-static {v13, v2, v3, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    filled-new-array {v4, v7, v2}, [I

    move-result-object v7

    new-array v8, v5, [F

    fill-array-data v8, :array_0

    move-object v2, v9

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v13, v5

    const/4 v5, 0x0

    move v15, v13

    const/high16 v10, 0x3f800000    # 1.0f

    const v14, 0xffffff

    move-object v13, v2

    move-object/from16 v2, v17

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 325
    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 335
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/RadialGradient;

    mul-float v21, v1, v16

    const v3, 0x3d23d70a    # 0.04f

    mul-float v22, v6, v3

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v6

    .line 336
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

    .line 335
    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 341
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

    .line 347
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v19

    mul-float v6, v1, v18

    const v1, 0x6affffff

    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v15, [F

    fill-array-data v9, :array_3

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 353
    return-void

    .line 355
    :cond_1
    move v13, v5

    const/high16 v10, 0x3f800000    # 1.0f

    const v14, 0xffffff

    const v18, 0x3f51eb85    # 0.82f

    const v19, 0x3e3851ec    # 0.18f

    .line 381
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    .line 355
    const v17, 0x3f733333    # 0.95f

    if-eqz v3, :cond_2

    .line 356
    move-object v3, v2

    new-instance v2, Landroid/graphics/LinearGradient;

    const v4, 0x52121214

    const v5, 0x6218181a

    const v7, 0x6c1a1a1c

    filled-new-array {v7, v4, v5}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_4

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v3

    const/4 v3, 0x0

    move-object v5, v4

    const/4 v4, 0x0

    move-object v12, v5

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 362
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/RadialGradient;

    mul-float v21, v1, v16

    mul-float v3, v6, v17

    .line 363
    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v23

    const v3, 0x10ffffff

    const v4, 0x4ffffff

    filled-new-array {v3, v4, v15}, [I

    move-result-object v24

    new-array v3, v13, [F

    fill-array-data v3, :array_5

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    move-object/from16 v25, v3

    invoke-direct/range {v20 .. v26}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 362
    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 368
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0x30ffffff

    const v4, 0xaffffff

    filled-new-array {v3, v4, v11}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_6

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 374
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v19

    mul-float v6, v1, v18

    const v1, 0x28ffffff

    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v13, [F

    fill-array-data v9, :array_7

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_0

    .line 381
    :cond_2
    move-object v11, v2

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, -0x79090908

    const v4, -0x67000001

    const v5, -0x55000001

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 387
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/RadialGradient;

    mul-float v21, v1, v16

    mul-float v3, v6, v17

    .line 388
    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v23

    const v3, 0x14ffffff

    filled-new-array {v12, v3, v14}, [I

    move-result-object v24

    new-array v3, v13, [F

    fill-array-data v3, :array_9

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    move-object/from16 v25, v3

    invoke-direct/range {v20 .. v26}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 387
    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 393
    iget-object v10, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/high16 v3, 0x18000000

    const/high16 v4, 0x20000000

    const v5, -0x47000001

    filled-new-array {v5, v3, v4}, [I

    move-result-object v7

    new-array v8, v13, [F

    fill-array-data v8, :array_a

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 399
    iget-object v2, v0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    mul-float v4, v1, v19

    mul-float v6, v1, v18

    const v1, -0x3b000001    # -2047.9999f

    filled-new-array {v14, v1, v14}, [I

    move-result-object v8

    new-array v9, v13, [F

    fill-array-data v9, :array_b

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 406
    :goto_0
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
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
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
        0x3f000000    # 0.5f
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
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 410
    iget-boolean v1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    if-eqz v1, :cond_0

    return-void

    .line 411
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v1

    .line 412
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getHeight()I

    move-result v2

    .line 413
    if-lez v1, :cond_8

    if-gtz v2, :cond_1

    goto/16 :goto_5

    .line 414
    :cond_1
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v3

    .line 415
    invoke-direct {p0, v1, v2, v3}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->ensureShaders(IIZ)V

    .line 416
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->srcRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 417
    iget-boolean v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    const/high16 v5, 0x3f000000    # 0.5f

    if-eqz v4, :cond_2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v5

    goto :goto_0

    :cond_2
    iget v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 418
    :goto_0
    iget-object v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    int-to-float v1, v1

    int-to-float v2, v2

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v7, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 419
    iget-object v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 420
    iget-object v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    iget-object v8, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v8, v4, v4, v9}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 422
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 423
    iget-object v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 424
    iget v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    const v8, 0x3ca3d70a    # 0.02f

    cmpl-float v6, v6, v8

    if-lez v6, :cond_3

    invoke-static {p0, v3, p1}, Lcom/miku/tc/BlurEngine;->drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    .line 425
    :goto_1
    iget v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x437f0000    # 255.0f

    if-eqz v3, :cond_4

    mul-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_2

    :cond_4
    const/high16 v3, 0x3fa00000    # 1.25f

    mul-float/2addr v6, v3

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 426
    :goto_2
    iget-object v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 427
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->tintPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 428
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    iget v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 429
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 430
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 432
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    mul-float/2addr v3, v5

    .line 433
    iget-object v5, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    sub-float v6, v1, v3

    sub-float/2addr v2, v3

    invoke-virtual {v5, v3, v3, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 434
    iget-object v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    iget v5, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 435
    sub-float/2addr v4, v3

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 436
    iget-object v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rectF:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 439
    iget v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    const v4, 0x3dcccccd    # 0.1f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_7

    .line 440
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 441
    iget-object v2, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 442
    invoke-static {v8, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 443
    iget-object v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    mul-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 444
    iget-boolean v3, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-eqz v3, :cond_5

    const v3, 0x3e75c28f    # 0.24f

    goto :goto_3

    :cond_5
    const v3, 0x3e23d70a    # 0.16f

    :goto_3
    mul-float/2addr v3, v1

    iget-boolean v4, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->isCircle:Z

    if-eqz v4, :cond_6

    const v4, 0x3f428f5c    # 0.76f

    goto :goto_4

    :cond_6
    const v4, 0x3f570a3d    # 0.84f

    :goto_4
    mul-float/2addr v1, v4

    iget-object v5, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->rimGlowPaint:Landroid/graphics/Paint;

    move v4, v2

    move v0, v3

    move v3, v1

    move v1, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 445
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 447
    :cond_7
    return-void

    .line 413
    :cond_8
    :goto_5
    return-void
.end method

.method setCornerRadius(F)V
    .locals 2

    .line 299
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 300
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->cornerPx:F

    .line 301
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidateOutline()V

    .line 302
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 304
    :cond_0
    return-void
.end method

.method setCustomFillColor(I)V
    .locals 1

    .line 279
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    if-eq v0, p1, :cond_0

    .line 280
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->customFillColor:I

    .line 281
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->shaderW:I

    .line 282
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 284
    :cond_0
    return-void
.end method

.method setGlassAlpha(F)V
    .locals 2

    .line 307
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 308
    iget v0, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 309
    iput p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->glassAlpha:F

    .line 310
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 312
    :cond_0
    return-void
.end method

.method setSkipGlass(Z)V
    .locals 1

    .line 287
    iput-boolean p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->skipGlass:Z

    .line 288
    if-eqz p1, :cond_0

    .line 289
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToOutline(Z)V

    .line 290
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 291
    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipChildren(Z)V

    .line 292
    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setClipToPadding(Z)V

    .line 293
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setWillNotDraw(Z)V

    .line 295
    :cond_0
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 296
    return-void
.end method
