.class Lapp/patches/ui/JioPlayerUiV2Helper$6;
.super Ljava/lang/Object;
.source "JioPlayerUiV2Helper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerUiV2Helper;->animateControlHide(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 616
    iput-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$6;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 619
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$6;->val$v:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->handleCenterHideIfLoading(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_proceed_run

    return-void

    :cond_proceed_run
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$6;->val$v:Landroid/view/View;

    const v1, 0x7f0a9834

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 620
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$6;->val$v:Landroid/view/View;

    const v2, 0x7f0a9832

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 621
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$6;->val$v:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 622
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$6;->val$v:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 623
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$6;->val$v:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 624
    return-void
.end method
