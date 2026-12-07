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

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 61
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 62
    :goto_0
    const/4 v1, 0x0

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->access$102(I)I

    .line 63
    if-eqz v0, :cond_1

    .line 64
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$200()Z

    move-result v1

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->access$300(Landroid/view/View;Z)V

    .line 65
    invoke-static {}, Lapp/patches/ui/PlayerV2FixesHelper;->access$200()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->access$300(Landroid/view/View;Z)V

    .line 67
    :cond_1
    return-void
.end method
