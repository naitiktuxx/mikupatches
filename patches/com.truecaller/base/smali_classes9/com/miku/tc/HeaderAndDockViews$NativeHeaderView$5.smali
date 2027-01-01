.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->switchCallsFilter(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

.field final synthetic val$thumbShift:I


# direct methods
.method constructor <init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;I)V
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

    .line 203
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    iput p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->val$thumbShift:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 206
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputpillProgress(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;F)V

    .line 207
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterThumb(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetpillProgress(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)F

    move-result v0

    iget v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->val$thumbShift:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 208
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetallLabel(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetpillProgress(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)F

    move-result v0

    const v1, -0xb0b0c

    const v2, -0x2f2f2c

    invoke-static {v1, v2, v0}, Lcom/miku/tc/HeaderAndDockViews;->-$$Nest$smblendColor(IIF)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetmissedLabel(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$5;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetpillProgress(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)F

    move-result v0

    invoke-static {v2, v1, v0}, Lcom/miku/tc/HeaderAndDockViews;->-$$Nest$smblendColor(IIF)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 210
    return-void
.end method
