.class public final Lapp/patches/ui/ComposeBounceIndication$Node;
.super Landroidx/compose/ui/f$c;
.source "ComposeBounceIndication.java"

# interfaces
.implements Landroidx/compose/ui/node/n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/ComposeBounceIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Node"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final interactionSource:Lp/g;

.field public pressCount:I

.field public scale:F


# direct methods
.method public constructor <init>(Lp/g;)V
    .locals 1

    invoke-direct {p0}, Landroidx/compose/ui/f$c;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->scale:F

    iput-object p1, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->interactionSource:Lp/g;

    return-void
.end method

.method public static synthetic accessSource(Lapp/patches/ui/ComposeBounceIndication$Node;)Lp/g;
    .locals 0

    iget-object p0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->interactionSource:Lp/g;

    return-object p0
.end method


# virtual methods
.method public n(Lz/c;)V
    .locals 5

    iget v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->scale:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3b03126f    # 0.002f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    invoke-interface {p1}, Lz/c;->Y0()V

    return-void

    :cond_0
    invoke-interface {p1}, Lz/g;->O0()J

    move-result-wide v1

    invoke-interface {p1}, Lz/g;->H0()Lz/d;

    move-result-object v3

    invoke-interface {v3}, Lz/d;->e()Landroidx/compose/ui/graphics/m1;

    move-result-object v4

    invoke-interface {v4}, Landroidx/compose/ui/graphics/m1;->n()V

    :try_start_0
    invoke-interface {v3}, Lz/d;->c()Lz/j;

    move-result-object v3

    invoke-interface {v3, v0, v0, v1, v2}, Lz/j;->e(FFJ)V

    invoke-interface {p1}, Lz/c;->Y0()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v4}, Landroidx/compose/ui/graphics/m1;->j()V

    return-void

    :catchall_0
    move-exception v0

    invoke-interface {v4}, Landroidx/compose/ui/graphics/m1;->j()V

    throw v0
.end method

.method public n1()V
    .locals 6

    invoke-virtual {p0}, Landroidx/compose/ui/f$c;->d1()Lkotlinx/coroutines/n0;

    move-result-object v0

    new-instance v3, Lapp/patches/ui/ComposeBounceIndication$CollectTask;

    const/4 v1, 0x0

    invoke-direct {v3, p0, v1}, Lapp/patches/ui/ComposeBounceIndication$CollectTask;-><init>(Lapp/patches/ui/ComposeBounceIndication$Node;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/i;->d(Lkotlinx/coroutines/n0;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/t1;

    return-void
.end method

.method public o1()V
    .locals 1

    iget-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->anim:Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method

.method public pressDown()V
    .locals 3

    iget-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->scale:F

    aput v2, v0, v1

    const/4 v1, 0x1

    const v2, 0x3f6147ae    # 0.88f

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Lapp/patches/ui/ComposeBounceIndication$AnimListener;

    invoke-direct {v1, p0}, Lapp/patches/ui/ComposeBounceIndication$AnimListener;-><init>(Lapp/patches/ui/ComposeBounceIndication$Node;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iput-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public releaseUp()V
    .locals 4

    iget-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    iget v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->scale:F

    const v1, 0x3f75c28f    # 0.96f

    cmpl-float v1, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-lez v1, :cond_1

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v3, 0x0

    aput v0, v1, v3

    const/4 v0, 0x1

    const v3, 0x3f6147ae    # 0.88f

    aput v3, v1, v0

    const/4 v0, 0x2

    aput v2, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0xbe

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    const v2, 0x3fe66666    # 1.8f

    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v3, 0x0

    aput v0, v1, v3

    const/4 v0, 0x1

    aput v2, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0xaa

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    const v2, 0x400ccccd    # 2.2f

    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    :goto_0
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Lapp/patches/ui/ComposeBounceIndication$AnimListener;

    invoke-direct {v1, p0}, Lapp/patches/ui/ComposeBounceIndication$AnimListener;-><init>(Lapp/patches/ui/ComposeBounceIndication$Node;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iput-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$Node;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public synthetic w0()V
    .locals 0

    invoke-static {p0}, Landroidx/compose/ui/node/m;->a(Landroidx/compose/ui/node/n;)V

    return-void
.end method
