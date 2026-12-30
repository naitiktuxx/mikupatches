.class Lapp/patches/ui/BottomTabAnimator$1;
.super Ljava/lang/Object;
.source "BottomTabAnimator.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/BottomTabAnimator;->startFadeThrough(ILandroidx/fragment/app/FragmentManager;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gen:I

.field final synthetic val$inShift:F

.field final synthetic val$newView:Landroid/view/View;

.field final synthetic val$oldView:Landroid/view/View;

.field final synthetic val$outShift:F


# direct methods
.method constructor <init>(ILandroid/view/View;FLandroid/view/View;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    iput p1, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$gen:I

    iput-object p2, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$oldView:Landroid/view/View;

    iput p3, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$outShift:F

    iput-object p4, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$newView:Landroid/view/View;

    iput p5, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$inShift:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 154
    iget v0, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$gen:I

    invoke-static {}, Lapp/patches/ui/BottomTabAnimator;->access$000()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 155
    :cond_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 157
    const v0, 0x3eb33333    # 0.35f

    cmpg-float v1, p1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gtz v1, :cond_1

    .line 158
    invoke-static {}, Lapp/patches/ui/BottomTabAnimator;->access$100()Landroid/view/animation/Interpolator;

    move-result-object v1

    div-float v0, p1, v0

    invoke-interface {v1, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    .line 159
    iget-object v1, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$oldView:Landroid/view/View;

    sub-float v3, v2, v0

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 160
    iget-object v1, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$oldView:Landroid/view/View;

    iget v3, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$outShift:F

    mul-float/2addr v3, v0

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_0

    .line 161
    :cond_1
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$oldView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 162
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$oldView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 163
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$oldView:Landroid/view/View;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 164
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$oldView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_1

    .line 161
    :cond_2
    :goto_0
    nop

    .line 167
    :goto_1
    const v0, 0x3e99999a    # 0.3f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_3

    .line 168
    invoke-static {}, Lapp/patches/ui/BottomTabAnimator;->access$200()Landroid/view/animation/Interpolator;

    move-result-object v1

    sub-float/2addr p1, v0

    const v0, 0x3f333333    # 0.7f

    div-float/2addr p1, v0

    invoke-interface {v1, p1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result p1

    .line 169
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$newView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 170
    iget-object v0, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$newView:Landroid/view/View;

    iget v1, p0, Lapp/patches/ui/BottomTabAnimator$1;->val$inShift:F

    sub-float/2addr v2, p1

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 172
    :cond_3
    return-void
.end method
