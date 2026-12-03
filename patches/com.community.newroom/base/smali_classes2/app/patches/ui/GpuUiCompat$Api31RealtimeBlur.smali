.class final Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;
.super Ljava/lang/Object;
.source "GpuUiCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/GpuUiCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api31RealtimeBlur"
.end annotation


# instance fields
.field private blurNode:Landroid/graphics/RenderNode;

.field private lastH:I

.field private lastRadius:F

.field private lastW:I

.field private final locBlur:[I

.field private final locDecor:[I

.field private final overlayPaint:Landroid/graphics/Paint;

.field private sourceNode:Landroid/graphics/RenderNode;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 343
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->lastRadius:F

    .line 344
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->overlayPaint:Landroid/graphics/Paint;

    .line 345
    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locDecor:[I

    .line 346
    new-array v0, v0, [I

    iput-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locBlur:[I

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/GpuUiCompat$1;)V
    .registers 2

    .line 338
    invoke-direct {p0}, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;-><init>()V

    return-void
.end method


# virtual methods
.method draw(Landroid/view/View;Landroid/graphics/Canvas;Landroid/view/View;FFI)Z
    .registers 24

    .line 349
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v0, p3

    move/from16 v3, p6

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v4

    .line 350
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v5

    .line 351
    const/4 v6, 0x0

    if-lez v4, :cond_11b

    if-gtz v5, :cond_19

    move/from16 v16, v6

    goto/16 :goto_11d

    .line 353
    :cond_19
    const/high16 v7, 0x3f800000    # 1.0f

    move/from16 v8, p5

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 354
    const/high16 v9, 0x42400000    # 48.0f

    div-float v10, p4, v8

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 355
    int-to-float v9, v4

    div-float v10, v9, v8

    float-to-int v10, v10

    const/4 v11, 0x1

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 356
    int-to-float v12, v5

    div-float v8, v12, v8

    float-to-int v8, v8

    invoke-static {v11, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 358
    iget-object v13, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    if-nez v13, :cond_54

    .line 359
    new-instance v13, Landroid/graphics/RenderNode;

    const-string v14, "RtBlurSrc"

    invoke-direct {v13, v14}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v13, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    .line 360
    new-instance v13, Landroid/graphics/RenderNode;

    const-string v14, "RtBlurOut"

    invoke-direct {v13, v14}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v13, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->blurNode:Landroid/graphics/RenderNode;

    .line 363
    :cond_54
    iget v13, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->lastW:I

    if-ne v4, v13, :cond_6a

    iget v13, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->lastH:I

    if-ne v5, v13, :cond_6a

    iget v13, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->lastRadius:F

    sub-float v13, v7, v13

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const/high16 v14, 0x3e800000    # 0.25f

    cmpl-float v13, v13, v14

    if-lez v13, :cond_8f

    .line 364
    :cond_6a
    iput v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->lastW:I

    .line 365
    iput v5, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->lastH:I

    .line 366
    iput v7, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->lastRadius:F

    .line 367
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v6, v6, v10, v8}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 368
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v11}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 369
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v6, v6, v10, v8}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 370
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v11}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 371
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->blurNode:Landroid/graphics/RenderNode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v7, v7, v5}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 374
    :cond_8f
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locDecor:[I

    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 375
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locBlur:[I

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 376
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locBlur:[I

    aget v4, v4, v6

    iget-object v5, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locDecor:[I

    aget v5, v5, v6

    sub-int/2addr v4, v5

    int-to-float v4, v4

    .line 377
    iget-object v5, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locBlur:[I

    aget v5, v5, v11

    iget-object v7, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->locDecor:[I

    aget v7, v7, v11

    sub-int/2addr v5, v7

    int-to-float v5, v5

    .line 379
    iget-object v7, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v10, v8}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v7

    .line 381
    const v13, 0xffffff

    and-int/2addr v13, v3

    :try_start_b9
    invoke-virtual {v7, v13}, Landroid/graphics/RecordingCanvas;->drawColor(I)V
    :try_end_bc
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_112

    .line 382
    int-to-float v13, v10

    div-float v14, v13, v9

    int-to-float v15, v8

    move/from16 v16, v6

    div-float v6, v15, v12

    :try_start_c4
    invoke-virtual {v7, v14, v6}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    .line 383
    neg-float v4, v4

    neg-float v5, v5

    invoke-virtual {v7, v4, v5}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 384
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 385
    if-eqz v4, :cond_d5

    .line 386
    invoke-virtual {v4, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 388
    :cond_d5
    invoke-virtual {v0, v7}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_d8
    .catchall {:try_start_c4 .. :try_end_d8} :catchall_110

    .line 392
    nop

    .line 393
    iget-object v0, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 395
    iget-object v0, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v10, v8}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 396
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v4}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 397
    iget-object v0, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 399
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 400
    div-float v4, v9, v13

    div-float v5, v12, v15

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 401
    iget-object v4, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v4}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 402
    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 404
    iget-object v0, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->overlayPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 405
    const/4 v4, 0x0

    iget-object v7, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->overlayPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move v5, v9

    move v6, v12

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 406
    return v11

    .line 389
    :catchall_110
    move-exception v0

    goto :goto_115

    :catchall_112
    move-exception v0

    move/from16 v16, v6

    .line 390
    :goto_115
    iget-object v0, v1, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 391
    return v16

    .line 351
    :cond_11b
    move/from16 v16, v6

    :goto_11d
    return v16
.end method
