.class Lcom/miku/tc/ModernUiHelper$3;
.super Ljava/lang/Object;
.source "ModernUiHelper.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/ModernUiHelper;->setup(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;


# direct methods
.method constructor <init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 440
    iput-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 443
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 444
    if-nez p1, :cond_0

    .line 445
    iget-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 446
    iget-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const p2, 0x3f68f5c3    # 0.91f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x6e

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Lcom/miku/tc/UiTheme;->EASE_OUT:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 447
    :cond_0
    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    .line 448
    :cond_1
    iget-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 449
    iget-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x104

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Lcom/miku/tc/UiTheme;->EASE_OUT:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 451
    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
