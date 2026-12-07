.class Lapp/patches/ui/PlayerV2FixesHelper$2;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerV2FixesHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 84
    const/4 v0, 0x0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->access$402(Z)Z

    .line 85
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 86
    :goto_0
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 87
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$600()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$700()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    invoke-static {v1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 89
    :cond_3
    return-void
.end method
