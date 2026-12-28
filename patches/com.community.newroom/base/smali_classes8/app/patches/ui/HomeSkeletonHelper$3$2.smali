.class Lapp/patches/ui/HomeSkeletonHelper$3$2;
.super Ljava/lang/Object;
.source "HomeSkeletonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/HomeSkeletonHelper$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/HomeSkeletonHelper$3;


# direct methods
.method constructor <init>(Lapp/patches/ui/HomeSkeletonHelper$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 827
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$3$2;->this$0:Lapp/patches/ui/HomeSkeletonHelper$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 830
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3$2;->this$0:Lapp/patches/ui/HomeSkeletonHelper$3;

    iget-object v0, v0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 831
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3$2;->this$0:Lapp/patches/ui/HomeSkeletonHelper$3;

    iget-object v0, v0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 832
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3$2;->this$0:Lapp/patches/ui/HomeSkeletonHelper$3;

    iget-object v0, v0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$flStateView:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 833
    return-void
.end method
