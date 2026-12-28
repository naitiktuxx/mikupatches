.class final Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HomeSkeletonHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/HomeSkeletonHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MikuGrayscalePlaceholderDrawable"
.end annotation


# instance fields
.field private final bgColor:I

.field private final bgPaint:Landroid/graphics/Paint;

.field private final boundsF:Landroid/graphics/RectF;

.field private final circle:Z

.field private final cornerRadiusPx:I

.field private final dstRect:Landroid/graphics/Rect;

.field private final logoBitmap:Landroid/graphics/Bitmap;

.field private final maxLogoPx:I

.field private final minLogoBoxPx:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 250
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 246
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    .line 247
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->boundsF:Landroid/graphics/RectF;

    .line 248
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->dstRect:Landroid/graphics/Rect;

    .line 251
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveBlockColor(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgColor:I

    .line 252
    const/4 v0, 0x0

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->circle:Z

    .line 253
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->cornerRadiusPx:I

    .line 254
    const/high16 p2, 0x42300000    # 44.0f

    invoke-static {p1, p2}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->minLogoBoxPx:I

    .line 255
    invoke-static {p1, p2}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result p2

    iput p2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->maxLogoPx:I

    .line 256
    iget-boolean p2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->circle:Z

    if-eqz p2, :cond_1

    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$smgetMikuLogoBitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->logoBitmap:Landroid/graphics/Bitmap;

    .line 257
    iget-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 258
    iget-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    iget p2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 259
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 263
    invoke-virtual {p0}, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 265
    return-void

    .line 267
    :cond_0
    iget-object v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->boundsF:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 268
    iget-boolean v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->circle:Z

    if-eqz v1, :cond_1

    .line 269
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->boundsF:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->boundsF:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 270
    iget-object v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->boundsF:Landroid/graphics/RectF;

    iget-object v2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 271
    return-void

    .line 273
    :cond_1
    iget v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->cornerRadiusPx:I

    .line 276
    iget-object v2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->boundsF:Landroid/graphics/RectF;

    .line 273
    if-lez v1, :cond_2

    .line 274
    iget v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->cornerRadiusPx:I

    int-to-float v1, v1

    iget v3, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->cornerRadiusPx:I

    int-to-float v3, v3

    iget-object v4, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 276
    :cond_2
    iget-object v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 278
    :goto_0
    iget-object v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->logoBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_4

    .line 279
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 280
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 281
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 282
    iget v2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->minLogoBoxPx:I

    if-lt v1, v2, :cond_4

    .line 283
    iget-object v2, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 284
    iget-object v3, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 285
    if-lez v2, :cond_4

    if-lez v3, :cond_4

    .line 286
    iget v4, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->maxLogoPx:I

    int-to-float v1, v1

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 289
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    if-lt v2, v3, :cond_3

    .line 290
    nop

    .line 291
    int-to-float v6, v1

    int-to-float v3, v3

    mul-float/2addr v3, v4

    int-to-float v2, v2

    div-float/2addr v3, v2

    mul-float/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_1

    .line 293
    :cond_3
    nop

    .line 294
    int-to-float v6, v1

    int-to-float v2, v2

    mul-float/2addr v2, v4

    int-to-float v3, v3

    div-float/2addr v2, v3

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v9, v2

    move v2, v1

    move v1, v9

    .line 296
    :goto_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    .line 297
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    .line 298
    iget-object v4, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->dstRect:Landroid/graphics/Rect;

    div-int/lit8 v5, v1, 0x2

    sub-int v6, v3, v5

    div-int/lit8 v7, v2, 0x2

    sub-int v8, v0, v7

    sub-int/2addr v1, v5

    add-int/2addr v3, v1

    sub-int/2addr v2, v7

    add-int/2addr v0, v2

    invoke-virtual {v4, v6, v8, v3, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 303
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->logoBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->dstRect:Landroid/graphics/Rect;

    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$smgetGrayLogoPaint()Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 307
    :cond_4
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 321
    iget v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->cornerRadiusPx:I

    if-gtz v0, :cond_1

    iget-boolean v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->circle:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, -0x3

    :goto_1
    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 311
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 312
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 316
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 317
    return-void
.end method
