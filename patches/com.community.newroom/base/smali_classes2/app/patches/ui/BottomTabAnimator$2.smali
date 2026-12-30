.class Lapp/patches/ui/BottomTabAnimator$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BottomTabAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/BottomTabAnimator;->startFadeThrough(ILandroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$fm:Landroidx/fragment/app/FragmentManager;

.field final synthetic val$gen:I

.field final synthetic val$newView:Landroid/view/View;

.field final synthetic val$oldFrag:Landroidx/fragment/app/Fragment;

.field final synthetic val$oldView:Landroid/view/View;


# direct methods
.method constructor <init>(ILandroid/view/View;Landroid/view/View;Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 174
    iput p1, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$gen:I

    iput-object p2, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$oldView:Landroid/view/View;

    iput-object p3, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$newView:Landroid/view/View;

    iput-object p4, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$fm:Landroidx/fragment/app/FragmentManager;

    iput-object p5, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$act:Landroidx/fragment/app/FragmentActivity;

    iput-object p6, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$oldFrag:Landroidx/fragment/app/Fragment;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 177
    iget p1, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$gen:I

    invoke-static {}, Lapp/patches/ui/BottomTabAnimator;->access$000()I

    move-result v0

    if-eq p1, v0, :cond_0

    return-void

    .line 178
    :cond_0
    const/4 p1, 0x0

    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$302(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 179
    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$402(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 180
    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$502(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 181
    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 182
    iget-object p1, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$oldView:Landroid/view/View;

    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$700(Landroid/view/View;)V

    .line 183
    iget-object p1, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$newView:Landroid/view/View;

    invoke-static {p1}, Lapp/patches/ui/BottomTabAnimator;->access$700(Landroid/view/View;)V

    .line 184
    iget-object p1, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$fm:Landroidx/fragment/app/FragmentManager;

    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$act:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lapp/patches/ui/BottomTabAnimator$2;->val$oldFrag:Landroidx/fragment/app/Fragment;

    invoke-static {p1, v0, v1}, Lapp/patches/ui/BottomTabAnimator;->access$800(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V

    .line 185
    return-void
.end method
