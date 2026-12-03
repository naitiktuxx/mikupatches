.class Lapp/patches/ui/PredictiveBackHelper$1;
.super Landroid/view/ViewOutlineProvider;
.source "PredictiveBackHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PredictiveBackHelper;->applyPreviewTransform(Landroid/view/View;FIFFFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$radius:F


# direct methods
.method constructor <init>(F)V
    .registers 2

    .line 268
    iput p1, p0, Lapp/patches/ui/PredictiveBackHelper$1;->val$radius:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 271
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    .line 272
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 273
    if-lez v3, :cond_14

    if-lez v4, :cond_14

    .line 274
    const/4 v2, 0x0

    iget v5, p0, Lapp/patches/ui/PredictiveBackHelper$1;->val$radius:F

    const/4 v1, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 276
    :cond_14
    return-void
.end method
