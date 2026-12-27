.class final Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PermissionsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PermissionsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CardSegmentDrawable"
.end annotation


# static fields
.field static final MODE_BOTTOM:I = 0x3

.field static final MODE_MIDDLE:I = 0x2

.field static final MODE_SINGLE:I = 0x0

.field static final MODE_TOP:I = 0x1


# instance fields
.field private final mFillPaint:Landroid/graphics/Paint;

.field private final mMode:I

.field private final mPath:Landroid/graphics/Path;

.field private final mRadius:F

.field private final mRect:Landroid/graphics/RectF;

.field private final mStrokePaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(IF)V
    .locals 2

    .line 1450
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1445
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mFillPaint:Landroid/graphics/Paint;

    .line 1446
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    .line 1447
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mPath:Landroid/graphics/Path;

    .line 1448
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mRect:Landroid/graphics/RectF;

    .line 1451
    iput p1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    .line 1452
    iput p2, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mRadius:F

    .line 1453
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mFillPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-static {p2}, Lapp/patches/ui/OledModeHelper;->resolveCardBgColor(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1454
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mFillPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1455
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    const p2, 0x16ffffff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1456
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1457
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 p2, 0x3fc00000    # 1.5f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1458
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 1462
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1463
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1464
    return-void

    .line 1466
    :cond_0
    iget-object v1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    .line 1467
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v1

    .line 1468
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v2

    .line 1469
    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    sub-float/2addr v4, v2

    .line 1470
    iget v5, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v7, 0x3

    const/4 v8, 0x2

    if-eq v5, v8, :cond_2

    iget v5, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    if-ne v5, v7, :cond_1

    goto :goto_0

    :cond_1
    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float/2addr v5, v2

    goto :goto_1

    :cond_2
    :goto_0
    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    sub-float/2addr v5, v1

    sub-float/2addr v5, v6

    .line 1471
    :goto_1
    iget v9, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    const/4 v10, 0x1

    if-eq v9, v8, :cond_4

    iget v9, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    if-ne v9, v10, :cond_3

    goto :goto_2

    :cond_3
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    sub-float/2addr v1, v2

    goto :goto_3

    :cond_4
    :goto_2
    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    add-float v1, v2, v6

    .line 1473
    :goto_3
    iget v2, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    const/4 v6, 0x0

    if-eqz v2, :cond_6

    iget v2, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    if-ne v2, v10, :cond_5

    goto :goto_4

    :cond_5
    move v2, v6

    goto :goto_5

    :cond_6
    :goto_4
    iget v2, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mRadius:F

    .line 1474
    :goto_5
    iget v9, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    if-eqz v9, :cond_7

    iget v9, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mMode:I

    if-ne v9, v7, :cond_8

    :cond_7
    iget v6, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mRadius:F

    .line 1475
    :cond_8
    const/16 v9, 0x8

    new-array v9, v9, [F

    const/4 v11, 0x0

    aput v2, v9, v11

    aput v2, v9, v10

    aput v2, v9, v8

    aput v2, v9, v7

    const/4 v2, 0x4

    aput v6, v9, v2

    const/4 v2, 0x5

    aput v6, v9, v2

    const/4 v2, 0x6

    aput v6, v9, v2

    const/4 v2, 0x7

    aput v6, v9, v2

    .line 1477
    iget-object v2, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3, v5, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1478
    iget-object v1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1479
    iget-object v1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mPath:Landroid/graphics/Path;

    iget-object v2, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mRect:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v9, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 1481
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1482
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 1483
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1484
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1485
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1486
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 1502
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 1490
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1491
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1492
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 1496
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1497
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$CardSegmentDrawable;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1498
    return-void
.end method
