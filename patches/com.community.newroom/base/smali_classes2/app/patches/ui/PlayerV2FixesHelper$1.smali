.class Lapp/patches/ui/PlayerV2FixesHelper$1;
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

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 48
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$sfgetsActivePlayerRef()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$sfgetsActivePlayerRef()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 49
    :goto_0
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_3

    .line 52
    :cond_1
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$sfgetsUserPaused()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$sfgetsExplicitLoading()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$sfgetsAutoStallActive()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    .line 55
    :cond_2
    const-string v1, "x"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$smgetBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "B"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$smgetBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "y"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$smgetBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 58
    :cond_3
    const-string v1, "C"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$smgetBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_4

    .line 59
    return-void

    .line 61
    :cond_4
    invoke-static {v2}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$sfputsAutoStallActive(Z)V

    .line 62
    invoke-static {v0, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->applyLoadingUi(Landroid/view/View;Z)V

    .line 63
    return-void

    .line 56
    :cond_5
    :goto_1
    return-void

    .line 53
    :cond_6
    :goto_2
    return-void

    .line 50
    :cond_7
    :goto_3
    return-void
.end method
