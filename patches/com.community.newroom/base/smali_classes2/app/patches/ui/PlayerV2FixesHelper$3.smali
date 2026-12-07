.class Lapp/patches/ui/PlayerV2FixesHelper$3;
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

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 95
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 96
    :goto_0
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_3

    .line 99
    :cond_1
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$800()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$600()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$700()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$400()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    .line 102
    :cond_2
    const-string v1, "x"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->access$900(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "B"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->access$900(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "y"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->access$900(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 105
    :cond_3
    const-string v1, "C"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->access$900(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_4

    .line 106
    return-void

    .line 108
    :cond_4
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->access$702(Z)Z

    .line 109
    invoke-static {v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 110
    return-void

    .line 103
    :cond_5
    :goto_1
    return-void

    .line 100
    :cond_6
    :goto_2
    return-void

    .line 97
    :cond_7
    :goto_3
    return-void
.end method
