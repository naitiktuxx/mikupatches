.class Lapp/patches/ui/JioPipHelper$2;
.super Ljava/lang/Object;
.source "JioPipHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPipHelper;->exitPipUi(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 492
    iput-object p1, p0, Lapp/patches/ui/JioPipHelper$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 495
    iget-object v0, p0, Lapp/patches/ui/JioPipHelper$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lapp/patches/ui/JioPipHelper$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lapp/patches/ui/JioPipHelper$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 496
    iget-object v0, p0, Lapp/patches/ui/JioPipHelper$2;->val$activity:Landroid/app/Activity;

    invoke-static {}, Lapp/patches/ui/JioPipHelper;->-$$Nest$smisActivePlayerPlaying()Z

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    .line 498
    :cond_22
    return-void
.end method
