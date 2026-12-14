.class Lapp/patches/ui/JioPipUiPatchHelper$2;
.super Ljava/lang/Object;
.source "JioPipUiPatchHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPipUiPatchHelper;->attachLayoutWatcher(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lapp/patches/ui/JioPipUiPatchHelper$PipState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 324
    iput-object p1, p0, Lapp/patches/ui/JioPipUiPatchHelper$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lapp/patches/ui/JioPipUiPatchHelper$2;->val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 4

    .line 327
    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 330
    :cond_0
    invoke-static {}, Lapp/patches/ui/JioPipUiPatchHelper;->access$1000()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/JioPipUiPatchHelper$2;->val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    iget-object v1, v1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->syncRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 331
    invoke-static {}, Lapp/patches/ui/JioPipUiPatchHelper;->access$1000()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/JioPipUiPatchHelper$2;->val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    iget-object v1, v1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->syncRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 332
    return-void

    .line 328
    :cond_1
    :goto_0
    return-void
.end method
