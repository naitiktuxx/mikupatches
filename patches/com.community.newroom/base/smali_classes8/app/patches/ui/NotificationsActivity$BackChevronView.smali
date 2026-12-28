.class final Lapp/patches/ui/NotificationsActivity$BackChevronView;
.super Landroid/view/View;
.source "NotificationsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/NotificationsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BackChevronView"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 48
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->paint:Landroid/graphics/Paint;

    .line 45
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->path:Landroid/graphics/Path;

    .line 49
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->paint:Landroid/graphics/Paint;

    const v1, -0xa0a09

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 51
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 52
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 53
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 54
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 58
    invoke-virtual {p0}, Lapp/patches/ui/NotificationsActivity$BackChevronView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 59
    invoke-virtual {p0}, Lapp/patches/ui/NotificationsActivity$BackChevronView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 60
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    .line 61
    mul-float/2addr v1, v2

    .line 62
    invoke-virtual {p0}, Lapp/patches/ui/NotificationsActivity$BackChevronView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 63
    iget-object v3, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 64
    iget-object v3, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->path:Landroid/graphics/Path;

    const/high16 v4, 0x40600000    # 3.5f

    mul-float/2addr v4, v2

    add-float v5, v0, v4

    const/high16 v6, 0x40d00000    # 6.5f

    mul-float/2addr v2, v6

    sub-float v6, v1, v2

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 65
    iget-object v3, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->path:Landroid/graphics/Path;

    sub-float/2addr v0, v4

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 66
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->path:Landroid/graphics/Path;

    add-float/2addr v1, v2

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 67
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lapp/patches/ui/NotificationsActivity$BackChevronView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 68
    return-void
.end method
