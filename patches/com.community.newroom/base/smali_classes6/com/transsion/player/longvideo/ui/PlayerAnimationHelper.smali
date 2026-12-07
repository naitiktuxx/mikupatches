.class public Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;
.super Ljava/lang/Object;
.source "PlayerAnimationHelper.java"


# static fields
.field public static final FADE_IN_DURATION:J = 0xc8L

.field public static final FADE_OUT_DURATION:J = 0xb4L

.field private static final TAG_DIRECTIONAL_HIDING:I = 0x7f0a9834

.field private static final TAG_SKIP_ONLY_ACTIVE:I = 0x7f0a9832

.field private static final fadeInInterpolator:Landroid/view/animation/DecelerateInterpolator;

.field private static final fadeOutInterpolator:Landroid/view/animation/AccelerateInterpolator;

.field private static final fadingOutViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final playOvershootInterpolator:Landroid/view/animation/OvershootInterpolator;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 36
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    .line 37
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeInInterpolator:Landroid/view/animation/DecelerateInterpolator;

    .line 38
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    sput-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOutInterpolator:Landroid/view/animation/AccelerateInterpolator;

    .line 39
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->playOvershootInterpolator:Landroid/view/animation/OvershootInterpolator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Map;
    .registers 1

    .line 29
    sget-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    return-object v0
.end method

.method public static animatePlayPause(Landroid/view/View;)V
    .registers 2

    .line 518
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->animatePlayPause(Landroid/view/View;Z)V

    .line 519
    return-void
.end method

