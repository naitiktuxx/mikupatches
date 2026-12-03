.class final Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper;
.super Ljava/lang/Object;
.source "PredictiveBackHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PredictiveBackHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api33DialogHelper"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static register(Landroid/app/Dialog;)Ljava/lang/Object;
    .registers 4

    .line 401
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v1

    .line 402
    if-nez v1, :cond_8

    return-object v0

    .line 403
    :cond_8
    new-instance v2, Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper$1;

    invoke-direct {v2, p0}, Lapp/patches/ui/PredictiveBackHelper$Api33DialogHelper$1;-><init>(Landroid/app/Dialog;)V

    .line 409
    const/4 p0, 0x0

    invoke-interface {v1, p0, v2}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_12

    .line 410
    return-object v2

    .line 411
    :catchall_12
    move-exception p0

    .line 412
    return-object v0
.end method

.method static unregister(Landroid/app/Dialog;Ljava/lang/Object;)V
    .registers 3

    .line 418
    :try_start_0
    instance-of v0, p1, Landroid/window/OnBackInvokedCallback;

    if-eqz v0, :cond_11

    .line 419
    invoke-virtual {p0}, Landroid/app/Dialog;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    .line 420
    if-eqz p0, :cond_11

    .line 421
    check-cast p1, Landroid/window/OnBackInvokedCallback;

    invoke-interface {p0, p1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    goto :goto_11

    .line 424
    :catchall_10
    move-exception p0

    :cond_11
    :goto_11
    nop

    .line 425
    return-void
.end method
