.class public Lapp/patches/ui/ProgressiveBlurHeaderView;
.super Landroid/view/View;
.source "ProgressiveBlurHeaderView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;


# instance fields
.field private activeScroll:Z

.field private blurBitmap:Landroid/graphics/Bitmap;

.field private blurCanvas:Landroid/graphics/Canvas;

.field private cachedPager:Landroid/view/View;

.field private drawPaint:Landroid/graphics/Paint;

.field private dstRect:Landroid/graphics/RectF;

.field private fogPaint:Landroid/graphics/Paint;

.field private gpuHelper:Ljava/lang/Object;

.field private heavyMaskPaint:Landroid/graphics/Paint;

.field private isCapturing:Z

.field private lastCaptureTime:J

.field private lastH:I

.field private lastSig:I

.field private lastW:I

.field private lightBitmap:Landroid/graphics/Bitmap;

.field private lightCanvas:Landroid/graphics/Canvas;

.field private lightMaskPaint:Landroid/graphics/Paint;

.field private outputBitmap:Landroid/graphics/Bitmap;

.field private outputCanvas:Landroid/graphics/Canvas;

.field private visRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->init()V

    return-void
.end method

.method private captureAndBlur()V
    .locals 14

    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    if-nez v0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v0, :cond_6

    if-gtz v1, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->outputBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2

    iget v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastW:I

    if-ne v4, v0, :cond_2

    iget v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastH:I

    if-ne v4, v1, :cond_2

    iget-wide v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastCaptureTime:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x10

    cmp-long v4, v4, v6

    if-gez v4, :cond_2

    return-void

    :cond_2
    invoke-direct {p0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->findViewPager()Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_3

    return-void

    :cond_3
    iput-wide v2, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastCaptureTime:J

    div-int/lit8 v2, v0, 0x4

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/lit8 v5, v1, 0x4

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->outputBitmap:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_4

    iget v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastW:I

    if-ne v6, v0, :cond_4

    iget v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastH:I

    if-eq v6, v1, :cond_5

    :cond_4
    iput v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastW:I

    iput v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastH:I

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    iput-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurBitmap:Landroid/graphics/Bitmap;

    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v8, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;

    invoke-static {v2, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    iput-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightBitmap:Landroid/graphics/Bitmap;

    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v8, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightCanvas:Landroid/graphics/Canvas;

    invoke-static {v2, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->outputBitmap:Landroid/graphics/Bitmap;

    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->outputCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p0, v5}, Lapp/patches/ui/ProgressiveBlurHeaderView;->ensureShaders(I)V

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->dstRect:Landroid/graphics/RectF;

    int-to-float v7, v0

    int-to-float v8, v1

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_5
    iput-boolean v3, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    const/4 v3, 0x0

    :try_start_0
    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurBitmap:Landroid/graphics/Bitmap;

    const v7, -0xf4f4f1

    invoke-virtual {v6, v7}, Landroid/graphics/Bitmap;->eraseColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {v4}, Landroid/view/View;->getScrollX()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual {v4}, Landroid/view/View;->getScrollY()I

    move-result v8

    add-int/2addr v7, v8

    iget-object v8, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v8}, Landroid/graphics/Canvas;->save()I

    move-result v8

    int-to-float v9, v2

    int-to-float v0, v0

    div-float/2addr v9, v0

    int-to-float v0, v5

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v9, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;

    neg-int v1, v6

    int-to-float v1, v1

    neg-int v6, v7

    int-to-float v6, v6

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v4, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    iput-boolean v3, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lapp/patches/ui/DockStylePatch;->fastBoxBlur(Landroid/graphics/Bitmap;I)V

    iget-object v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v3}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightCanvas:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-virtual {v1, v0, v4, v4, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lapp/patches/ui/DockStylePatch;->fastBoxBlur(Landroid/graphics/Bitmap;I)V

    int-to-float v9, v2

    int-to-float v10, v5

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightCanvas:Landroid/graphics/Canvas;

    iget-object v11, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightMaskPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->blurCanvas:Landroid/graphics/Canvas;

    iget-object v11, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->heavyMaskPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->outputBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v3}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->outputCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-virtual {v6, v1, v4, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v6, v0, v4, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v11, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->fogPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_6
    :goto_2
    return-void
.end method

.method private static mapStopPositions([FF)[F
    .locals 8

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v1, p1, v0

    if-gtz v1, :cond_1

    return-object p0

    :cond_1
    array-length v1, p0

    new-array v2, v1, [F

    div-float v3, p1, v0

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, p1

    div-float/2addr v4, v0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_3

    aget v6, p0, v5

    cmpl-float v7, v6, v0

    if-lez v7, :cond_2

    sub-float/2addr v6, v0

    mul-float/2addr v6, v4

    add-float/2addr v6, p1

    goto :goto_1

    :cond_2
    mul-float/2addr v6, v3

    :goto_1
    aput v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    return-object v2
.end method

.method public ensureShaders(I)V
    .locals 14

    int-to-float v10, p1

    const/high16 v0, 0x3f000000    # 0.5f

    if-lez p1, :cond_split_ready

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_split_ready

    :try_start_tag
    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_split_ready

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    mul-float/2addr v1, v2

    sub-float v2, v10, v1

    div-float v1, v2, v10

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3f70a3d7    # 0.94f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0
    :try_end_tag
    .catch Ljava/lang/Throwable; {:try_start_tag .. :try_end_tag} :catch_tag

    goto :cond_split_ready

    :catch_tag
    const/high16 v0, 0x3f000000    # 0.5f

    :cond_split_ready
    new-instance v6, Landroid/graphics/LinearGradient;

    const/16 v7, 0x8

    new-array v11, v7, [I

    fill-array-data v11, :array_fog_colors

    new-array v12, v7, [F

    fill-array-data v12, :array_fog_pos

    invoke-static {v12, v0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->mapStopPositions([FF)[F

    move-result-object v12

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iget-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->fogPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance v6, Landroid/graphics/LinearGradient;

    const/4 v7, 0x7

    new-array v11, v7, [I

    fill-array-data v11, :array_light_colors

    new-array v12, v7, [F

    fill-array-data v12, :array_light_pos

    invoke-static {v12, v0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->mapStopPositions([FF)[F

    move-result-object v12

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iget-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightMaskPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance v6, Landroid/graphics/LinearGradient;

    const/4 v7, 0x7

    new-array v11, v7, [I

    fill-array-data v11, :array_heavy_colors

    new-array v12, v7, [F

    fill-array-data v12, :array_heavy_pos

    invoke-static {v12, v0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->mapStopPositions([FF)[F

    move-result-object v12

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iget-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->heavyMaskPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    nop

    :array_fog_colors
    .array-data 4
        -0x3fedede8
        -0x4bedede8
        -0x6bedede8
        0x60121218
        0x32121218
        0x14121218
        0x5121218
        0x121218
    .end array-data

    :array_fog_pos
    .array-data 4
        0x0
        0x3ed70a3d
        0x3f0a3d71
        0x3f266666
        0x3f400000
        0x3f570a3d
        0x3f6b851f
        0x3f800000
    .end array-data

    :array_light_colors
    .array-data 4
        -0x1
        -0x1
        -0x66000001
        0x3effffff
        0x12ffffff
        0x3ffffff
        0xffffff
    .end array-data

    :array_light_pos
    .array-data 4
        0x0
        0x3f000000
        0x3f2e147b
        0x3f4ccccd
        0x3f63d70a
        0x3f75c28f
        0x3f800000
    .end array-data

    :array_heavy_colors
    .array-data 4
        -0x1
        -0x1
        -0x59000001
        0x48ffffff
        0x10ffffff
        0xffffff
        0xffffff
    .end array-data

    :array_heavy_pos
    .array-data 4
        0x0
        0x3ef5c28f
        0x3f19999a
        0x3f333333
        0x3f47ae14
        0x3f59999a
        0x3f800000
    .end array-data
.end method

.method private computeScrollSignature(Landroid/view/View;I)I
    .locals 7

    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v0, v1

    instance-of v1, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_1

    move-object v1, p1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    iput-boolean v2, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->activeScroll:Z

    :cond_0

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v2}, Landroid/view/View;->getTranslationY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    add-int/2addr v0, v2

    :cond_1
    const/16 v1, 0x9

    if-ge p2, v1, :cond_4

    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    add-int/lit8 v4, p2, 0x1

    :goto_0
    if-ge v3, v2, :cond_4

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v6

    if-lez v6, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v6

    const/16 p2, 0x4b0

    if-ge v6, p2, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v6

    if-ge v6, p1, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v6

    if-lez v6, :cond_3

    invoke-direct {p0, v5, v4}, Lapp/patches/ui/ProgressiveBlurHeaderView;->computeScrollSignature(Landroid/view/View;I)I

    move-result v5

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method

.method private findViewPager()Landroid/view/View;
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->cachedPager:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, v0, :cond_0

    return-object v1

    :cond_0
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return-object v2

    :cond_1
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-ne v4, p0, :cond_2

    return-object v2

    :cond_2
    instance-of v4, v4, Landroidx/viewpager2/widget/ViewPager2;

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroidx/core/widget/NestedScrollView;

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_2_next

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    const-string v2, "miku_blur_target"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v2, 0x0

    if-eqz v4, :cond_2_next

    :cond_3
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->cachedPager:Landroid/view/View;

    return-object v0

    :cond_2_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-object v2
.end method

.method private init()V
    .locals 3

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->fogPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightMaskPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->heavyMaskPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->drawPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->dstRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->visRect:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->findViewPager()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->gpuHelper:Ljava/lang/Object;

    if-nez v0, :cond_1

    new-instance v0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;

    invoke-direct {v0}, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->gpuHelper:Ljava/lang/Object;

    :cond_1
    check-cast v0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    :try_start_0
    move-object v1, p0

    move-object v2, p1

    iget-object v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->fogPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lightMaskPaint:Landroid/graphics/Paint;

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->heavyMaskPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v6}, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->draw(Lapp/patches/ui/ProgressiveBlurHeaderView;Landroid/graphics/Canvas;Landroid/view/View;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    if-eqz v0, :cond_2

    return-void

    :cond_2
    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    throw v0

    :cond_3
    :goto_0
    iget-object v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->outputBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    iget-object v2, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->dstRect:Landroid/graphics/RectF;

    iget-object v3, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->drawPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_4
    return-void
.end method

.method public onPreDraw()Z
    .locals 7

    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    const/4 v1, 0x1

    if-nez v0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->findViewPager()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->visRect:Landroid/graphics/Rect;

    if-eqz v1, :cond_vis_ok

    invoke-virtual {p0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v1

    if-nez v1, :cond_vis_ok

    const/4 v0, 0x1

    return v0

    :cond_vis_ok
    const/4 v1, 0x0

    iput-boolean v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->activeScroll:Z

    invoke-direct {p0, v0, v1}, Lapp/patches/ui/ProgressiveBlurHeaderView;->computeScrollSignature(Landroid/view/View;I)I

    move-result v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget v3, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastSig:I

    if-ne v0, v3, :cond_1

    iget-wide v3, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastCaptureTime:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x1f4

    cmp-long v3, v3, v5

    if-ltz v3, :cond_2

    :cond_1
    iput v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastSig:I

    iput-wide v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->lastCaptureTime:J

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_2
    const/4 v0, 0x1

    return v0

    :cond_3
    invoke-direct {p0}, Lapp/patches/ui/ProgressiveBlurHeaderView;->captureAndBlur()V

    :cond_4
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public onScrollChanged()V
    .locals 1

    iget-boolean v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView;->isCapturing:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method
