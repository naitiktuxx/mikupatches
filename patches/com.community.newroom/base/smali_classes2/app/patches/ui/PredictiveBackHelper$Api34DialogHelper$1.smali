.class Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;
.super Ljava/lang/Object;
.source "PredictiveBackHelper.java"

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;->register(Landroid/app/Dialog;Landroid/view/View;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$decor:Landroid/view/View;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/app/Dialog;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 433
    iput-object p1, p0, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;->val$decor:Landroid/view/View;

    iput-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackCancelled()V
    .registers 3

    .line 458
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;->val$decor:Landroid/view/View;

    # invokes: Lapp/patches/ui/PredictiveBackHelper;->getDialogContentTarget(Landroid/view/View;)Landroid/view/View;
    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->access$000(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 459
    if-eqz v0, :cond_c

    .line 460
    const/4 v1, 0x1

    # invokes: Lapp/patches/ui/PredictiveBackHelper;->resetViewPreview(Landroid/view/View;Z)V
    invoke-static {v0, v1}, Lapp/patches/ui/PredictiveBackHelper;->access$200(Landroid/view/View;Z)V

    .line 462
    :cond_c
    return-void
.end method

.method public onBackInvoked()V
    .registers 3

    .line 466
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;->val$decor:Landroid/view/View;

    # invokes: Lapp/patches/ui/PredictiveBackHelper;->getDialogContentTarget(Landroid/view/View;)Landroid/view/View;
    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->access$000(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 467
    if-eqz v0, :cond_c

    .line 468
    const/4 v1, 0x0

    # invokes: Lapp/patches/ui/PredictiveBackHelper;->resetViewPreview(Landroid/view/View;Z)V
    invoke-static {v0, v1}, Lapp/patches/ui/PredictiveBackHelper;->access$200(Landroid/view/View;Z)V

    .line 470
    :cond_c
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->onBackPressed()V

    .line 471
    return-void
.end method

.method public onBackProgressed(Landroid/window/BackEvent;)V
    .registers 3

    .line 450
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;->val$decor:Landroid/view/View;

    # invokes: Lapp/patches/ui/PredictiveBackHelper;->getDialogContentTarget(Landroid/view/View;)Landroid/view/View;
    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->access$000(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 451
    if-eqz v0, :cond_f

    .line 452
    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result p1

    # invokes: Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;->applyDialogProgress(Landroid/view/View;F)V
    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;->access$100(Landroid/view/View;F)V

    .line 454
    :cond_f
    return-void
.end method

.method public onBackStarted(Landroid/window/BackEvent;)V
    .registers 7

    .line 436
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper$1;->val$decor:Landroid/view/View;

    # invokes: Lapp/patches/ui/PredictiveBackHelper;->getDialogContentTarget(Landroid/view/View;)Landroid/view/View;
    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->access$000(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 437
    if-nez v0, :cond_9

    return-void

    .line 438
    :cond_9
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 439
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 440
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 441
    const/4 v3, 0x0

    cmpl-float v4, v1, v3

    if-lez v4, :cond_2d

    cmpl-float v3, v2, v3

    if-lez v3, :cond_2d

    .line 442
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 443
    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/view/View;->setPivotY(F)V

    .line 445
    :cond_2d
    invoke-virtual {p1}, Landroid/window/BackEvent;->getProgress()F

    move-result p1

    # invokes: Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;->applyDialogProgress(Landroid/view/View;F)V
    invoke-static {v0, p1}, Lapp/patches/ui/PredictiveBackHelper$Api34DialogHelper;->access$100(Landroid/view/View;F)V

    .line 446
    return-void
.end method
