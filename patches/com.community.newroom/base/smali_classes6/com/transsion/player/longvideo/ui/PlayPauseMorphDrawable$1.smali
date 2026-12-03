.class Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable$1;
.super Ljava/lang/Object;
.source "PlayPauseMorphDrawable.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->setPlaying(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;


# direct methods
.method constructor <init>(Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable$1;->this$0:Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable$1;->this$0:Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->access$002(Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;F)F

    .line 70
    iget-object p1, p0, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable$1;->this$0:Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;

    invoke-virtual {p1}, Lcom/transsion/player/longvideo/ui/PlayPauseMorphDrawable;->invalidateSelf()V

    .line 71
    return-void
.end method
