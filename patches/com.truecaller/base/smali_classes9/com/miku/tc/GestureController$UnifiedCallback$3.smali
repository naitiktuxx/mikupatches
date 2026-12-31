.class Lcom/miku/tc/GestureController$UnifiedCallback$3;
.super Ljava/lang/Object;
.source "GestureController.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

.field final synthetic val$amp:F

.field final synthetic val$dir:F

.field final synthetic val$rv:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 234
    iput-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$3;->this$0:Lcom/miku/tc/GestureController$UnifiedCallback;

    iput-object p2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$3;->val$rv:Landroid/view/ViewGroup;

    iput p3, p0, Lcom/miku/tc/GestureController$UnifiedCallback$3;->val$dir:F

    iput p4, p0, Lcom/miku/tc/GestureController$UnifiedCallback$3;->val$amp:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    .line 237
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 238
    float-to-double v0, p1

    const-wide v2, 0x3fe0a3d70a3d70a4L    # 0.52

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v4, -0x3ff8000000000000L    # -3.0

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    mul-double/2addr v2, v0

    mul-float/2addr p1, p1

    float-to-double v0, p1

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v0

    mul-double/2addr v2, v4

    double-to-float p1, v2

    .line 239
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback$3;->val$rv:Landroid/view/ViewGroup;

    iget v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback$3;->val$dir:F

    iget v2, p0, Lcom/miku/tc/GestureController$UnifiedCallback$3;->val$amp:F

    mul-float/2addr v1, v2

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 240
    return-void
.end method
