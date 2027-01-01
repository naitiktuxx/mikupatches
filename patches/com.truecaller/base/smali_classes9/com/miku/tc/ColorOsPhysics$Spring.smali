.class final Lcom/miku/tc/ColorOsPhysics$Spring;
.super Ljava/lang/Object;
.source "ColorOsPhysics.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/ColorOsPhysics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Spring"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/ColorOsPhysics$Spring$Out;
    }
.end annotation


# instance fields
.field private c:F

.field private k:F

.field private last:J

.field minVisible:F

.field private final out:Lcom/miku/tc/ColorOsPhysics$Spring$Out;

.field private running:Z

.field private target:F

.field v:F

.field x:F


# direct methods
.method constructor <init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V
    .locals 0

    .line 537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 538
    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->target:F

    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    .line 539
    iput p4, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->minVisible:F

    .line 540
    invoke-virtual {p0, p2, p3}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 541
    iput-object p5, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->out:Lcom/miku/tc/ColorOsPhysics$Spring$Out;

    .line 542
    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 5

    .line 570
    iget-wide v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->last:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const v0, 0x3c888889

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->last:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    const v1, 0x3d03126f    # 0.032f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 571
    :goto_0
    iput-wide p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->last:J

    .line 572
    :goto_1
    const/4 p1, 0x0

    cmpl-float p2, v0, p1

    if-lez p2, :cond_1

    .line 573
    const p1, 0x3b83126f    # 0.004f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 574
    iget v1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    iget v2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->k:F

    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->target:F

    iget v4, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->c:F

    iget v4, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    iput v1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 575
    iget v1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    iget v2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    iput v1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    .line 572
    sub-float/2addr v0, p1

    goto :goto_1

    .line 577
    :cond_1
    iget p2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->target:F

    iget v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->minVisible:F

    cmpg-float p2, p2, v0

    if-gez p2, :cond_2

    iget p2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->minVisible:F

    const/high16 v1, 0x427a0000    # 62.5f

    mul-float/2addr v0, v1

    cmpg-float p2, p2, v0

    if-gez p2, :cond_2

    .line 578
    iget p2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->target:F

    iput p2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    .line 579
    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 580
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->running:Z

    goto :goto_2

    .line 582
    :cond_2
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 584
    :goto_2
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->out:Lcom/miku/tc/ColorOsPhysics$Spring$Out;

    iget p2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    invoke-interface {p1, p2}, Lcom/miku/tc/ColorOsPhysics$Spring$Out;->set(F)V

    .line 585
    return-void
.end method

.method snap(F)V
    .locals 1

    .line 554
    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->target:F

    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    .line 555
    const/4 v0, 0x0

    iput v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 556
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->running:Z

    .line 557
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->out:Lcom/miku/tc/ColorOsPhysics$Spring$Out;

    invoke-interface {v0, p1}, Lcom/miku/tc/ColorOsPhysics$Spring$Out;->set(F)V

    .line 558
    return-void
.end method

.method to(F)V
    .locals 2

    .line 561
    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->target:F

    .line 562
    iget-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->running:Z

    if-nez p1, :cond_0

    .line 563
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->running:Z

    .line 564
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->last:J

    .line 565
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 567
    :cond_0
    return-void
.end method

.method tune(FF)V
    .locals 2

    .line 545
    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->k:F

    .line 546
    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p2, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/miku/tc/ColorOsPhysics$Spring;->c:F

    .line 547
    return-void
.end method

.method tuneResponseBounce(FF)V
    .locals 0

    .line 550
    invoke-static {p1}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result p1

    invoke-static {p2}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 551
    return-void
.end method
