.class public final Lapp/patches/ui/VideoPlayerUiHelper;
.super Ljava/lang/Object;
.source "VideoPlayerUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final DECEL:Landroid/view/animation/DecelerateInterpolator;

.field private static final MODE_ALL_EPISODES:I = 0x1

.field private static final MODE_CARD_PLAY:I = 0x0

.field private static final MODE_LANGUAGE:I = 0x2

.field private static final OVERSHOOT:Landroid/view/animation/OvershootInterpolator;

.field private static idCorner:I

.field private static idDownloadDrawable:I

.field private static idEpisodesDrawable:I

.field private static idFullscreenEnterDrawable:I

.field private static idFullscreenExitDrawable:I

.field private static idLanguageDrawable:I

.field private static idMovieMeta:I

.field private static idSettingsGearDrawable:I

.field private static idStills:I

.field private static idSubTitle:I

.field private static idTimelinePillBg:I

.field private static idTvFeedback:I

.field private static idTvLanguage:I

.field private static idTvMore:I

.field private static idTvSubtitleSetting:I

.field private static idWatch:I

.field private static idWatchlistDrawable:I


# instance fields
.field private final mode:I

.field private final targetCard:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetOVERSHOOT()Landroid/view/animation/OvershootInterpolator;
    .locals 1

    sget-object v0, Lapp/patches/ui/VideoPlayerUiHelper;->OVERSHOOT:Landroid/view/animation/OvershootInterpolator;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Lapp/patches/ui/VideoPlayerUiHelper;->DECEL:Landroid/view/animation/DecelerateInterpolator;

    .line 39
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3faccccd    # 1.35f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/VideoPlayerUiHelper;->OVERSHOOT:Landroid/view/animation/OvershootInterpolator;

    return-void
.end method

