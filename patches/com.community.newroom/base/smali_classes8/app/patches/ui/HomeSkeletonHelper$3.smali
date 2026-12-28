.class Lapp/patches/ui/HomeSkeletonHelper$3;
.super Ljava/lang/Object;
.source "HomeSkeletonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/HomeSkeletonHelper;->revealDetailContent(Landroidx/fragment/app/Fragment;Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$animateTarget:Landroid/view/View;

.field final synthetic val$flStateView:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 795
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 798
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 807
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    const-wide/16 v2, 0xdc

    if-eqz v0, :cond_1

    .line 808
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 809
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 810
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$sfgetEASE_OUT()Landroid/view/animation/Interpolator;

    move-result-object v4

    .line 811
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 812
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v4, Lapp/patches/ui/HomeSkeletonHelper$3$1;

    invoke-direct {v4, p0}, Lapp/patches/ui/HomeSkeletonHelper$3$1;-><init>(Lapp/patches/ui/HomeSkeletonHelper$3;)V

    .line 813
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 820
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 822
    :cond_1
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 823
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 824
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$sfgetEASE_OUT()Landroid/view/animation/Interpolator;

    move-result-object v1

    .line 825
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 826
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/HomeSkeletonHelper$3$2;

    invoke-direct {v1, p0}, Lapp/patches/ui/HomeSkeletonHelper$3$2;-><init>(Lapp/patches/ui/HomeSkeletonHelper$3;)V

    .line 827
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 835
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 836
    return-void

    .line 799
    :cond_2
    :goto_0
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_3

    .line 800
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 801
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 803
    :cond_3
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 804
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 805
    return-void
.end method
