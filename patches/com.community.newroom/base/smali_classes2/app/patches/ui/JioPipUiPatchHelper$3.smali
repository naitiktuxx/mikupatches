.class Lapp/patches/ui/JioPipUiPatchHelper$3;
.super Ljava/lang/Object;
.source "JioPipUiPatchHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPipUiPatchHelper;->scheduleEnforce(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 562
    iput-object p1, p0, Lapp/patches/ui/JioPipUiPatchHelper$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 565
    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 566
    iget-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$3;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lapp/patches/ui/JioPipUiPatchHelper;->enterPipUi(Landroid/app/Activity;)V

    .line 568
    :cond_0
    return-void
.end method
