.class final Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;
.super Ljava/lang/Object;
.source "PredictiveBackHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PredictiveBackHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api34DialogHelper"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/view/View;F)V
    .registers 2

    .line 428
    invoke-static {p0, p1}, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;->applyDialogProgress(Landroid/view/View;F)V

    return-void
.end method

.method private static applyDialogProgress(Landroid/view/View;F)V
    .registers 5

    .line 481
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 482
    sub-float p1, v0, p1

    mul-float/2addr p1, p1

    sub-float p1, v0, p1

    .line 483
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 484
    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v2, p1

    sub-float v2, v0, v2

    .line 485
    invoke-virtual {p0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 486
    invoke-virtual {p0, v2}, Landroid/view/View;->setScaleY(F)V

    .line 487
    const/high16 v2, 0x42100000    # 36.0f

    mul-float/2addr v1, v2

    mul-float/2addr v1, p1

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 488
    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 489
    return-void
.end method

.method static register(Landroid/app/Dialog;Landroid/view/View;)Ljava/lang/Object;
    .registers 5

    .line 431
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v1

    .line 432
    if-nez v1, :cond_8

    return-object v0

    .line 433
    :cond_8
    new-instance v2, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;

    invoke-direct {v2, p1, p0}, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;-><init>(Landroid/view/View;Landroid/app/Dialog;)V

    .line 473
    const/4 p0, 0x0

    invoke-interface {v1, p0, v2}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_12

    .line 474
    return-object v2

    .line 475
    :catchall_12
    move-exception p0

    .line 476
    return-object v0
.end method
