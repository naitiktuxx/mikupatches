.class Lapp/patches/ui/HomeSkeletonHelper$1$1;
.super Ljava/lang/Object;
.source "HomeSkeletonHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/HomeSkeletonHelper$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/HomeSkeletonHelper$1;


# direct methods
.method constructor <init>(Lapp/patches/ui/HomeSkeletonHelper$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 622
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$1$1;->this$0:Lapp/patches/ui/HomeSkeletonHelper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 625
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1$1;->this$0:Lapp/patches/ui/HomeSkeletonHelper$1;

    iget-object v0, v0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    .line 626
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$1$1;->this$0:Lapp/patches/ui/HomeSkeletonHelper$1;

    iget-object v0, v0, Lapp/patches/ui/HomeSkeletonHelper$1;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setTranslationY(F)V

    .line 627
    return-void
.end method
