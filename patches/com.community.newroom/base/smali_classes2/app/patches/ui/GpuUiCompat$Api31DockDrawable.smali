.class final Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "GpuUiCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/GpuUiCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api31DockDrawable"
.end annotation


# instance fields
.field private backdropRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private bh:I

.field private blurNode:Landroid/graphics/RenderNode;

.field private final borderPaint:Landroid/graphics/Paint;

.field private bw:I

.field private final cornerRadiusPx:F

.field private final glassPaint:Landroid/graphics/Paint;

.field private isCapturing:Z

.field private lastCaptureMs:J

.field private lastH:I

.field private lastW:I

.field private final locBackdrop:[I

.field private final locTarget:[I

.field private final rectF:Landroid/graphics/RectF;

.field private sourceNode:Landroid/graphics/RenderNode;

.field private final strokeWidthPx:F

.field private final targetRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/view/View;IFF)V
    .registers 7

    .line 214
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 197
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->glassPaint:Landroid/graphics/Paint;

    .line 198
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->borderPaint:Landroid/graphics/Paint;

    .line 199
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->rectF:Landroid/graphics/RectF;

    .line 202
    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locTarget:[I

    .line 203
    new-array v0, v0, [I

    iput-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locBackdrop:[I

    .line 215
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->targetRef:Ljava/lang/ref/WeakReference;

    .line 216
    iput p3, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->cornerRadiusPx:F

    .line 217
    iput p4, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->strokeWidthPx:F

    .line 219
    iget-object p1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->glassPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 220
    iget-object p1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->glassPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 222
    iget-object p1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->borderPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 223
    iget-object p1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 224
    iget-object p1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->borderPaint:Landroid/graphics/Paint;

    const p2, 0x40ffffff    # 7.9999995f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 225
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 229
    iget-boolean v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->isCapturing:Z

    if-eqz v0, :cond_5

    return-void

    .line 230
    :cond_5
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->targetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    .line 231
    if-nez v1, :cond_11

    return-void

    .line 233
    :cond_11
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 234
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 235
    if-lez v2, :cond_1a9

    if-gtz v3, :cond_1f

    goto/16 :goto_1a9

    .line 237
    :cond_1f
    iget v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastW:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v0, :cond_29

    iget v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastH:I

    if-eq v3, v0, :cond_7e

    .line 238
    :cond_29
    iput v2, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastW:I

    .line 239
    iput v3, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastH:I

    .line 240
    div-int/lit8 v0, v2, 0x4

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    .line 241
    div-int/lit8 v0, v3, 0x4

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    .line 242
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->borderPaint:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    int-to-float v10, v3

    const v7, 0x20ffffff

    const v8, 0xdffffff

    const v9, 0x55ffffff    # 3.518437E13f

    filled-new-array {v9, v7, v8}, [I

    move-result-object v11

    const/4 v7, 0x3

    new-array v12, v7, [F

    fill-array-data v12, :array_1aa

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 248
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    if-eqz v0, :cond_6d

    .line 249
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    iget v6, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    iget v7, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    invoke-virtual {v0, v5, v5, v6, v7}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 251
    :cond_6d
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    if-eqz v0, :cond_7a

    .line 252
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    iget v6, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    iget v7, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    invoke-virtual {v0, v5, v5, v6, v7}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 254
    :cond_7a
    const-wide/16 v6, 0x0

    iput-wide v6, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastCaptureMs:J

    .line 257
    :cond_7e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_17d

    .line 258
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->backdropRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_bd_scan

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_bd_scan

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    if-ne v7, v8, :cond_bd_scan

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_bd_scan

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v7

    if-lez v7, :cond_bd_scan

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v7

    if-lez v7, :cond_bd_scan

    goto :goto_bd_ok

    :cond_bd_scan
    invoke-static {v1}, Lapp/patches/ui/GpuUiCompat;->findDockBackdropSibling(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_bd_ok

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v7, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->backdropRef:Ljava/lang/ref/WeakReference;

    :cond_bd_ok
    :goto_bd_ok

    .line 259
    nop

    .line 260
    if-nez v0, :cond_92

    .line 261
    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 262
    move v7, v4

    goto :goto_93

    .line 260
    :cond_92
    move v7, v5

    .line 264
    :goto_93
    if-eqz v0, :cond_17d

    .line 265
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    if-nez v8, :cond_d4

    .line 266
    new-instance v8, Landroid/graphics/RenderNode;

    const-string v9, "DockBlurSrc"

    invoke-direct {v8, v9}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    .line 267
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    iget v9, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    iget v10, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    invoke-virtual {v8, v5, v5, v9, v10}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 268
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v8, v4}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 270
    new-instance v8, Landroid/graphics/RenderNode;

    const-string v9, "DockBlurOut"

    invoke-direct {v8, v9}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    .line 271
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    iget v9, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    iget v10, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    invoke-virtual {v8, v5, v5, v9, v10}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 272
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v8, v4}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 273
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v10, v10, v9}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 276
    :cond_d4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 277
    iget-object v10, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v10}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v10

    if-eqz v10, :cond_ea

    iget-wide v10, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastCaptureMs:J

    sub-long v10, v8, v10

    const-wide/16 v12, 0x20

    cmp-long v10, v10, v12

    if-ltz v10, :cond_164

    .line 278
    :cond_ea
    iput-wide v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->lastCaptureMs:J

    .line 279
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locTarget:[I

    invoke-virtual {v1, v8}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 280
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locBackdrop:[I

    invoke-virtual {v0, v8}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 281
    iget-object v8, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locTarget:[I

    aget v8, v8, v5

    iget-object v9, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locBackdrop:[I

    aget v9, v9, v5

    sub-int/2addr v8, v9

    int-to-float v8, v8

    .line 282
    iget-object v9, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locTarget:[I

    aget v9, v9, v4

    iget-object v10, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->locBackdrop:[I

    aget v10, v10, v4

    sub-int/2addr v9, v10

    int-to-float v9, v9

    .line 284
    iput-boolean v4, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->isCapturing:Z

    .line 285
    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v4

    .line 286
    if-eqz v7, :cond_115

    .line 287
    invoke-virtual {v1, v6}, Landroid/view/View;->setAlpha(F)V

    .line 289
    :cond_115
    iget-object v10, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    iget v11, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    iget v12, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    invoke-virtual {v10, v11, v12}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v10

    .line 291
    const v11, -0xf4f4f1

    :try_start_122
    invoke-virtual {v10, v11}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 292
    iget v11, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    int-to-float v11, v11

    int-to-float v12, v2

    div-float/2addr v11, v12

    iget v12, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    int-to-float v12, v12

    int-to-float v13, v3

    div-float/2addr v12, v13

    invoke-virtual {v10, v11, v12}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    .line 293
    neg-float v8, v8

    neg-float v9, v9

    invoke-virtual {v10, v8, v9}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 294
    invoke-virtual {v0, v10}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_13a
    .catchall {:try_start_122 .. :try_end_13a} :catchall_142

    .line 297
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 298
    if-eqz v7, :cond_14d

    .line 299
    goto :goto_14a

    .line 295
    :catchall_142
    move-exception v0

    .line 297
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 298
    if-eqz v7, :cond_14d

    .line 299
    :goto_14a
    invoke-virtual {v1, v4}, Landroid/view/View;->setAlpha(F)V

    .line 301
    :cond_14d
    iput-boolean v5, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->isCapturing:Z

    .line 302
    nop

    .line 304
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    iget v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    iget v4, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    invoke-virtual {v0, v1, v4}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 305
    iget-object v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 306
    iget-object v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 309
    :cond_164
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 310
    int-to-float v1, v2

    iget v4, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bw:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    int-to-float v4, v3

    iget v5, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->bh:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 311
    iget-object v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->blurNode:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 312
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 316
    :cond_17d
    iget v0, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->cornerRadiusPx:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 317
    iget-object v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->rectF:Landroid/graphics/RectF;

    int-to-float v2, v2

    int-to-float v3, v3

    invoke-virtual {v1, v6, v6, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 318
    iget-object v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->rectF:Landroid/graphics/RectF;

    iget-object v2, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->glassPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 320
    iget v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->strokeWidthPx:F

    mul-float/2addr v1, v4

    .line 321
    iget-object v2, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 322
    iget-object v1, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->rectF:Landroid/graphics/RectF;

    iget-object v2, p0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 323
    return-void

    .line 235
    :cond_1a9
    :goto_1a9
    return-void

    :array_1aa
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .registers 2

    .line 334
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .line 326
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .line 329
    return-void
.end method
