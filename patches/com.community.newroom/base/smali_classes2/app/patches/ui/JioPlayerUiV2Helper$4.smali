.class Lapp/patches/ui/JioPlayerUiV2Helper$4;
.super Ljava/lang/Object;
.source "JioPlayerUiV2Helper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerUiV2Helper;->hideSkipSession()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$centerLayout:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 532
    iput-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$4;->val$centerLayout:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 534
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$4;->val$centerLayout:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->handleCenterHideIfLoading(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_proceed_skip_end

    return-void

    :cond_proceed_skip_end
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$4;->val$centerLayout:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 535
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$4;->val$centerLayout:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 536
    invoke-static {}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$200()Landroid/view/View;

    move-result-object v0

    .line 537
    if-eqz v0, :cond_2

    .line 538
    const-string v1, "ivBackward"

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$300(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 539
    const-string v2, "ivForward"

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$300(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 540
    const-string v3, "ivCenterPause"

    invoke-static {v0, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->access$300(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 541
    const/4 v3, 0x4

    if-eqz v1, :cond_0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 542
    :cond_0
    if-eqz v2, :cond_1

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 543
    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 545
    :cond_2
    return-void
.end method
