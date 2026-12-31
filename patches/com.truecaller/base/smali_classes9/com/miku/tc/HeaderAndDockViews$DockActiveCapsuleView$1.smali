.class Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView$1;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->setActiveTab(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;


# direct methods
.method constructor <init>(Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView$1;->this$0:Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView$1;->this$0:Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->-$$Nest$fputpos(Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;F)V

    .line 390
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView$1;->this$0:Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

    invoke-virtual {p1}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->invalidate()V

    .line 391
    return-void
.end method
