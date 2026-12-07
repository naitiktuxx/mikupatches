.class Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView$1;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;


# direct methods
.method constructor <init>(Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1217
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView$1;->this$0:Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1220
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView$1;->this$0:Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->access$1002(Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;F)F

    .line 1221
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView$1;->this$0:Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;

    invoke-virtual {p1}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->invalidate()V

    .line 1222
    return-void
.end method
