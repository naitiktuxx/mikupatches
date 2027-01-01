.class final Lcom/miku/tc/ColorOsPhysics$TouchMotionController;
.super Ljava/lang/Object;
.source "ColorOsPhysics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/ColorOsPhysics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TouchMotionController"
.end annotation


# instance fields
.field private final anchorBiasX:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final anchorBiasY:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final ctx:Landroid/content/Context;

.field private handUpBaseResponse:F

.field private lastH:I

.field private lastW:I

.field private maxDeformPx:F

.field private maxStretchPx:F

.field private final press:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private startRawX:F

.field private startRawY:F

.field private final sx:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final sy:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final target:Landroid/view/View;

.field private final tx:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final ty:Lcom/miku/tc/ColorOsPhysics$Spring;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 9

    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 372
    iput-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ctx:Landroid/content/Context;

    .line 373
    iput-object p2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->target:Landroid/view/View;

    .line 374
    const p2, 0x3e19999a    # 0.15f

    invoke-static {p2}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v2

    .line 375
    invoke-static {p2}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v3

    .line 376
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$0;

    invoke-direct {v5, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$0;-><init>(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 377
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$1;

    invoke-direct {v5, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$1;-><init>(Ljava/lang/Runnable;)V

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 378
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$2;

    invoke-direct {v5, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$2;-><init>(Ljava/lang/Runnable;)V

    const/high16 v1, 0x3f800000    # 1.0f

    const v4, 0x3a03126f    # 5.0E-4f

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 379
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$3;

    invoke-direct {v5, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$3;-><init>(Ljava/lang/Runnable;)V

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 380
    new-instance v3, Lcom/miku/tc/ColorOsPhysics$Spring;

    const/high16 p2, 0x3e800000    # 0.25f

    invoke-static {p2}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v5

    const/4 p2, 0x0

    invoke-static {p2}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v6

    new-instance v8, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$4;

    invoke-direct {v8, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$4;-><init>(Ljava/lang/Runnable;)V

    const/high16 v4, 0x3f800000    # 1.0f

    const v7, 0x3a83126f    # 0.001f

    invoke-direct/range {v3 .. v8}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 382
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$5;

    invoke-direct {v5, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$5;-><init>(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3a83126f    # 0.001f

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasX:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 383
    new-instance v0, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$6;

    invoke-direct {v5, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$6;-><init>(Ljava/lang/Runnable;)V

    invoke-direct/range {v0 .. v5}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasY:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 384
    const/high16 p2, 0x41e00000    # 28.0f

    invoke-static {p1, p2}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smdpToPx(Landroid/content/Context;F)F

    move-result p2

    iput p2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxStretchPx:F

    .line 385
    const/high16 p2, 0x43160000    # 150.0f

    invoke-static {p1, p2}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smdpToPx(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxDeformPx:F

    .line 386
    const p1, 0x3ed70a3d    # 0.42f

    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->handUpBaseResponse:F

    .line 387
    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;F)V
    .locals 0

    .line 376
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$1(Ljava/lang/Runnable;F)V
    .locals 0

    .line 377
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$2(Ljava/lang/Runnable;F)V
    .locals 0

    .line 378
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$3(Ljava/lang/Runnable;F)V
    .locals 0

    .line 379
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$4(Ljava/lang/Runnable;F)V
    .locals 0

    .line 380
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$5(Ljava/lang/Runnable;F)V
    .locals 0

    .line 382
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$6(Ljava/lang/Runnable;F)V
    .locals 0

    .line 383
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private refreshSizeParams()V
    .locals 4

    .line 390
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->target:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 391
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->target:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 392
    if-lez v0, :cond_1

    if-lez v1, :cond_1

    iget v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->lastW:I

    if-ne v0, v2, :cond_0

    iget v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->lastH:I

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 393
    :cond_0
    iput v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->lastW:I

    .line 394
    iput v1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->lastH:I

    .line 395
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v2, v3}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smdpToPx(Landroid/content/Context;F)F

    move-result v2

    iput v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxStretchPx:F

    .line 396
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ctx:Landroid/content/Context;

    const/high16 v3, 0x43160000    # 150.0f

    invoke-static {v2, v3}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smdpToPx(Landroid/content/Context;F)F

    move-result v2

    iput v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxDeformPx:F

    .line 397
    int-to-float v0, v0

    int-to-float v1, v1

    mul-float/2addr v0, v1

    .line 398
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ctx:Landroid/content/Context;

    const/high16 v2, 0x42600000    # 56.0f

    invoke-static {v1, v2}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smdpToPx(Landroid/content/Context;F)F

    move-result v1

    .line 399
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ctx:Landroid/content/Context;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v2, v3}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smdpToPx(Landroid/content/Context;F)F

    move-result v2

    .line 400
    mul-float/2addr v1, v1

    .line 401
    mul-float/2addr v2, v2

    .line 402
    sub-float/2addr v0, v1

    sub-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smclamp(FFF)F

    move-result v0

    .line 403
    invoke-static {}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$sfgetHANDUP_AREA_BEZIER()Landroid/view/animation/PathInterpolator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v0

    .line 404
    const v1, 0x3cf5c290    # 0.030000001f

    mul-float/2addr v0, v1

    const v1, 0x3ed70a3d    # 0.42f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->handUpBaseResponse:F

    .line 405
    return-void

    .line 392
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method applyTo(Landroid/view/View;FFF)V
    .locals 7

    .line 514
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 515
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 518
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotX(F)V

    .line 519
    mul-float/2addr v2, v3

    invoke-virtual {p1, v2}, Landroid/view/View;->setPivotY(F)V

    .line 520
    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v4, v4, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    sub-float/2addr v4, v1

    .line 521
    iget-object v5, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v5, v5, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    sub-float/2addr v5, v1

    .line 522
    iget-object v6, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasX:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v6, v6, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    neg-float v6, v6

    mul-float/2addr v6, v0

    mul-float/2addr v6, v4

    .line 523
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasY:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v0, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    neg-float v0, v0

    mul-float/2addr v0, v2

    mul-float/2addr v0, v5

    .line 524
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v2, v2, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v4, v4, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    add-float/2addr v2, v4

    sub-float/2addr v2, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v2, p2

    .line 525
    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v4, v4, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    iget-object v5, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v5, v5, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    add-float/2addr v4, v5

    sub-float/2addr v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v1, p2

    .line 526
    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 527
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    .line 528
    iget-object p2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget p2, p2, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    add-float/2addr p2, v6

    add-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    .line 529
    iget-object p2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget p2, p2, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    add-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 530
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setRotation(F)V

    .line 531
    invoke-virtual {p1, p4}, Landroid/view/View;->setAlpha(F)V

    .line 532
    return-void
.end method

.method onTouch(Landroid/view/MotionEvent;)V
    .locals 13

    .line 408
    invoke-direct {p0}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->refreshSizeParams()V

    .line 409
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->target:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 410
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->target:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 411
    int-to-float v3, v0

    int-to-float v4, v2

    div-float v5, v3, v4

    div-float/2addr v4, v3

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 412
    const/high16 v4, 0x40000000    # 2.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 413
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    .line 415
    const v4, 0x3d4ccccd    # 0.05f

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_7

    .line 435
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->startRawX:F

    sub-float/2addr v1, v3

    .line 436
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->startRawY:F

    sub-float/2addr p1, v3

    .line 437
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v5, 0x40a00000    # 5.0f

    cmpg-float v3, v3, v5

    if-gez v3, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v5

    if-gez v3, :cond_1

    .line 438
    return-void

    .line 441
    :cond_1
    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasX:Lcom/miku/tc/ColorOsPhysics$Spring;

    neg-float v5, v1

    const/high16 v8, 0x42400000    # 48.0f

    div-float/2addr v5, v8

    const/high16 v9, -0x40800000    # -1.0f

    invoke-static {v5, v9, v6}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smclamp(FFF)F

    move-result v5

    invoke-virtual {v3, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 442
    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasY:Lcom/miku/tc/ColorOsPhysics$Spring;

    neg-float v5, p1

    div-float/2addr v5, v8

    invoke-static {v5, v9, v6}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smclamp(FFF)F

    move-result v5

    invoke-virtual {v3, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 445
    iget v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxStretchPx:F

    invoke-static {v1, v4, v3}, Lcom/miku/tc/ColorOsPhysics;->rubberBand(FFF)F

    move-result v3

    .line 446
    iget v5, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxStretchPx:F

    invoke-static {p1, v4, v5}, Lcom/miku/tc/ColorOsPhysics;->rubberBand(FFF)F

    move-result v4

    .line 449
    invoke-static {v0, v2}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smcalculateMaxDeformScale(II)F

    move-result v0

    .line 450
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 451
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 452
    iget v2, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxDeformPx:F

    const v5, 0x3f0ccccd    # 0.55f

    invoke-static {v1, v5, v2}, Lcom/miku/tc/ColorOsPhysics;->rubberBand(FFF)F

    move-result v2

    iget v8, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxDeformPx:F

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    div-float/2addr v2, v8

    sub-float/2addr v0, v6

    mul-float/2addr v2, v0

    add-float/2addr v2, v6

    .line 453
    cmpl-float v8, v2, v7

    if-lez v8, :cond_2

    div-float v8, v6, v2

    goto :goto_1

    :cond_2
    move v8, v6

    .line 454
    :goto_1
    iget v9, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxDeformPx:F

    invoke-static {p1, v5, v9}, Lcom/miku/tc/ColorOsPhysics;->rubberBand(FFF)F

    move-result v5

    iget v9, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxDeformPx:F

    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    div-float/2addr v5, v9

    mul-float/2addr v5, v0

    add-float/2addr v5, v6

    .line 455
    cmpl-float v0, v5, v7

    if-lez v0, :cond_3

    div-float v0, v6, v5

    goto :goto_2

    :cond_3
    move v0, v6

    .line 456
    :goto_2
    add-float v9, v1, p1

    .line 458
    cmpg-float v10, v9, v7

    if-gtz v10, :cond_4

    .line 459
    nop

    .line 460
    move v5, v6

    goto :goto_3

    .line 461
    :cond_4
    cmpg-float v6, p1, v7

    if-gtz v6, :cond_5

    .line 462
    nop

    .line 463
    move v6, v2

    move v5, v8

    goto :goto_3

    .line 464
    :cond_5
    cmpg-float v6, v1, v7

    if-gtz v6, :cond_6

    .line 465
    nop

    .line 466
    move v6, v0

    goto :goto_3

    .line 468
    :cond_6
    div-float/2addr v1, v9

    .line 469
    div-float/2addr p1, v9

    .line 470
    float-to-double v6, v1

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->log(D)D

    move-result-wide v1

    mul-double/2addr v1, v6

    float-to-double v9, p1

    float-to-double v11, v0

    invoke-static {v11, v12}, Ljava/lang/Math;->log(D)D

    move-result-wide v11

    mul-double/2addr v11, v9

    add-double/2addr v1, v11

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float p1, v0

    .line 471
    float-to-double v0, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    mul-double/2addr v6, v0

    float-to-double v0, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    mul-double/2addr v9, v0

    add-double/2addr v6, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v6, v0

    move v5, v6

    move v6, p1

    .line 474
    :goto_3
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v0, 0x3e19999a    # 0.15f

    invoke-virtual {p1, v0, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 475
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v0, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 476
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v0, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 477
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v0, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 478
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v3}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 479
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v4}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 480
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 481
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 482
    goto/16 :goto_7

    .line 486
    :pswitch_1
    iget p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->handUpBaseResponse:F

    invoke-static {p1}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result p1

    .line 487
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 488
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 489
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 490
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 491
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 492
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 493
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 494
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 495
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v7}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 496
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v7}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 497
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 498
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 499
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasX:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 500
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasY:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 501
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasX:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v7}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 502
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->anchorBiasY:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v7}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 504
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 505
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v0, 0x38d1b717    # 1.0E-4f

    iput v0, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->minVisible:F

    .line 506
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-static {v5}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v0

    invoke-virtual {p1, v0, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->tune(FF)V

    .line 507
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 508
    goto/16 :goto_7

    .line 418
    :pswitch_2
    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v3, v3, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v5

    if-lez v3, :cond_7

    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v3, v3, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    iget v6, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxStretchPx:F

    invoke-static {v3, v4, v6}, Lcom/miku/tc/ColorOsPhysics;->inverseRubberBand(FFF)F

    move-result v3

    goto :goto_4

    :cond_7
    move v3, v7

    .line 419
    :goto_4
    iget-object v6, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v6, v6, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v5, v6, v5

    if-lez v5, :cond_8

    iget-object v5, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v5, v5, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    iget v6, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->maxStretchPx:F

    invoke-static {v5, v4, v6}, Lcom/miku/tc/ColorOsPhysics;->inverseRubberBand(FFF)F

    move-result v4

    goto :goto_5

    :cond_8
    move v4, v7

    .line 420
    :goto_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    sub-float/2addr v5, v3

    iput v5, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->startRawX:F

    .line 421
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    sub-float/2addr p1, v4

    iput p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->startRawY:F

    .line 422
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->tx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 423
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ty:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 424
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sx:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 425
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->sy:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 426
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    iput v7, p1, Lcom/miku/tc/ColorOsPhysics$Spring;->v:F

    .line 427
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->ctx:Landroid/content/Context;

    invoke-static {p1, v0, v2}, Lcom/miku/tc/ColorOsPhysics;->-$$Nest$smcalculatePressScale(Landroid/content/Context;II)F

    move-result p1

    .line 428
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v2, 0x3a83126f    # 0.001f

    iput v2, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->minVisible:F

    .line 429
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    if-eqz v1, :cond_9

    const v1, 0x3e99999a    # 0.3f

    goto :goto_6

    :cond_9
    const/high16 v1, 0x3e800000    # 0.25f

    .line 430
    :goto_6
    nop

    .line 429
    invoke-virtual {v0, v1, v7}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 431
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->press:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v0, p1}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 432
    nop

    .line 511
    :goto_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
