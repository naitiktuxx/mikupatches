.class Lapp/patches/ui/JioPipUiPatchHelper$1;
.super Ljava/lang/Object;
.source "JioPipUiPatchHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 304
    iput-object p1, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 307
    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 310
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->computeSourceRectHint(Landroid/app/Activity;)Landroid/graphics/Rect;

    move-result-object v0

    .line 311
    if-nez v0, :cond_1

    .line 312
    return-void

    .line 314
    :cond_1
    iget-object v1, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    iget-object v1, v1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->lastSyncedRect:Landroid/graphics/Rect;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    iget-object v1, v1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->lastSyncedRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 315
    return-void

    .line 317
    :cond_2
    iget-object v1, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$state:Lapp/patches/ui/JioPipUiPatchHelper$PipState;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v2, v1, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->lastSyncedRect:Landroid/graphics/Rect;

    .line 319
    :try_start_0
    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lapp/patches/ui/JioPipHelper;->refreshPipParams(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 320
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 321
    return-void

    .line 308
    :cond_3
    :goto_1
    return-void
.end method
