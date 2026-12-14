.class final Lapp/patches/ui/PermissionsActivity$ChevronRightView;
.super Landroid/view/View;
.source "PermissionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PermissionsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChevronRightView"
.end annotation


# instance fields
.field private final mPaint:Landroid/graphics/Paint;

.field private final mPath:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 875
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 871
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPaint:Landroid/graphics/Paint;

    .line 872
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPath:Landroid/graphics/Path;

    .line 876
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPaint:Landroid/graphics/Paint;

    const v1, -0x85857b

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 877
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 878
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 879
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 880
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const v1, 0x3fd9999a    # 1.7f

    mul-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 881
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 885
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 886
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 887
    iget-object v2, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 888
    iget-object v2, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPath:Landroid/graphics/Path;

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v0

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 889
    iget-object v2, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPath:Landroid/graphics/Path;

    const v4, 0x3f266666    # 0.65f

    mul-float/2addr v0, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 890
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPath:Landroid/graphics/Path;

    const v2, 0x3f428f5c    # 0.76f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 891
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$ChevronRightView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 892
    return-void
.end method
