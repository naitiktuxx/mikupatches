.class Lapp/patches/ui/BottomTabAnimator$3;
.super Landroidx/fragment/app/FragmentManager$k;
.source "BottomTabAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/BottomTabAnimator;->switchTab(Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$fm:Landroidx/fragment/app/FragmentManager;

.field final synthetic val$gen:I

.field final synthetic val$inShift:F

.field final synthetic val$newFrag:Landroidx/fragment/app/Fragment;

.field final synthetic val$oldFrag:Landroidx/fragment/app/Fragment;

.field final synthetic val$oldView:Landroid/view/View;

.field final synthetic val$outShift:F


# direct methods
.method constructor <init>(ILandroidx/fragment/app/Fragment;Landroidx/fragment/app/FragmentActivity;Landroid/view/View;Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;FF)V
    .locals 0

    .line 265
    iput p1, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$gen:I

    iput-object p2, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$newFrag:Landroidx/fragment/app/Fragment;

    iput-object p3, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$act:Landroidx/fragment/app/FragmentActivity;

    iput-object p4, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$oldView:Landroid/view/View;

    iput-object p5, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$fm:Landroidx/fragment/app/FragmentManager;

    iput-object p6, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$oldFrag:Landroidx/fragment/app/Fragment;

    iput p7, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$inShift:F

    iput p8, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$outShift:F

    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$k;-><init>()V

    return-void
.end method


# virtual methods
.method public onFragmentViewCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 272
    iget p4, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$gen:I

    invoke-static {}, Lapp/patches/ui/BottomTabAnimator;->access$000()I

    move-result v0

    if-ne p4, v0, :cond_3

    iget-object p4, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$newFrag:Landroidx/fragment/app/Fragment;

    if-eq p2, p4, :cond_0

    goto :goto_1

    .line 273
    :cond_0
    invoke-static {p1, p0}, Lapp/patches/ui/BottomTabAnimator;->access$900(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentManager$k;)V

    .line 274
    iget-object p1, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$act:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$act:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_2

    if-nez p3, :cond_1

    goto :goto_0

    .line 284
    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 285
    invoke-virtual {p3}, Landroid/view/View;->bringToFront()V

    .line 286
    const/4 p1, 0x0

    invoke-virtual {p3, p1}, Landroid/view/View;->setAlpha(F)V

    .line 287
    iget p1, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$inShift:F

    invoke-virtual {p3, p1}, Landroid/view/View;->setTranslationX(F)V

    .line 288
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$502(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 290
    new-instance p1, Lapp/patches/ui/BottomTabAnimator$3$1;

    invoke-direct {p1, p0, p3}, Lapp/patches/ui/BottomTabAnimator$3$1;-><init>(Lapp/patches/ui/BottomTabAnimator$3;Landroid/view/View;)V

    .line 300
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p2}, Lapp/patches/ui/BottomTabAnimator;->access$1002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 301
    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$1102(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 302
    invoke-virtual {p3, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 303
    return-void

    .line 275
    :cond_2
    :goto_0
    const/4 p1, 0x0

    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 276
    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$402(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 277
    iget-object p1, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$oldView:Landroid/view/View;

    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$700(Landroid/view/View;)V

    .line 278
    invoke-static {p3}, Lapp/patches/ui/BottomTabAnimator;->access$700(Landroid/view/View;)V

    .line 279
    iget-object p1, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$fm:Landroidx/fragment/app/FragmentManager;

    iget-object p2, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$act:Landroidx/fragment/app/FragmentActivity;

    iget-object p3, p0, Lapp/patches/ui/BottomTabAnimator$3;->val$oldFrag:Landroidx/fragment/app/Fragment;

    invoke-static {p1, p2, p3}, Lapp/patches/ui/BottomTabAnimator;->access$800(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V

    .line 280
    return-void

    .line 272
    :cond_3
    :goto_1
    return-void
.end method
