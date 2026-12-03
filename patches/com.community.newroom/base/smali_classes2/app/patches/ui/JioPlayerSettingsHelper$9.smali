.class Lapp/patches/ui/JioPlayerSettingsHelper$9;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->triggerIntegratedSkip(Landroid/view/View;ZZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeSession:Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;

.field final synthetic val$badgeView:Landroid/view/View;

.field final synthetic val$skipBtn:Landroid/view/View;


# direct methods
.method constructor <init>(Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;Landroid/view/View;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 610
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$activeSession:Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$badgeView:Landroid/view/View;

    iput-object p3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$skipBtn:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 612
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$activeSession:Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;

    const/4 v1, 0x0

    iput v1, v0, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->totalSeconds:I

    .line 613
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$badgeView:Landroid/view/View;

    const-wide/16 v2, 0xb4

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    .line 614
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$badgeView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 615
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 616
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v5, Lapp/patches/ui/JioPlayerSettingsHelper$9$1;

    invoke-direct {v5, p0}, Lapp/patches/ui/JioPlayerSettingsHelper$9$1;-><init>(Lapp/patches/ui/JioPlayerSettingsHelper$9;)V

    .line 617
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 622
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 624
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$activeSession:Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;

    iget-boolean v0, v0, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->revealedTempButton:Z

    if-eqz v0, :cond_1

    .line 625
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$activeSession:Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;

    iput-boolean v1, v0, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->revealedTempButton:Z

    .line 626
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$9;->val$skipBtn:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 627
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 628
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/JioPlayerSettingsHelper$9$2;

    invoke-direct {v1, p0}, Lapp/patches/ui/JioPlayerSettingsHelper$9$2;-><init>(Lapp/patches/ui/JioPlayerSettingsHelper$9;)V

    .line 629
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 634
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 636
    :cond_1
    return-void
.end method
