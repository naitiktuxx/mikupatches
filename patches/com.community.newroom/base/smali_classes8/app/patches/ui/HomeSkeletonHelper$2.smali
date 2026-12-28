.class Lapp/patches/ui/HomeSkeletonHelper$2;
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
.field final synthetic val$flStateView:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 768
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$2;->val$flStateView:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 771
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$2;->val$flStateView:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 772
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$2;->val$flStateView:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 773
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$2;->val$flStateView:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 774
    return-void
.end method
