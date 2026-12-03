.class Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$1;
.super Ljava/lang/Object;
.source "JioPlayerUiV2Helper.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->playPulse()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;


# direct methods
.method constructor <init>(Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$1;->this$0:Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 97
    iget-object v0, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$1;->this$0:Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->access$102(Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;F)F

    .line 98
    iget-object p1, p0, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable$1;->this$0:Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;

    invoke-virtual {p1}, Lapp/patches/ui/JioPlayerUiV2Helper$SkipArrowDrawable;->invalidateSelf()V

    .line 99
    return-void
.end method
