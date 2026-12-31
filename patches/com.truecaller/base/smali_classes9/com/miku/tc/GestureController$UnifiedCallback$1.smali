.class Lcom/miku/tc/GestureController$UnifiedCallback$1;
.super Ljava/lang/Object;
.source "GestureController.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GestureController$UnifiedCallback;->startSpringBack(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

.field final synthetic val$rv:Landroid/view/ViewGroup;

.field final synthetic val$startTy:F


# direct methods
.method constructor <init>(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;F)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 199
    iput-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$1;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    iput-object p2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$1;->val$rv:Landroid/view/ViewGroup;

    iput p3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$1;->val$startTy:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    .line 202
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 204
    float-to-double v0, p1

    const-wide v2, 0x401199999999999aL    # 4.4

    mul-double/2addr v2, v0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double/2addr v2, v4

    const-wide v6, -0x3fe8cccccccccccdL    # -5.8

    mul-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    mul-double/2addr v2, v0

    mul-float/2addr p1, p1

    float-to-double v0, p1

    sub-double/2addr v4, v0

    mul-double/2addr v2, v4

    double-to-float p1, v2

    .line 205
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$1;->val$rv:Landroid/view/ViewGroup;

    iget v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$1;->val$startTy:F

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 206
    return-void
.end method
