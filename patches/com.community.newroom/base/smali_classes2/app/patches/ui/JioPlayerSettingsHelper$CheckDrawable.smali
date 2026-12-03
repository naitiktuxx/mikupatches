.class final Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "JioPlayerSettingsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CheckDrawable"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(I)V
    .locals 2

    .line 1551
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1548
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    .line 1549
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->path:Landroid/graphics/Path;

    .line 1552
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1553
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1554
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1555
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1556
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 1559
    invoke-virtual {p0}, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1560
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    .line 1561
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    .line 1562
    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v1

    const/high16 v5, 0x40200000    # 2.5f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1563
    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 1564
    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->path:Landroid/graphics/Path;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    const v6, 0x3f051eb8    # 0.52f

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1565
    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->path:Landroid/graphics/Path;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    const v6, 0x3f3d70a4    # 0.74f

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1566
    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->path:Landroid/graphics/Path;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v5, 0x3f570a3d    # 0.84f

    mul-float/2addr v1, v5

    add-float/2addr v4, v1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    invoke-virtual {v3, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1567
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1568
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 1573
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 1570
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 1571
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
