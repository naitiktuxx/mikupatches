.class Lapp/patches/ui/HomeSkeletonHelper$5;
.super Ljava/lang/Object;
.source "HomeSkeletonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/HomeSkeletonHelper;->syncEpisodeFragmentSkeletonState(Landroid/view/View;Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$epSkel:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1494
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$5;->val$epSkel:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1497
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$5;->val$epSkel:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 1498
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$5;->val$epSkel:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1499
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$5;->val$epSkel:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1500
    return-void
.end method
