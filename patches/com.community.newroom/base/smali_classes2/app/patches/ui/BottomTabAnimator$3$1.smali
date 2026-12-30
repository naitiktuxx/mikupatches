.class Lapp/patches/ui/BottomTabAnimator$3$1;
.super Ljava/lang/Object;
.source "BottomTabAnimator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/BottomTabAnimator$3;->onFragmentViewCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/BottomTabAnimator$3;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lapp/patches/ui/BottomTabAnimator$3;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 290
    iput-object p1, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iput-object p2, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 293
    const/4 v0, 0x0

    invoke-static {v0}, Lapp/patches/ui/BottomTabAnimator;->access$1002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 294
    invoke-static {v0}, Lapp/patches/ui/BottomTabAnimator;->access$1102(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 295
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget v0, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$gen:I

    invoke-static {}, Lapp/patches/ui/BottomTabAnimator;->access$000()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 296
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget-object v0, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$newFrag:Landroidx/fragment/app/Fragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 297
    :cond_1
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget v1, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$gen:I

    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget-object v2, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$fm:Landroidx/fragment/app/FragmentManager;

    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget-object v3, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$act:Landroidx/fragment/app/FragmentActivity;

    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget-object v4, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$oldFrag:Landroidx/fragment/app/Fragment;

    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget-object v5, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$oldView:Landroid/view/View;

    iget-object v6, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->val$v:Landroid/view/View;

    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget v7, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$inShift:F

    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$3$1;->this$0:Lapp/patches/ui/BottomTabAnimator$3;

    iget v8, v0, Lapp/patches/ui/BottomTabAnimator$3;->val$outShift:F

    invoke-static/range {v1 .. v8}, Lapp/patches/ui/BottomTabAnimator;->access$1200(ILandroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;FF)V

    .line 298
    return-void
.end method
