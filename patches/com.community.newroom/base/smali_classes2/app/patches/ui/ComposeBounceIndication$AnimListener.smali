.class final Lapp/patches/ui/ComposeBounceIndication$AnimListener;
.super Ljava/lang/Object;
.source "ComposeBounceIndication.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/ComposeBounceIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AnimListener"
.end annotation


# instance fields
.field final synthetic node:Lapp/patches/ui/ComposeBounceIndication$Node;


# direct methods
.method constructor <init>(Lapp/patches/ui/ComposeBounceIndication$Node;)V
    .locals 0

    iput-object p1, p0, Lapp/patches/ui/ComposeBounceIndication$AnimListener;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$AnimListener;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    iput p1, v0, Lapp/patches/ui/ComposeBounceIndication$Node;->scale:F

    invoke-static {v0}, Landroidx/compose/ui/node/o;->a(Landroidx/compose/ui/node/n;)V

    return-void
.end method
