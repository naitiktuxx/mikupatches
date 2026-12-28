.class Lapp/patches/ui/HomeSkeletonHelper$3$1;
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

    .line 813
    iput-object p1, p0, Lapp/patches/ui/HomeSkeletonHelper$3$1;->this$0:Lapp/patches/ui/HomeSkeletonHelper$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 816
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3$1;->this$0:Lapp/patches/ui/HomeSkeletonHelper$3;

    iget-object v0, v0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 817
    iget-object v0, p0, Lapp/patches/ui/HomeSkeletonHelper$3$1;->this$0:Lapp/patches/ui/HomeSkeletonHelper$3;

    iget-object v0, v0, Lapp/patches/ui/HomeSkeletonHelper$3;->val$animateTarget:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 818
    return-void
.end method
