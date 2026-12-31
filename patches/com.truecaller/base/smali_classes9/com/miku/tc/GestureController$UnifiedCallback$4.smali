.class Lcom/miku/tc/GestureController$UnifiedCallback$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "GestureController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GestureController$UnifiedCallback;->startMomentumOvershoot(Landroid/view/ViewGroup;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

.field final synthetic val$anim:Landroid/animation/ValueAnimator;

.field final synthetic val$rv:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;Landroid/animation/ValueAnimator;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 242
    iput-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    iput-object p2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->val$rv:Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->val$anim:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 252
    iget-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-static {p1}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$fgetspringAnim(Lcom/miku/tc/GestureController$UnifiedCallback;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->val$anim:Landroid/animation/ValueAnimator;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$fputspringAnim(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/animation/ValueAnimator;)V

    .line 253
    :cond_0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 245
    iget-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->val$rv:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 246
    iget-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-static {p1}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$fgetspringAnim(Lcom/miku/tc/GestureController$UnifiedCallback;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->val$anim:Landroid/animation/ValueAnimator;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$4;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->-$$Nest$fputspringAnim(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/animation/ValueAnimator;)V

    .line 247
    :cond_0
    const/4 p1, 0x0

    sput-boolean p1, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 248
    return-void
.end method
