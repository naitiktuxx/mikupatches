.class Lapp/patches/ui/GpuUiCompat$1;
.super Landroid/view/ViewOutlineProvider;
.source "GpuUiCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/GpuUiCompat;->applyPillOutline(Landroid/view/View;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cornerRadiusPx:F


# direct methods
.method constructor <init>(F)V
    .registers 2

    .line 57
    iput p1, p0, Lapp/patches/ui/GpuUiCompat$1;->val$cornerRadiusPx:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 60
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    .line 61
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 62
    if-lez v3, :cond_20

    if-lez v4, :cond_20

    .line 63
    iget p1, p0, Lapp/patches/ui/GpuUiCompat$1;->val$cornerRadiusPx:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 64
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 66
    :cond_20
    return-void
.end method
