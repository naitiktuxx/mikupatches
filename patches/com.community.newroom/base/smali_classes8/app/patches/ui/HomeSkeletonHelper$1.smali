.class Lapp/patches/ui/HomeSkeletonHelper$1;
.super Ljava/lang/Object;
.source "HomeSkeletonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/HomeSkeletonHelper;->revealSubTabContent(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$loadingBg:Landroid/view/View;

.field final synthetic val$rv:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 607
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$loadingBg:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 610
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$loadingBg:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 617
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 618
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 619
    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$sfgetEASE_OUT()Landroid/view/animation/Interpolator;

    move-result-object v4

    .line 620
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 621
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v4, Lapp/patches/ui/HomeSkeletonHelper$1$1;

    invoke-direct {v4, p0}, Lapp/patches/ui/HomeSkeletonHelper$1$1;-><init>(Lapp/patches/ui/HomeSkeletonHelper$1;)V

    .line 622
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 629
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 630
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$loadingBg:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 631
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 632
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->-$$Nest$sfgetEASE_OUT()Landroid/view/animation/Interpolator;

    move-result-object v1

    .line 633
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 634
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/HomeSkeletonHelper$1$2;

    invoke-direct {v1, p0}, Lapp/patches/ui/HomeSkeletonHelper$1$2;-><init>(Lapp/patches/ui/HomeSkeletonHelper$1;)V

    .line 635
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 643
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 644
    return-void

    .line 611
    :cond_1
    :goto_0
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    .line 612
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setTranslationY(F)V

    .line 613
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$loadingBg:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 614
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$loadingBg:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 615
    return-void
.end method
