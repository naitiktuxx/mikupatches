.class Lapp/patches/ui/MikuSwitchView$1;
.super Ljava/lang/Object;
.source "MikuSwitchView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/MikuSwitchView;


# direct methods
.method constructor <init>(Lapp/patches/ui/MikuSwitchView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lapp/patches/ui/MikuSwitchView$1;->this$0:Lapp/patches/ui/MikuSwitchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 93
    iget-object v0, p0, Lapp/patches/ui/MikuSwitchView$1;->this$0:Lapp/patches/ui/MikuSwitchView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lapp/patches/ui/MikuSwitchView;->access$002(Lapp/patches/ui/MikuSwitchView;F)F

    .line 94
    iget-object p1, p0, Lapp/patches/ui/MikuSwitchView$1;->this$0:Lapp/patches/ui/MikuSwitchView;

    invoke-virtual {p1}, Lapp/patches/ui/MikuSwitchView;->invalidate()V

    .line 95
    return-void
.end method