.method private constructor <init>(ILandroid/view/View;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput p1, p0, Lapp/patches/ui/VideoPlayerUiHelper;->mode:I

    .line 64
    if-eqz p2, :cond_0

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lapp/patches/ui/VideoPlayerUiHelper;->targetCard:Ljava/lang/ref/WeakReference;

    .line 65
    return-void
.end method

.method public static animatePlayPause(Landroid/view/View;Z)V
    .locals 2

    .line 267
    if-nez p0, :cond_0

    return-void

    .line 268
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    .line 269
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 271
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 272
    const/high16 v0, 0x3f400000    # 0.75f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 273
    const v0, 0x3f47ae14    # 0.78f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 274
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 275
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 276
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 277
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 278
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 279
    if-eqz p1, :cond_2

    const-wide/16 v0, 0xd2

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0xb4

    :goto_0
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object p1, Lapp/patches/ui/VideoPlayerUiHelper;->OVERSHOOT:Landroid/view/animation/OvershootInterpolator;

    .line 280
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 281
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 282
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 283
    return-void
.end method

.method public static animateSkipButton(Landroid/view/View;Z)V
    .locals 2

    .line 286
    if-nez p0, :cond_0

    return-void

    .line 287
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 288
    if-eqz p1, :cond_1

    const/high16 p1, 0x41100000    # 9.0f

    goto :goto_0

    :cond_1
    const/high16 p1, -0x3ef00000    # -9.0f

    :goto_0
    mul-float/2addr p1, v0

    .line 289
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 290
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 291
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 292
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 293
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 294
    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 295
    const v0, 0x3f970a3d    # 1.18f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 296
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 297
    const-wide/16 v0, 0x69

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Lapp/patches/ui/VideoPlayerUiHelper;->DECEL:Landroid/view/animation/DecelerateInterpolator;

    .line 298
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lapp/patches/ui/VideoPlayerUiHelper$1;

    invoke-direct {v0, p0}, Lapp/patches/ui/VideoPlayerUiHelper$1;-><init>(Landroid/view/View;)V

    .line 299
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 312
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 313
    return-void
.end method

.method private static appendPart(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1

    .line 438
    if-nez p1, :cond_0

    return-void

    .line 439
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 440
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 441
    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 442
    const-string v0, " \u2022 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    return-void
.end method

.method public static bindAllEpisodesButton(Landroid/view/View;)V
    .locals 3

    .line 140
    if-nez p0, :cond_0

    return-void

    .line 141
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 142
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idEpisodesDrawable:I

    if-nez v1, :cond_1

    .line 143
    const-string v1, "ic_action_episodes"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sput v0, Lapp/patches/ui/VideoPlayerUiHelper;->idEpisodesDrawable:I

    .line 145
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 146
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 147
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 148
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    .line 149
    sget v2, Lapp/patches/ui/VideoPlayerUiHelper;->idEpisodesDrawable:I

    if-eqz v2, :cond_2

    .line 150
    sget v2, Lapp/patches/ui/VideoPlayerUiHelper;->idEpisodesDrawable:I

    invoke-virtual {v1, v0, v2, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 152
    :cond_2
    const-string v0, "All"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    const v0, -0x4c000001

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    :cond_3
    new-instance v0, Lapp/patches/ui/VideoPlayerUiHelper;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;-><init>(ILandroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    return-void
.end method

.method public static bindForYouCard(Landroid/view/View;Lcom/transsion/moviedetailapi/bean/Subject;)V
    .locals 7

    .line 448
    if-eqz p0, :cond_13

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 449
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 450
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idStills:I

    if-nez v1, :cond_1

    .line 451
    const-string v1, "iv_stills"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idStills:I

    .line 452
    const-string v1, "tv_watch"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idWatch:I

    .line 453
    const-string v1, "tv_subject_year"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idMovieMeta:I

    .line 454
    const-string v1, "tv_sub_title"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idSubTitle:I

    .line 455
    const-string v1, "tv_for_you_corner"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idCorner:I

    .line 457
    :cond_1
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idCorner:I

    const/16 v2, 0x8

    if-eqz v1, :cond_2

    .line 458
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idCorner:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 459
    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 461
    :cond_2
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idStills:I

    if-eqz v1, :cond_8

    .line 462
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idStills:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 463
    instance-of v3, v1, Landroid/widget/ImageView;

    if-eqz v3, :cond_8

    .line 464
    check-cast v1, Landroid/widget/ImageView;

    .line 465
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getStills()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v3

    .line 466
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Cover;->getUrl()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Cover;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 467
    :cond_3
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getTrailer()Lcom/transsion/moviedetailapi/bean/Trailer;

    move-result-object v3

    .line 468
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Trailer;->getCover()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Trailer;->getCover()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v4

    invoke-virtual {v4}, Lcom/transsion/moviedetailapi/bean/Cover;->getUrl()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Trailer;->getCover()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v4

    invoke-virtual {v4}, Lcom/transsion/moviedetailapi/bean/Cover;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 469
    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Trailer;->getCover()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v3

    goto :goto_0

    .line 471
    :cond_4
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getCover()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v3

    .line 474
    :cond_5
    :goto_0
    const-string v4, ""

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Cover;->getUrl()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Cover;->getUrl()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_6
    move-object v5, v4

    .line 475
    :goto_1
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Cover;->getThumbnail()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_7

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Cover;->getThumbnail()Ljava/lang/String;

    move-result-object v4

    .line 476
    :cond_7
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    .line 477
    sget-object v3, Lej/f;->a:Lej/f$a;

    invoke-virtual {v3, v0}, Lej/f$a;->m(Landroid/content/Context;)Lej/f$b;

    move-result-object v0

    invoke-virtual {v0, v5}, Lej/f$b;->g(Ljava/lang/String;)Lej/f$b;

    move-result-object v0

    invoke-virtual {v0, v4}, Lej/f$b;->l(Ljava/lang/String;)Lej/f$b;

    move-result-object v0

    invoke-virtual {v0, v1}, Lej/f$b;->d(Landroid/widget/ImageView;)V

    .line 481
    :cond_8
    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idMovieMeta:I

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 482
    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idMovieMeta:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 483
    instance-of v3, v0, Landroid/widget/TextView;

    if-eqz v3, :cond_a

    .line 484
    check-cast v0, Landroid/widget/TextView;

    .line 485
    nop

    .line 486
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getReleaseDate()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/patches/ui/VideoPlayerUiHelper;->extractYear(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 487
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getCountryName()Ljava/lang/String;

    move-result-object v4

    .line 488
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getGenre()Ljava/lang/String;

    move-result-object v5

    .line 485
    invoke-static {v3, v4, v5}, Lapp/patches/ui/VideoPlayerUiHelper;->joinBulletParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 490
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 491
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 493
    :cond_9
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 494
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 498
    :cond_a
    :goto_2
    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idSubTitle:I

    if-eqz v0, :cond_11

    .line 499
    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idSubTitle:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 500
    instance-of v3, v0, Landroid/widget/TextView;

    if-eqz v3, :cond_11

    .line 501
    check-cast v0, Landroid/widget/TextView;

    .line 502
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getPostTitle()Ljava/lang/String;

    move-result-object v3

    .line 503
    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 504
    :cond_b
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getDescription()Ljava/lang/String;

    move-result-object v3

    .line 506
    :cond_c
    if-eqz v3, :cond_d

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 507
    :cond_d
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getTitle()Ljava/lang/String;

    move-result-object v3

    .line 509
    :cond_e
    if-eqz v3, :cond_10

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_3

    .line 512
    :cond_f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 513
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 510
    :cond_10
    :goto_3
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 517
    :cond_11
    :goto_4
    sget p1, Lapp/patches/ui/VideoPlayerUiHelper;->idWatch:I

    if-eqz p1, :cond_12

    .line 518
    sget p1, Lapp/patches/ui/VideoPlayerUiHelper;->idWatch:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 519
    if-eqz p1, :cond_12

    .line 520
    new-instance v0, Lapp/patches/ui/VideoPlayerUiHelper;

    invoke-direct {v0, v1, p0}, Lapp/patches/ui/VideoPlayerUiHelper;-><init>(ILandroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 523
    :cond_12
    return-void

    .line 448
    :cond_13
    :goto_5
    return-void
.end method

.method public static bindLanguageButton(Landroid/view/View;)V
    .locals 3

    .line 159
    if-nez p0, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 161
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idLanguageDrawable:I

    if-nez v1, :cond_1

    .line 162
    const-string v1, "ic_action_language"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sput v0, Lapp/patches/ui/VideoPlayerUiHelper;->idLanguageDrawable:I

    .line 164
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 165
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 166
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 167
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    .line 168
    sget v2, Lapp/patches/ui/VideoPlayerUiHelper;->idLanguageDrawable:I

    if-eqz v2, :cond_2

    .line 169
    sget v2, Lapp/patches/ui/VideoPlayerUiHelper;->idLanguageDrawable:I

    invoke-virtual {v1, v0, v2, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 171
    :cond_2
    const-string v0, "Language"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    const v0, -0x4c000001

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 174
    :cond_3
    new-instance v0, Lapp/patches/ui/VideoPlayerUiHelper;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;-><init>(ILandroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    return-void
.end method

.method public static extractLanguage(Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;
    .locals 3

    .line 405
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 406
    :cond_0
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 407
    if-eqz v1, :cond_1

    .line 408
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 409
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 411
    :cond_1
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->getDubs()Ljava/util/List;

    move-result-object p0

    .line 412
    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 413
    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/moviedetailapi/bean/DubsInfo;

    .line 414
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 415
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 418
    :cond_2
    return-object v0
.end method

.method public static extractTotalTime(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 366
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 367
    return-object p1

    .line 369
    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const-string p0, "00:00"

    :goto_0
    return-object p0
.end method

.method public static extractYear(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 373
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 374
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 375
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_2

    .line 376
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    if-gt v0, v2, :cond_2

    .line 377
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    .line 378
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v2, v0, 0x2

    .line 379
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v2, v0, 0x3

    .line 380
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 381
    add-int/lit8 v1, v0, 0x4

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 376
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 385
    :cond_2
    return-object p0
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 92
    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 93
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 94
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 96
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 98
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findTargetById(Landroid/view/View;I)Landroid/view/View;
    .locals 5

    .line 102
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    .line 103
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 104
    return-object p0

    .line 106
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 107
    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    .line 108
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    .line 109
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    .line 110
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v4, p1}, Lapp/patches/ui/VideoPlayerUiHelper;->findTargetById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v4

    .line 111
    if-eqz v4, :cond_2

    .line 112
    return-object v4

    .line 109
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 116
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_4

    .line 117
    return-object p0

    .line 119
    :cond_4
    return-object v0

    .line 102
    :cond_5
    :goto_1
    return-object v0
.end method

.method private static findViewInActivity(Landroid/view/View;I)Landroid/view/View;
    .locals 2

    .line 123
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/VideoPlayerUiHelper;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 125
    if-eqz v0, :cond_2

    .line 126
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 127
    if-eqz v1, :cond_1

    .line 128
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 129
    invoke-static {v1, p1}, Lapp/patches/ui/VideoPlayerUiHelper;->findTargetById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 130
    if-eqz v1, :cond_1

    return-object v1

    .line 132
    :cond_1
    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 133
    if-eqz v0, :cond_2

    return-object v0

    .line 135
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 136
    invoke-static {p0, p1}, Lapp/patches/ui/VideoPlayerUiHelper;->findTargetById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 123
    :cond_3
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static formatDurationText(Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;
    .locals 3

    .line 389
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 390
    :cond_0
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->getDurationSeconds()Ljava/lang/Integer;

    move-result-object v1

    .line 391
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_4

    .line 392
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 393
    div-int/lit16 v0, p0, 0xe10

    .line 394
    rem-int/lit16 v1, p0, 0xe10

    div-int/lit8 v1, v1, 0x3c

    .line 395
    const-string v2, "m"

    if-lez v0, :cond_1

    if-lez v1, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "h "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 396
    :cond_1
    if-lez v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "h"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 397
    :cond_2
    if-lez v1, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 398
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "s"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 400
    :cond_4
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->getDuration()Ljava/lang/String;

    move-result-object p0

    .line 401
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_5
    return-object v0
.end method

.method public static formatSubjectMeta(Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;
    .locals 2

    .line 422
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 423
    :cond_0
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/Subject;->getReleaseDate()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/VideoPlayerUiHelper;->extractYear(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 424
    invoke-static {p0}, Lapp/patches/ui/VideoPlayerUiHelper;->formatDurationText(Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;

    move-result-object v1

    .line 425
    invoke-static {p0}, Lapp/patches/ui/VideoPlayerUiHelper;->extractLanguage(Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;

    move-result-object p0

    .line 426
    invoke-static {v0, v1, p0}, Lapp/patches/ui/VideoPlayerUiHelper;->joinBulletParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static handleDoubleTap(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 316
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    .line 317
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 318
    if-gtz v1, :cond_1

    return v0

    .line 319
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 320
    int-to-float v1, v1

    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v1

    cmpg-float v2, p1, v2

    const/4 v3, 0x1

    if-gez v2, :cond_2

    .line 321
    invoke-static {p0, v0, v3}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->onDoubleTapSkip(Ljava/lang/Object;ZZ)V

    .line 322
    return v3

    .line 324
    :cond_2
    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v2

    cmpl-float p1, p1, v1

    if-lez p1, :cond_3

    .line 325
    invoke-static {p0, v3, v3}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->onDoubleTapSkip(Ljava/lang/Object;ZZ)V

    .line 326
    return v3

    .line 328
    :cond_3
    return v0

    .line 316
    :cond_4
    :goto_0
    return v0
.end method

.method private static joinBulletParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 431
    invoke-static {v0, p0}, Lapp/patches/ui/VideoPlayerUiHelper;->appendPart(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 432
    invoke-static {v0, p1}, Lapp/patches/ui/VideoPlayerUiHelper;->appendPart(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 433
    invoke-static {v0, p2}, Lapp/patches/ui/VideoPlayerUiHelper;->appendPart(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 434
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static openAllEpisodes(Landroid/view/View;)V
    .locals 3

    .line 178
    if-nez p0, :cond_0

    return-void

    .line 179
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 180
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvMore:I

    if-nez v1, :cond_1

    .line 181
    const-string v1, "tv_more"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvMore:I

    .line 183
    :cond_1
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvMore:I

    invoke-static {p0, v1}, Lapp/patches/ui/VideoPlayerUiHelper;->findViewInActivity(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    .line 184
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 185
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 186
    return-void

    .line 188
    :cond_2
    const-string p0, "No episodes available"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 189
    return-void
.end method

.method public static openLanguagePicker(Landroid/view/View;)V
    .locals 3

    .line 192
    if-nez p0, :cond_0

    return-void

    .line 193
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_lang_fallback

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->openSettings(Landroid/view/View;I)V

    return-void

    :cond_lang_fallback
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 194
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvLanguage:I

    if-nez v1, :cond_1

    .line 195
    const-string v1, "tvLanguage"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvLanguage:I

    .line 197
    :cond_1
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvLanguage:I

    invoke-static {p0, v1}, Lapp/patches/ui/VideoPlayerUiHelper;->findViewInActivity(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    .line 198
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_2

    .line 199
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 200
    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 201
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 202
    return-void

    .line 205
    :cond_2
    const-string p0, "No other dubs available"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 206
    return-void
.end method

.method private static resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 86
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 87
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 88
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static styleDownloadColumn(Landroid/widget/TextView;)V
    .locals 3

    .line 225
    if-nez p0, :cond_0

    return-void

    .line 226
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 227
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idDownloadDrawable:I

    if-nez v1, :cond_1

    .line 228
    const-string v1, "ic_action_download"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sput v0, Lapp/patches/ui/VideoPlayerUiHelper;->idDownloadDrawable:I

    .line 230
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 231
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 232
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idDownloadDrawable:I

    if-eqz v1, :cond_2

    .line 233
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idDownloadDrawable:I

    invoke-virtual {p0, v0, v1, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 235
    :cond_2
    const-string v0, "Download"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    const v0, -0x4c000001

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 237
    return-void
.end method

.method public static styleTimelinePreview(Landroid/view/View;Z)V
    .locals 4

    .line 332
    if-nez p0, :cond_0

    return-void

    .line 333
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 334
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTimelinePillBg:I

    if-nez v1, :cond_1

    .line 335
    const-string v1, "bg_timeline_preview_pill"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sput v0, Lapp/patches/ui/VideoPlayerUiHelper;->idTimelinePillBg:I

    .line 337
    :cond_1
    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idTimelinePillBg:I

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_2

    .line 338
    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idTimelinePillBg:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 339
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 340
    const/high16 v1, 0x41600000    # 14.0f

    mul-float v2, v0, v1

    float-to-int v2, v2

    .line 341
    const/high16 v3, 0x40e00000    # 7.0f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    .line 342
    invoke-virtual {p0, v2, v0, v2, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 343
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 344
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 345
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 346
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 349
    :cond_2
    if-eqz p1, :cond_4

    .line 350
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_3

    .line 351
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 352
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 353
    const p1, 0x3f6b851f    # 0.92f

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleX(F)V

    .line 354
    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    .line 355
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 356
    const-wide/16 v0, 0x78

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object p1, Lapp/patches/ui/VideoPlayerUiHelper;->DECEL:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 358
    :cond_3
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 359
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 360
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 363
    :cond_4
    :goto_0
    return-void
.end method

.method public static styleWatchlistColumn(Landroid/widget/TextView;)V
    .locals 3

    .line 209
    if-nez p0, :cond_0

    return-void

    .line 210
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 211
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idWatchlistDrawable:I

    if-nez v1, :cond_1

    .line 212
    const-string v1, "selector_action_watchlist"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sput v0, Lapp/patches/ui/VideoPlayerUiHelper;->idWatchlistDrawable:I

    .line 214
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 215
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 216
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idWatchlistDrawable:I

    if-eqz v1, :cond_2

    .line 217
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idWatchlistDrawable:I

    invoke-virtual {p0, v0, v1, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 219
    :cond_2
    invoke-virtual {p0}, Landroid/widget/TextView;->isSelected()Z

    move-result v0

    .line 220
    if-eqz v0, :cond_3

    const-string v1, "Added"

    goto :goto_0

    :cond_3
    const-string v1, "Watchlist"

    :goto_0
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    if-eqz v0, :cond_4

    const v0, -0x1af6ec

    goto :goto_1

    :cond_4
    const v0, -0x4c000001

    :goto_1
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 222
    return-void
.end method

.method public static updateTopToolbarIcons(Landroid/view/View;Z)V
    .locals 4

    .line 240
    if-nez p0, :cond_0

    return-void

    .line 241
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 242
    sget v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvFeedback:I

    if-nez v1, :cond_1

    .line 243
    const-string v1, "tvFeedback"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvFeedback:I

    .line 244
    const-string v1, "tvSubtitleSetting"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvSubtitleSetting:I

    .line 245
    const-string v1, "ic_player_fullscreen_top"

    const-string v2, "drawable"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idFullscreenEnterDrawable:I

    .line 246
    const-string v1, "ic_player_fullscreen_exit"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    sput v1, Lapp/patches/ui/VideoPlayerUiHelper;->idFullscreenExitDrawable:I

    .line 247
    const-string v1, "ic_player_settings_gear"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/VideoPlayerUiHelper;->resolveId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sput v0, Lapp/patches/ui/VideoPlayerUiHelper;->idSettingsGearDrawable:I

    .line 249
    :cond_1
    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idTvFeedback:I

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    sget v0, Lapp/patches/ui/VideoPlayerUiHelper;->idTvFeedback:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v1

    .line 250
    :goto_0
    instance-of v2, v0, Landroid/widget/TextView;

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    .line 251
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 252
    if-eqz p1, :cond_3

    sget p1, Lapp/patches/ui/VideoPlayerUiHelper;->idFullscreenExitDrawable:I

    goto :goto_1

    :cond_3
    sget p1, Lapp/patches/ui/VideoPlayerUiHelper;->idFullscreenEnterDrawable:I

    .line 253
    :goto_1
    if-eqz p1, :cond_4

    .line 254
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 257
    :cond_4
    sget p1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvSubtitleSetting:I

    if-eqz p1, :cond_5

    sget p1, Lapp/patches/ui/VideoPlayerUiHelper;->idTvSubtitleSetting:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 258
    :cond_5
    instance-of p0, v1, Landroid/widget/TextView;

    if-eqz p0, :cond_6

    .line 259
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 260
    sget p0, Lapp/patches/ui/VideoPlayerUiHelper;->idSettingsGearDrawable:I

    if-eqz p0, :cond_6

    .line 261
    check-cast v1, Landroid/widget/TextView;

    sget p0, Lapp/patches/ui/VideoPlayerUiHelper;->idSettingsGearDrawable:I

    invoke-virtual {v1, p0, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 264
    :cond_6
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 69
    iget v0, p0, Lapp/patches/ui/VideoPlayerUiHelper;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 70
    invoke-static {p1}, Lapp/patches/ui/VideoPlayerUiHelper;->openAllEpisodes(Landroid/view/View;)V

    .line 71
    return-void

    .line 73
    :cond_0
    iget v0, p0, Lapp/patches/ui/VideoPlayerUiHelper;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 74
    invoke-static {p1}, Lapp/patches/ui/VideoPlayerUiHelper;->openLanguagePicker(Landroid/view/View;)V

    .line 75
    return-void

    .line 77
    :cond_1
    iget-object p1, p0, Lapp/patches/ui/VideoPlayerUiHelper;->targetCard:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_2

    .line 78
    iget-object p1, p0, Lapp/patches/ui/VideoPlayerUiHelper;->targetCard:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 79
    if-eqz p1, :cond_2

    .line 80
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 83
    :cond_2
    return-void
.end method