.method public static animatePlayPause(Landroid/view/View;Z)V
    .registers 6

    .line 414
    if-nez p0, :cond_3

    return-void

    .line 416
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_a

    return-void

    .line 417
    :cond_a
    sget-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 418
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    return-void

    .line 420
    :cond_1b
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isPlayPauseClashingWithLoading(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 421
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 422
    sget-object p1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 424
    return-void

    .line 426
    :cond_33
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 427
    sget-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 429
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 430
    const/4 v1, 0x0

    if-eqz p1, :cond_74

    .line 431
    const p1, 0x3f51eb85    # 0.82f

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleX(F)V

    .line 432
    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    .line 433
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 434
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 435
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 436
    const-wide/16 v2, 0xc8

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object p1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->playOvershootInterpolator:Landroid/view/animation/OvershootInterpolator;

    .line 437
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 438
    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 439
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_9c

    .line 441
    :cond_74
    const p1, 0x3f5c28f6    # 0.86f

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleX(F)V

    .line 442
    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    .line 443
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 444
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 445
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 446
    const-wide/16 v2, 0xb4

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object p1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeInInterpolator:Landroid/view/animation/DecelerateInterpolator;

    .line 447
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 448
    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 449
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 451
    :goto_9c
    return-void
.end method

.method public static areControlsVisible(Landroid/view/View;)Z
    .registers 4

    .line 42
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 43
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_39

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_16

    goto :goto_39

    .line 44
    :cond_16
    sget-object v1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 45
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    return v0

    .line 46
    :cond_27
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v2, 0x7f0a9834

    invoke-virtual {p0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    return v0

    .line 47
    :cond_37
    const/4 p0, 0x1

    return p0

    .line 43
    :cond_39
    :goto_39
    return v0
.end method

.method public static fadeIn(Landroid/view/View;)V
    .registers 7

    .line 292
    if-nez p0, :cond_3

    return-void

    .line 295
    :cond_3
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 296
    return-void

    .line 300
    :cond_a
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isPlayPauseClashingWithLoading(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_22

    .line 301
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 302
    sget-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 304
    return-void

    .line 308
    :cond_22
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterControlLayout(Landroid/view/View;)Z

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v0, :cond_7e

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_7e

    .line 309
    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 310
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 311
    sget-object v5, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v5, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 313
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 314
    invoke-virtual {p0, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 316
    invoke-static {v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->hasVisibleLoadingChild(Landroid/view/ViewGroup;)Z

    move-result p0

    .line 318
    nop

    :goto_4d
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v3, v2, :cond_7d

    .line 319
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 320
    if-eqz v2, :cond_7a

    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v4

    if-nez v4, :cond_7a

    .line 321
    if-eqz p0, :cond_77

    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterPlayPause(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_77

    .line 322
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 323
    sget-object v4, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7a

    .line 326
    :cond_77
    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn(Landroid/view/View;)V

    .line 318
    :cond_7a
    :goto_7a
    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    .line 330
    :cond_7d
    return-void

    .line 333
    :cond_7e
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_95

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_95

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    cmpl-float v0, v0, v4

    if-nez v0, :cond_95

    .line 334
    return-void

    .line 337
    :cond_95
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_9d

    const/4 v0, 0x1

    goto :goto_9e

    :cond_9d
    move v0, v3

    .line 339
    :goto_9e
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 340
    sget-object v1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 343
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLandscape(Landroid/view/View;)Z

    .line 344
    if-eqz v0, :cond_b8

    .line 345
    invoke-virtual {p0, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 346
    invoke-virtual {p0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 349
    :cond_b8
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 350
    invoke-virtual {p0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 351
    invoke-virtual {p0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 352
    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeInInterpolator:Landroid/view/animation/DecelerateInterpolator;

    .line 353
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 354
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 356
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 357
    return-void
.end method

.method public static fadeOut(Landroid/view/View;)V
    .registers 5

    .line 360
    if-eqz p0, :cond_83

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_83

    .line 363
    :cond_a
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 364
    return-void

    .line 368
    :cond_11
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterControlLayout(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_51

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_51

    .line 369
    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 370
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 371
    sget-object v2, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 373
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 374
    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 375
    nop

    :goto_38
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-ge v2, p0, :cond_50

    .line 376
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 377
    if-eqz p0, :cond_4d

    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_4d

    .line 378
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOut(Landroid/view/View;)V

    .line 375
    :cond_4d
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    .line 381
    :cond_50
    return-void

    .line 384
    :cond_51
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 385
    sget-object v0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 388
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 389
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 390
    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOutInterpolator:Landroid/view/animation/AccelerateInterpolator;

    .line 391
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 393
    new-instance v1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper$1;

    invoke-direct {v1, p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper$1;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 402
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 403
    return-void

    .line 360
    :cond_83
    :goto_83
    return-void
.end method

.method public static fadeVisibility(Landroid/view/View;I)V
    .registers 2

    .line 406
    if-nez p1, :cond_6

    .line 407
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn(Landroid/view/View;)V

    goto :goto_9

    .line 409
    :cond_6
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeOut(Landroid/view/View;)V

    .line 411
    :goto_9
    return-void
.end method

.method public static getActivity(Landroid/view/View;)Landroid/app/Activity;
    .registers 3

    .line 630
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 631
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 632
    :goto_8
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1a

    .line 633
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_13

    .line 634
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 636
    :cond_13
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_8

    .line 638
    :cond_1a
    return-object v0
.end method

.method private static getControlPositionType(Landroid/view/View;)I
    .registers 7

    .line 258
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 260
    :cond_4
    const/4 v0, 0x1

    const/4 v1, 0x3

    const/4 v2, 0x2

    :try_start_7
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v3

    .line 261
    const/4 v4, -0x1

    if-eq v3, v4, :cond_75

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v4, :cond_75

    .line 262
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 263
    const-string v4, "center"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_74

    const-string v4, "lock"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_74

    const-string v4, "pause"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_39

    goto :goto_74

    .line 266
    :cond_39
    const-string v4, "top"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_73

    const-string v4, "tool"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_73

    const-string v4, "phone_bar"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_73

    const-string v4, "title"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_73

    const-string v4, "back"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_62

    goto :goto_73

    .line 269
    :cond_62
    const-string v4, "bottom"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_72

    const-string v4, "operator"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_70} :catch_76

    if-eqz v3, :cond_75

    .line 270
    :cond_72
    return v2

    .line 267
    :cond_73
    :goto_73
    return v0

    .line 264
    :cond_74
    :goto_74
    return v1

    .line 274
    :cond_75
    goto :goto_77

    .line 273
    :catch_76
    move-exception v3

    .line 278
    :goto_77
    :try_start_77
    new-array v3, v2, [I

    .line 279
    invoke-virtual {p0, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 280
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 281
    aget v4, v3, v0

    iget v5, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr v5, v1

    if-ge v4, v5, :cond_8c

    .line 282
    return v0

    .line 283
    :cond_8c
    aget v0, v3, v0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/2addr p0, v2

    div-int/2addr p0, v1
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_92} :catch_96

    if-le v0, p0, :cond_95

    .line 284
    return v2

    .line 287
    :cond_95
    goto :goto_97

    .line 286
    :catch_96
    move-exception p0

    .line 288
    :goto_97
    return v1
.end method

.method private static getDisplayCutoutInsets(Landroid/view/View;Landroid/app/Activity;)[I
    .registers 5

    .line 588
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 589
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_a

    .line 590
    return-object v0

    .line 593
    :cond_a
    nop

    .line 594
    if-eqz p1, :cond_2c

    :try_start_d
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_2c

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 595
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    goto :goto_2d

    .line 607
    :catchall_2a
    move-exception p0

    goto :goto_4c

    .line 597
    :cond_2c
    const/4 p1, 0x0

    :goto_2d
    if-nez p1, :cond_35

    if-eqz p0, :cond_35

    .line 598
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    .line 600
    :cond_35
    if-eqz p1, :cond_4b

    .line 601
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    .line 602
    if-eqz p0, :cond_4b

    .line 603
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result p1

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 604
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result p0

    const/4 p1, 0x1

    aput p0, v0, p1
    :try_end_4b
    .catchall {:try_start_d .. :try_end_4b} :catchall_2a

    .line 608
    :cond_4b
    nop

    .line 609
    :goto_4c
    return-object v0
.end method

.method private static getDisplayRotation(Landroid/view/View;)I
    .registers 1

    .line 614
    :try_start_0
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->getActivity(Landroid/view/View;)Landroid/app/Activity;

    move-result-object p0

    .line 615
    if-eqz p0, :cond_17

    .line 616
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    .line 617
    if-eqz p0, :cond_17

    .line 618
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 619
    if-eqz p0, :cond_17

    .line 620
    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_18

    return p0

    .line 625
    :cond_17
    goto :goto_19

    .line 624
    :catchall_18
    move-exception p0

    .line 626
    :goto_19
    const/4 p0, 0x1

    return p0
.end method

.method private static hasActiveSkipChild(Landroid/view/ViewGroup;)Z
    .registers 4

    .line 102
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 103
    :cond_4
    move v1, v0

    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1a

    .line 104
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 105
    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isSkipOnlyActive(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 106
    const/4 p0, 0x1

    return p0

    .line 103
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 109
    :cond_1a
    return v0
.end method

.method public static hasVisibleLoadingChild(Landroid/view/ViewGroup;)Z
    .registers 8

    .line 208
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 209
    :cond_4
    move v1, v0

    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_45

    .line 210
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 211
    if-eqz v2, :cond_42

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_42

    .line 212
    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1f

    .line 213
    return v4

    .line 215
    :cond_1f
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_42

    .line 216
    check-cast v2, Landroid/view/ViewGroup;

    .line 217
    move v3, v0

    :goto_26
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v3, v5, :cond_42

    .line 218
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 219
    if-eqz v5, :cond_3f

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_3f

    invoke-static {v5}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_3f

    .line 220
    return v4

    .line 217
    :cond_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 209
    :cond_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 226
    :cond_45
    return v0
.end method

.method public static isCenterControlLayout(Landroid/view/View;)Z
    .registers 4

    .line 159
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 161
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 162
    const/4 v2, -0x1

    if-eq v1, v2, :cond_23

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :cond_23

    .line 163
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    .line 164
    const-string v1, "centerControlLayout"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1f
    .catchall {:try_start_4 .. :try_end_1f} :catchall_24

    if-eqz p0, :cond_23

    .line 165
    const/4 p0, 0x1

    return p0

    .line 169
    :cond_23
    goto :goto_25

    .line 168
    :catchall_24
    move-exception p0

    .line 170
    :goto_25
    return v0
.end method

.method public static isCenterPlayPause(Landroid/view/View;)Z
    .registers 6

    .line 174
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 176
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 177
    const/4 v2, -0x1

    if-eq v1, v2, :cond_6d

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_6d

    .line 178
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1

    .line 179
    const-string v3, "ivCenterPause"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_6c

    const-string v3, "iv_middle_pause"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_6c

    .line 182
    :cond_2b
    const-string v3, "vd_pause"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 183
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLandscape(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 184
    return v0

    .line 186
    :cond_3a
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 187
    instance-of v3, v1, Landroid/view/View;
    :try_end_40
    .catchall {:try_start_4 .. :try_end_40} :catchall_6e

    if-eqz v3, :cond_6b

    .line 189
    :try_start_42
    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    .line 190
    if-eq v1, v2, :cond_69

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :cond_69

    .line 191
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    .line 192
    const-string v1, "vd_land_bottom_controller"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    const-string v1, "cl_bottom_control"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_66
    .catchall {:try_start_42 .. :try_end_66} :catchall_6a

    if-eqz p0, :cond_69

    .line 193
    :cond_68
    return v0

    .line 197
    :cond_69
    goto :goto_6b

    .line 196
    :catchall_6a
    move-exception p0

    .line 199
    :cond_6b
    :goto_6b
    return v4

    .line 180
    :cond_6c
    :goto_6c
    return v4

    .line 203
    :cond_6d
    goto :goto_6f

    .line 202
    :catchall_6e
    move-exception p0

    .line 204
    :goto_6f
    return v0
.end method

.method public static isLandscape(Landroid/view/View;)Z
    .registers 3

    .line 130
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 131
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 132
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-nez v1, :cond_11

    goto :goto_20

    .line 133
    :cond_11
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1f

    const/4 v0, 0x1

    :cond_1f
    return v0

    .line 132
    :cond_20
    :goto_20
    return v0
.end method

.method public static isLoadingView(Landroid/view/View;)Z
    .registers 5

    .line 137
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 138
    :cond_4
    instance-of v1, p0, Landroid/widget/SeekBar;

    if-eqz v1, :cond_9

    .line 139
    return v0

    .line 141
    :cond_9
    instance-of v1, p0, Landroid/widget/ProgressBar;

    const/4 v2, 0x1

    if-eqz v1, :cond_f

    .line 142
    return v2

    .line 145
    :cond_f
    :try_start_f
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 146
    const/4 v3, -0x1

    if-eq v1, v3, :cond_45

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_45

    .line 147
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    .line 148
    const-string v1, "layout_loading"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    const-string v1, "vd_surface_loading"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    const-string v1, "progressBar"

    .line 149
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    const-string v1, "vd_include_load"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_42
    .catchall {:try_start_f .. :try_end_42} :catchall_46

    if-eqz p0, :cond_45

    .line 150
    :cond_44
    return v2

    .line 154
    :cond_45
    goto :goto_47

    .line 153
    :catchall_46
    move-exception p0

    .line 155
    :goto_47
    return v0
.end method

.method public static isPlayPauseClashingWithLoading(Landroid/view/View;)Z
    .registers 7

    .line 230
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 231
    :cond_4
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterPlayPause(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_b

    return v0

    .line 233
    :cond_b
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isPlayPauseBlockedByLoading(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_check_siblings

    const/4 v1, 0x1

    return v1

    :cond_check_siblings
    :try_start_b
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 234
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_42

    .line 235
    check-cast v1, Landroid/view/ViewGroup;

    .line 236
    move v2, v0

    :goto_16
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_42

    .line 237
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 238
    if-eqz v3, :cond_3f

    if-eq v3, p0, :cond_3f

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_3f

    .line 239
    invoke-static {v3}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_32

    .line 240
    return v5

    .line 242
    :cond_32
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_3f

    check-cast v3, Landroid/view/ViewGroup;

    invoke-static {v3}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->hasVisibleLoadingChild(Landroid/view/ViewGroup;)Z

    move-result v3
    :try_end_3c
    .catchall {:try_start_b .. :try_end_3c} :catchall_43

    if-eqz v3, :cond_3f

    .line 243
    return v5

    .line 236
    :cond_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 249
    :cond_42
    goto :goto_44

    .line 248
    :catchall_43
    move-exception p0

    .line 250
    :goto_44
    return v0
.end method

.method private static isSeekButton(Landroid/view/View;)Z
    .registers 5

    .line 55
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 56
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 57
    const-string v2, "local_btn_rewind"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_54

    const-string v2, "local_btn_forward"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_54

    .line 61
    :cond_1a
    :try_start_1a
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 62
    const/4 v2, -0x1

    if-eq v1, v2, :cond_51

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :cond_51

    .line 63
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    .line 64
    const-string v1, "ivBackward"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4f

    const-string v1, "ivForward"

    .line 65
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4f

    const-string v1, "iv_float"

    .line 66
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4f

    const-string v1, "iv_middle_screen_change"

    .line 67
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_4d
    .catchall {:try_start_1a .. :try_end_4d} :catchall_52

    if-eqz p0, :cond_50

    :cond_4f
    move v0, v3

    .line 64
    :cond_50
    return v0

    .line 70
    :cond_51
    goto :goto_53

    .line 69
    :catchall_52
    move-exception p0

    .line 71
    :goto_53
    return v0

    .line 58
    :cond_54
    :goto_54
    return v3
.end method

.method private static isSkipBadge(Landroid/view/View;)Z
    .registers 3

    .line 75
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 76
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 77
    const-string v1, "tv_skip_backward_badge"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "tv_skip_forward_badge"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    :cond_18
    const/4 v0, 0x1

    :cond_19
    return v0
.end method

.method private static isSkipOnlyActive(Landroid/view/View;)Z
    .registers 3

    .line 51
    if-eqz p0, :cond_13

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f0a9832

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method public static isVerticalPauseClashingWithLoading(Landroid/view/View;)Z
    .registers 1

    .line 254
    invoke-static {p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isPlayPauseClashingWithLoading(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static onLoadingChanged(Landroid/view/View;Landroid/view/View;Landroid/view/View;ZZ)V
    .registers 12

    .line 454
    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p0, :cond_d

    .line 455
    if-eqz p3, :cond_9

    move v2, v1

    goto :goto_a

    :cond_9
    move v2, v0

    :goto_a
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 457
    :cond_d
    const/4 p0, 0x1

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const v6, 0x7f0a9834

    if-eqz p3, :cond_5b

    .line 458
    if-eqz p1, :cond_2f

    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterPlayPause(Landroid/view/View;)Z

    move-result p3

    if-eqz p3, :cond_2f

    .line 459
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 460
    sget-object p3, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 463
    :cond_2f
    if-eqz p2, :cond_c2

    .line 464
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 465
    sget-object p1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    invoke-virtual {p2, v6, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 467
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 468
    invoke-virtual {p2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 469
    invoke-virtual {p2, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 470
    instance-of p1, p2, Landroid/view/ViewGroup;

    if-eqz p1, :cond_c2

    .line 471
    if-eqz p4, :cond_55

    .line 472
    check-cast p2, Landroid/view/ViewGroup;

    invoke-static {p2, v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->restoreCenterSeekButtons(Landroid/view/ViewGroup;Z)V

    goto :goto_c2

    .line 474
    :cond_55
    check-cast p2, Landroid/view/ViewGroup;

    invoke-static {p2, p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setCenterButtonsHidden(Landroid/view/ViewGroup;Z)V

    goto :goto_c2

    .line 479
    :cond_5b
    if-eqz p4, :cond_86

    .line 480
    if-eqz p2, :cond_80

    .line 481
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 482
    sget-object p0, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 483
    invoke-virtual {p2, v6, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 484
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 485
    invoke-virtual {p2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 486
    invoke-virtual {p2, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 487
    instance-of p0, p2, Landroid/view/ViewGroup;

    if-eqz p0, :cond_80

    .line 488
    check-cast p2, Landroid/view/ViewGroup;

    invoke-static {p2, v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->restoreCenterSeekButtons(Landroid/view/ViewGroup;Z)V

    .line 491
    :cond_80
    if-eqz p1, :cond_c2

    .line 492
    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadeIn(Landroid/view/View;)V

    goto :goto_c2

    .line 495
    :cond_86
    if-eqz p1, :cond_9d

    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterPlayPause(Landroid/view/View;)Z

    move-result p3

    if-eqz p3, :cond_9d

    .line 496
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 497
    sget-object p3, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 500
    :cond_9d
    if-eqz p2, :cond_c2

    .line 501
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 502
    sget-object p1, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 503
    instance-of p1, p2, Landroid/view/ViewGroup;

    if-eqz p1, :cond_bf

    .line 504
    move-object p1, p2

    check-cast p1, Landroid/view/ViewGroup;

    .line 505
    invoke-static {p1, p0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setCenterButtonsHidden(Landroid/view/ViewGroup;Z)V

    .line 506
    invoke-static {p1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->hasActiveSkipChild(Landroid/view/ViewGroup;)Z

    move-result p0

    if-nez p0, :cond_be

    .line 507
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 509
    :cond_be
    goto :goto_c2

    .line 510
    :cond_bf
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 515
    :cond_c2
    :goto_c2
    return-void
.end method

.method private static restoreCenterSeekButtons(Landroid/view/ViewGroup;Z)V
    .registers 7

    .line 113
    if-nez p0, :cond_3

    return-void

    .line 114
    :cond_3
    const/4 v0, 0x0

    move v1, v0

    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3e

    .line 115
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 116
    if-eqz v2, :cond_3b

    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_3b

    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isSkipBadge(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 117
    goto :goto_3b

    .line 119
    :cond_1e
    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isSeekButton(Landroid/view/View;)Z

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_2d

    .line 120
    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 121
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3b

    .line 122
    :cond_2d
    if-eqz p1, :cond_3b

    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterPlayPause(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 123
    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 124
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 114
    :cond_3b
    :goto_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 127
    :cond_3e
    return-void
.end method

.method private static setCenterButtonsHidden(Landroid/view/ViewGroup;Z)V
    .registers 6

    .line 81
    if-nez p0, :cond_3

    return-void

    .line 82
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_54

    .line 83
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 84
    if-eqz v1, :cond_51

    invoke-static {v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isLoadingView(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_51

    invoke-static {v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isSkipBadge(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 85
    goto :goto_51

    .line 87
    :cond_1d
    invoke-static {v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isCenterPlayPause(Landroid/view/View;)Z

    move-result v2

    const/4 v3, 0x4

    if-eqz v2, :cond_34

    .line 88
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 89
    sget-object v2, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_51

    .line 91
    :cond_34
    invoke-static {v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isSeekButton(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 92
    if-eqz p1, :cond_42

    invoke-static {v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->isSkipOnlyActive(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_51

    .line 93
    :cond_42
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 94
    sget-object v2, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->fadingOutViews:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 82
    :cond_51
    :goto_51
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 99
    :cond_54
    return-void
.end method

.method public static setViewWidth(Landroid/view/View;I)V
    .registers 4

    .line 642
    if-nez p0, :cond_3

    return-void

    .line 643
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 644
    if-eqz v0, :cond_12

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, p1, :cond_12

    .line 645
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 646
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 648
    :cond_12
    return-void
.end method

.method public static updateNotchSpaces(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;ZI)V
    .registers 16

    .line 522
    const/4 v0, 0x0

    if-nez p4, :cond_10

    .line 523
    invoke-static {p0, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 524
    invoke-static {p1, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 525
    invoke-static {p2, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 526
    invoke-static {p3, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 527
    return-void

    .line 530
    :cond_10
    if-eqz p0, :cond_14

    move-object p4, p0

    goto :goto_1d

    :cond_14
    if-eqz p2, :cond_18

    move-object p4, p2

    goto :goto_1d

    :cond_18
    if-eqz p3, :cond_1c

    move-object p4, p3

    goto :goto_1d

    :cond_1c
    move-object p4, p1

    .line 531
    :goto_1d
    invoke-static {p4}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->getActivity(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v1

    .line 532
    nop

    .line 533
    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq p5, v3, :cond_3c

    if-eq p5, v2, :cond_3c

    .line 534
    if-eqz p4, :cond_2c

    move-object p5, p4

    goto :goto_38

    :cond_2c
    if-eqz v1, :cond_37

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p5

    invoke-virtual {p5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p5

    goto :goto_38

    :cond_37
    const/4 p5, 0x0

    :goto_38
    invoke-static {p5}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->getDisplayRotation(Landroid/view/View;)I

    move-result p5

    .line 537
    :cond_3c
    invoke-static {p4, v1}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->getDisplayCutoutInsets(Landroid/view/View;Landroid/app/Activity;)[I

    move-result-object v4

    .line 538
    aget v5, v4, v0

    .line 539
    aget v3, v4, v3

    .line 541
    nop

    .line 543
    :try_start_45
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v4

    .line 544
    const-string v6, "status_bar_height"

    const-string v7, "dimen"

    const-string v8, "android"

    invoke-virtual {v4, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 545
    if-lez v6, :cond_59

    .line 546
    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0
    :try_end_59
    .catchall {:try_start_45 .. :try_end_59} :catchall_5a

    .line 549
    :cond_59
    goto :goto_5b

    .line 548
    :catchall_5a
    move-exception v4

    .line 551
    :goto_5b
    nop

    .line 552
    if-eqz p4, :cond_69

    .line 553
    invoke-virtual {p4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p4

    iget p4, p4, Landroid/util/DisplayMetrics;->density:F

    goto :goto_78

    .line 554
    :cond_69
    if-eqz v1, :cond_76

    .line 555
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p4

    iget p4, p4, Landroid/util/DisplayMetrics;->density:F

    goto :goto_78

    .line 554
    :cond_76
    const/high16 p4, 0x40400000    # 3.0f

    .line 557
    :goto_78
    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v1, p4

    float-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 558
    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr p4, v1

    float-to-int p4, p4

    .line 563
    if-gtz v5, :cond_92

    if-lez v3, :cond_89

    goto :goto_92

    .line 572
    :cond_89
    if-ne p5, v2, :cond_90

    .line 573
    nop

    .line 574
    move v9, v0

    move v0, p4

    move p4, v9

    goto :goto_a8

    .line 576
    :cond_90
    nop

    .line 577
    goto :goto_a8

    .line 564
    :cond_92
    :goto_92
    if-lez v5, :cond_9d

    .line 565
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 566
    invoke-static {v3, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    goto :goto_a8

    .line 568
    :cond_9d
    invoke-static {v5, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 569
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v9, v0

    move v0, p4

    move p4, v9

    .line 581
    :goto_a8
    invoke-static {p0, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 582
    invoke-static {p2, v0}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 583
    invoke-static {p1, p4}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 584
    invoke-static {p3, p4}, Lcom/transsion/player/longvideo/ui/PlayerAnimationHelper;->setViewWidth(Landroid/view/View;I)V

    .line 585
    return-void
.end method
