.class public final Lapp/patches/ui/JioPlayerSettingsHelper;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;,
        Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;,
        Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;,
        Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;,
        Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;
    }
.end annotation


# static fields
.field private static final BV_CUSTOM_BAR_TAG:Ljava/lang/String; = "jio_bv_vertical_widget"

.field private static final COLOR_ACCENT:I = -0x1af6ec

.field private static final COLOR_DIVIDER:I = 0x24ffffff

.field private static final COLOR_OVERLAY_BG:I = -0x13f7f5f0

.field private static final COLOR_SHEET_BG:I = -0xebe9e1

.field private static final COLOR_TEXT_ACTIVE:I = -0x1

.field private static final COLOR_TEXT_MUTED:I = -0x615b4d

.field private static final COLOR_TEXT_SUBTLE:I = -0x827b6a

.field private static final DESC_VIEW_TAG:Ljava/lang/String; = "tv_subject_description"

.field private static final EPISODE_WIRED_KEY:I = 0x7f0a9822

.field private static final LOCK_WATCHER_KEY:I = 0x7f0a9821

.field private static final MORPH_INIT_KEY:I = 0x7f0a9824

.field private static final OVERLAY_TAG:Ljava/lang/String; = "jio_player_settings_overlay"

.field private static final PRESS_WIRED_KEY:I = 0x7f0a9823

.field private static final PREV_EP_TAG:Ljava/lang/String; = "btn_prev_episode"

.field private static final SKIP_BACK_BADGE_TAG:Ljava/lang/String; = "tv_skip_backward_badge"

.field private static final SKIP_FWD_BADGE_TAG:Ljava/lang/String; = "tv_skip_forward_badge"

.field private static final SPEED_LABELS:[Ljava/lang/String;

.field private static final SPEED_VALUES:[F

.field private static final sHandler:Landroid/os/Handler;

.field private static final sPlayerSpeeds:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSkipSessions:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 83
    const/4 v0, 0x7

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lapp/patches/ui/JioPlayerSettingsHelper;->SPEED_VALUES:[F

    .line 86
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "0.5x"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "0.75x"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "1x  Normal"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "1.25x"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "1.5x"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "1.75x"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "2x"

    aput-object v2, v0, v1

    sput-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->SPEED_LABELS:[Ljava/lang/String;

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->sHandler:Landroid/os/Handler;

    .line 91
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->sPlayerSpeeds:Ljava/util/WeakHashMap;

    .line 92
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->sSkipSessions:Ljava/util/WeakHashMap;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x3fe00000    # 1.75f
        0x40000000    # 2.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;F)I
    .locals 0

    .line 61
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/JioPlayerSettingsHelper;->populateQualitySection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3, p4}, Lapp/patches/ui/JioPlayerSettingsHelper;->populateAudioSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3, p4}, Lapp/patches/ui/JioPlayerSettingsHelper;->populateSubtitleSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3}, Lapp/patches/ui/JioPlayerSettingsHelper;->populateSpeedSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$800(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 61
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Landroid/view/View;F)V
    .locals 0

    .line 61
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->updateSpeedLabel(Landroid/view/View;F)V

    return-void
.end method

.method private static addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V
    .locals 6

    .line 1496
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1497
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1498
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1499
    const/high16 v1, 0x42380000    # 46.0f

    invoke-static {p0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1500
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1501
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    .line 1502
    invoke-virtual {v0, p6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1504
    new-instance p6, Landroid/widget/ImageView;

    invoke-direct {p6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1505
    const v1, -0x1af6ec

    if-eqz p4, :cond_0

    new-instance v2, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;

    invoke-direct {v2, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$CheckDrawable;-><init>(I)V

    invoke-virtual {p6, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1506
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1507
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1508
    invoke-virtual {v0, p6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1510
    new-instance p6, Landroid/widget/TextView;

    invoke-direct {p6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1511
    invoke-virtual {p6, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1512
    const/high16 p2, 0x41700000    # 15.0f

    const/4 v2, 0x2

    invoke-virtual {p6, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1513
    if-nez p4, :cond_2

    if-eqz p5, :cond_1

    goto :goto_0

    :cond_1
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_1

    :cond_2
    :goto_0
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_1
    invoke-virtual {p6, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1514
    const/4 p2, -0x1

    if-eqz p4, :cond_3

    move v1, p2

    goto :goto_2

    :cond_3
    if-eqz p5, :cond_4

    goto :goto_2

    :cond_4
    const v1, -0x615b4d

    :goto_2
    invoke-virtual {p6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1515
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p5, -0x2

    invoke-direct {p4, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p6, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1518
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_5

    .line 1519
    new-instance p4, Landroid/widget/TextView;

    invoke-direct {p4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1520
    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1521
    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p4, v2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1522
    const p3, -0x827b6a

    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1523
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, p5, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1525
    invoke-static {p0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1526
    invoke-virtual {v0, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1529
    :cond_5
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p2, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1531
    return-void
.end method

.method private static addSectionTitle(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 4

    .line 1482
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1483
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1484
    const/4 p2, 0x2

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1485
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1486
    const p2, -0x615c50

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1487
    const p2, 0x3da3d70a    # 0.08f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1488
    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p0, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, v2, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1489
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1491
    return-void
.end method

.method public static animateLockToggle(Landroid/view/View;Z)V
    .locals 3

    .line 442
    if-nez p0, :cond_0

    return-void

    .line 443
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 444
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x41b00000    # 22.0f

    if-lez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotX(F)V

    .line 445
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotY(F)V

    .line 448
    const v0, 0x3f570a3d    # 0.84f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 449
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 450
    if-eqz p1, :cond_3

    const/high16 p1, -0x3e800000    # -16.0f

    goto :goto_2

    :cond_3
    const/high16 p1, 0x41800000    # 16.0f

    :goto_2
    invoke-virtual {p0, p1}, Landroid/view/View;->setRotation(F)V

    .line 451
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 452
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 453
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 454
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 455
    const-wide/16 v0, 0xdc

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-direct {p1, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 456
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 457
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 458
    return-void
.end method

.method public static attachPressFeedbackView(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Landroid/view/View;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->applyPressFeedback([Landroid/view/View;)V

    return-void
.end method

.method private static syncRestrictedScrollLock(Landroid/view/View;Z)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    move-object v0, p0

    :cond_1
    const-string v1, "ivBack"

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    const-string v1, "toolbar_layout"

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of p0, v1, Lcom/google/android/material/appbar/AppBarLayout$e;

    if-eqz p0, :cond_3

    check-cast v1, Lcom/google/android/material/appbar/AppBarLayout$e;

    if-eqz p1, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    const/16 p0, 0x15

    :goto_0
    invoke-virtual {v1, p0}, Lcom/google/android/material/appbar/AppBarLayout$e;->g(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    return-void
.end method

.method public static varargs applyPressFeedback([Landroid/view/View;)V
    .locals 5

    .line 211
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 212
    if-eqz v2, :cond_1

    const v3, 0x7f0a9823

    invoke-virtual {v2, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 213
    :cond_0
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 214
    new-instance v3, Lapp/patches/ui/JioPlayerSettingsHelper$1;

    invoke-direct {v3}, Lapp/patches/ui/JioPlayerSettingsHelper$1;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 211
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 241
    :cond_2
    return-void
.end method

.method public static attachControls(Landroid/view/View;)V
    .locals 18

    .line 248
    move-object/from16 v0, p0

    if-nez v0, :cond_0

    return-void

    .line 249
    :cond_0
    invoke-static {v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->isLandscapePlayer(Landroid/view/View;)Z

    move-result v1

    .line 252
    const/4 v4, 0x0

    const-string v2, "iv_lock"

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->isSelected()Z

    move-result v3

    invoke-static {v2, v3}, Lapp/patches/ui/JioPlayerUiV2Helper;->syncLockPill(Landroid/view/View;Z)V

    .line 274
    :cond_2
    const-string v3, "vd_title"

    invoke-static {v0, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 275
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_5

    .line 276
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 277
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    if-eqz v1, :cond_3

    const/high16 v1, 0x428c0000    # 70.0f

    goto :goto_0

    :cond_3
    const/high16 v1, 0x41400000    # 12.0f

    :goto_0
    invoke-static {v6, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 278
    invoke-virtual {v5}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result v6

    if-eq v6, v1, :cond_4

    .line 279
    invoke-virtual {v5, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 280
    invoke-virtual {v3, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    :cond_4
    instance-of v1, v3, Landroid/widget/TextView;

    if-eqz v1, :cond_5

    .line 283
    check-cast v3, Landroid/widget/TextView;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 287
    :cond_5
    const-string v1, "tvSubtitleSetting"

    invoke-static {v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 288
    if-eqz v1, :cond_6

    .line 289
    new-instance v3, Lapp/patches/ui/JioPlayerSettingsHelper$3;

    invoke-direct {v3, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$3;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    :cond_6
    const-string v3, "tv_language"

    invoke-static {v0, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 297
    instance-of v5, v3, Landroid/widget/TextView;

    if-eqz v5, :cond_8

    .line 298
    move-object v5, v3

    check-cast v5, Landroid/widget/TextView;

    .line 299
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 300
    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 301
    const-string v6, "Language"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    :cond_7
    new-instance v6, Lapp/patches/ui/JioPlayerSettingsHelper$4;

    invoke-direct {v6, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$4;-><init>(Landroid/view/View;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 310
    :cond_8
    const-string v5, "tv_play_speed"

    invoke-static {v0, v5}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 311
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_9

    .line 312
    invoke-static {v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->getCurrentSpeed(Landroid/view/View;)F

    move-result v6

    invoke-static {v0, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->updateSpeedLabel(Landroid/view/View;F)V

    .line 313
    new-instance v6, Lapp/patches/ui/JioPlayerSettingsHelper$5;

    invoke-direct {v6, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$5;-><init>(Landroid/view/View;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 320
    :cond_9
    const-string v6, "tv_play_scale"

    invoke-static {v0, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 321
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_a

    .line 322
    check-cast v6, Landroid/widget/TextView;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 324
    :cond_a
    const-string v6, "tv_land_total_time"

    invoke-static {v0, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 325
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_b

    .line 326
    check-cast v6, Landroid/widget/TextView;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 328
    :cond_b
    const-string v6, "tv_middle_time"

    invoke-static {v0, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 329
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_c

    .line 330
    check-cast v6, Landroid/widget/TextView;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 332
    :cond_c
    const-string v6, "tv_land_bitrate"

    invoke-static {v0, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 333
    const/16 v7, 0x8

    if-eqz v6, :cond_d

    .line 334
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 336
    :cond_d
    const-string v6, "iv_land_pause"

    invoke-static {v0, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 337
    if-eqz v6, :cond_e

    .line 338
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 342
    :cond_e
    const-string v6, "tvPlayNext"

    invoke-static {v0, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 343
    const-string v8, "btn_prev_episode"

    invoke-virtual {v0, v8}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v8

    .line 344
    const v9, 0x7f0a9822

    if-eqz v6, :cond_10

    invoke-virtual {v6, v9}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_10

    .line 345
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v9, v10}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 346
    instance-of v10, v6, Landroid/widget/TextView;

    if-eqz v10, :cond_f

    .line 347
    move-object v10, v6

    check-cast v10, Landroid/widget/TextView;

    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 349
    :cond_f
    new-instance v10, Lapp/patches/ui/JioPlayerSettingsHelper$6;

    invoke-direct {v10, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$6;-><init>(Landroid/view/View;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    :cond_10
    if-eqz v8, :cond_12

    invoke-virtual {v8, v9}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_12

    .line 356
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8, v9, v10}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 357
    instance-of v9, v8, Landroid/widget/TextView;

    if-eqz v9, :cond_11

    .line 358
    move-object v9, v8

    check-cast v9, Landroid/widget/TextView;

    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 360
    :cond_11
    new-instance v9, Lapp/patches/ui/JioPlayerSettingsHelper$7;

    invoke-direct {v9, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$7;-><init>(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    :cond_12
    invoke-static {v0, v8, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->refreshEpisodeNav(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 369
    const-string v9, "iv_back"

    invoke-static {v0, v9}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 370
    const-string v10, "tvFeedback"

    invoke-static {v0, v10}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    .line 371
    const-string v11, "iv_middle_pause"

    invoke-static {v0, v11}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    .line 372
    const-string v12, "iv_float"

    invoke-static {v0, v12}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    .line 373
    const-string v13, "iv_middle_screen_change"

    invoke-static {v0, v13}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v13

    .line 374
    const-string v14, "ivCenterPause"

    invoke-static {v0, v14}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v14

    .line 375
    const-string v15, "ivBackward"

    invoke-static {v0, v15}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v15

    .line 376
    move/from16 v16, v7

    const-string v7, "ivForward"

    invoke-static {v0, v7}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 377
    move/from16 v17, v4

    const-string v4, "ll_play_scale"

    invoke-static {v0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 379
    const/16 v4, 0xf

    new-array v4, v4, [Landroid/view/View;

    aput-object v9, v4, v17

    const/4 v9, 0x1

    aput-object v1, v4, v9

    const/4 v1, 0x2

    aput-object v10, v4, v1

    const/4 v1, 0x3

    aput-object v2, v4, v1

    const/4 v1, 0x4

    aput-object v11, v4, v1

    const/4 v1, 0x5

    aput-object v12, v4, v1

    const/4 v1, 0x6

    aput-object v13, v4, v1

    const/4 v1, 0x7

    aput-object v14, v4, v1

    aput-object v15, v4, v16

    const/16 v1, 0x9

    aput-object v7, v4, v1

    const/16 v1, 0xa

    aput-object v8, v4, v1

    const/16 v1, 0xb

    aput-object v6, v4, v1

    const/16 v1, 0xc

    aput-object v3, v4, v1

    const/16 v1, 0xd

    aput-object v5, v4, v1

    const/16 v1, 0xe

    aput-object v0, v4, v1

    invoke-static {v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->applyPressFeedback([Landroid/view/View;)V

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    const-string v2, "layout_top_tool_bar"

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_13_top_back

    if-eqz v1, :cond_13_top_back

    const-string v2, "layout_top_tool_bar"

    invoke-static {v1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    :cond_13_top_back
    if-eqz v2, :cond_13_top_back_done

    const-string v3, "iv_back"

    invoke-static {v2, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    :cond_13_top_back_done
    if-eqz v1, :cond_13_back

    const-string v2, "ivBack"

    invoke-static {v1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    :cond_13_back

    .line 387
    move-object/from16 v0, p0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->isPlayerActuallyPlaying(Landroid/view/View;)Z

    move-result v9

    instance-of v0, v11, Landroid/widget/ImageView;

    const v1, 0x7f0a9824

    if-eqz v0, :cond_13

    invoke-virtual {v11, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_13

    .line 388
    move/from16 v0, v17

    invoke-static {v11, v9, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 390
    :cond_13
    instance-of v0, v14, Landroid/widget/ImageView;

    if-eqz v0, :cond_14

    invoke-virtual {v14, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_14

    .line 391
    const/4 v0, 0x0

    invoke-static {v14, v9, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    .line 393
    :cond_14
    return-void
.end method

.method public static bindHeaderSubject(Landroid/view/View;Ljava/lang/Object;)V
    .locals 3

    .line 853
    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 854
    :cond_0
    nop

    .line 856
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "getDescription"

    invoke-static {p1, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 857
    if-eqz p1, :cond_1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p1

    goto :goto_0

    .line 858
    :catchall_0
    move-exception p1

    :cond_1
    :goto_0
    nop

    .line 860
    const-string p1, "tv_subject_description"

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 861
    instance-of v1, p1, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 862
    move-object v1, p1

    check-cast v1, Landroid/widget/TextView;

    .line 863
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 864
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 865
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 867
    :cond_2
    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 871
    :cond_3
    :goto_1
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isLocalDetailScreen(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_online_hot_zone

    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->neutralizeLocalHeaderDescription(Landroid/view/View;)V

    return-void

    :cond_online_hot_zone
    const-string v0, "v_detail_hot_zone"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 872
    const-string v1, "tvMovieInfo"

    invoke-static {p0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 873
    const-string v2, "tvMovieTitle"

    invoke-static {p0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 874
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 875
    goto :goto_2

    :cond_4
    move-object v0, v1

    .line 877
    :goto_2
    new-instance v2, Lapp/patches/ui/JioPlayerSettingsHelper$10;

    invoke-direct {v2, v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$10;-><init>(Landroid/view/View;Landroid/view/View;)V

    .line 886
    const/4 v1, 0x1

    if-eqz p0, :cond_5

    if-eqz v0, :cond_5

    .line 887
    invoke-virtual {p0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 888
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 890
    :cond_5
    if-eqz p1, :cond_6

    if-eqz v0, :cond_6

    .line 891
    invoke-virtual {p1, v1}, Landroid/view/View;->setClickable(Z)V

    .line 892
    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 894
    :cond_6
    return-void

    .line 853
    :cond_7
    :goto_3
    return-void
.end method

.method private static buildCloseButton(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 3

    .line 1534
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1535
    const-string p0, "\u2715"

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1536
    const/4 p0, 0x2

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, p0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1537
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1538
    const p0, -0x33000001

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1539
    const/16 p0, 0x11

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1540
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    .line 1541
    new-instance p0, Lapp/patches/ui/JioPlayerSettingsHelper$25;

    invoke-direct {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper$25;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1544
    return-object v0
.end method

.method private static callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    .line 154
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 155
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 156
    :goto_0
    if-eqz v1, :cond_1

    .line 158
    const/4 v2, 0x0

    :try_start_0
    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 159
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 160
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 161
    :catchall_0
    move-exception v2

    .line 162
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    .line 163
    goto :goto_0

    .line 165
    :cond_1
    return-object v0
.end method

.method public static dismissOverlay(Landroid/view/View;)Z
    .locals 2

    .line 1013
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1014
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 1015
    const-string v0, "jio_player_settings_overlay"

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 1016
    if-eqz v0, :cond_1

    .line 1017
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1018
    const/4 p0, 0x1

    return p0

    .line 1020
    :cond_1
    return v1
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 1

    .line 105
    nop

    .line 106
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 105
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 110
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 111
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 112
    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private static formatSpeedShort(F)Ljava/lang/String;
    .locals 2

    .line 188
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const-string p0, "1x"

    return-object p0

    .line 189
    :cond_0
    const/high16 v0, 0x40000000    # 2.0f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    const-string p0, "2x"

    return-object p0

    .line 190
    :cond_1
    const/high16 v0, 0x3fc00000    # 1.5f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    const-string p0, "1.5x"

    return-object p0

    .line 191
    :cond_2
    const/high16 v0, 0x3f000000    # 0.5f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    const-string p0, "0.5x"

    return-object p0

    .line 192
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getCurrentSpeed(Landroid/view/View;)F
    .locals 5

    invoke-static {p0}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_online_cur_speed

    invoke-static {p0}, Lapp/patches/ui/OfflinePlayerBridge;->getSpeed(Landroid/view/View;)F

    move-result p0

    return p0

    :cond_online_cur_speed
    .line 174
    sget-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->sPlayerSpeeds:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 175
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    .line 176
    :cond_0
    const-string v0, "tv_play_speed"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 177
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 178
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 179
    sget-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->SPEED_VALUES:[F

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget v3, v0, v2

    .line 180
    invoke-static {v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->formatSpeedShort(F)Ljava/lang/String;

    move-result-object v4

    .line 181
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v3

    .line 179
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 184
    :cond_2
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 124
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 125
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 126
    :goto_0
    if-eqz v1, :cond_1

    .line 128
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 129
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 130
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 131
    :catchall_0
    move-exception v2

    .line 132
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    .line 133
    goto :goto_0

    .line 135
    :cond_1
    return-object v0
.end method

.method public static handleDoubleTapGesture(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 465
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    .line 466
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 467
    if-gtz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 468
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 469
    int-to-float v1, v1

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v1

    .line 470
    const v3, 0x3f23d70a    # 0.64f

    mul-float/2addr v1, v3

    .line 471
    cmpl-float v2, p1, v2

    if-ltz v2, :cond_2

    cmpg-float v2, p1, v1

    if-gtz v2, :cond_2

    .line 472
    return v0

    .line 474
    :cond_2
    cmpl-float p1, p1, v1

    const/4 v1, 0x1

    if-lez p1, :cond_3

    move p1, v1

    goto :goto_0

    :cond_3
    move p1, v0

    .line 476
    :goto_0
    :try_start_0
    const-string v2, "com.transsion.player.longvideo.ui.DoubleTapHelper"

    .line 477
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 476
    invoke-static {v2, v0, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 478
    const-string v3, "onDoubleTapSkip"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v4, v0

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v0, v4, v1

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v0, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 479
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p0, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 480
    return v1

    .line 481
    :catchall_0
    move-exception v0

    .line 482
    invoke-static {p0, p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->onSkipButtonClick(Landroid/view/View;Landroid/view/View;Z)V

    .line 483
    return v1

    .line 465
    :cond_4
    :goto_1
    return v0
.end method

.method private static isLandscapePlayer(Landroid/view/View;)Z
    .locals 1

    .line 169
    const-string v0, "n"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 170
    if-eqz p0, :cond_0

    const-string v0, "LAND"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static onDoubleTapGestureSkip(Ljava/lang/Object;ZI)V
    .locals 1

    .line 493
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 494
    :cond_0
    check-cast p0, Landroid/view/View;

    .line 495
    const/4 v0, 0x1

    invoke-static {p0, p1, v0, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->triggerIntegratedSkip(Landroid/view/View;ZZI)V

    .line 496
    return-void
.end method

.method public static onSkipButtonClick(Landroid/view/View;Landroid/view/View;Z)V
    .locals 0

    .line 488
    if-nez p0, :cond_0

    return-void

    .line 489
    :cond_0
    const/4 p1, 0x0

    invoke-static {p0, p2, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->triggerIntegratedSkip(Landroid/view/View;ZZ)V

    .line 490
    return-void
.end method

.method public static openSettings(Landroid/view/View;I)V
    .locals 1

    .line 1024
    if-nez p0, :cond_0

    return-void

    .line 1025
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->isLandscapePlayer(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1026
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->showLandscapeOverlay(Landroid/view/View;I)V

    goto :goto_0

    .line 1028
    :cond_1
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->showPortraitBottomSheet(Landroid/view/View;I)V

    .line 1030
    :goto_0
    return-void
.end method

.method private static populateAudioSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V
    .locals 15

    .line 1338
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    if-eqz p4, :cond_0

    const-string v2, "AUDIO LANGUAGE"

    move-object/from16 v4, p2

    invoke-static {p0, v4, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->addSectionTitle(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object/from16 v4, p2

    .line 1339
    :goto_0
    const-string v2, "y0"

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1340
    instance-of v3, v2, Ljava/util/List;

    if-eqz v3, :cond_8

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_7

    .line 1346
    :cond_1
    nop

    .line 1347
    nop

    .line 1348
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v10, "isSelected"

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1349
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v10}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1350
    nop

    .line 1351
    move v13, v11

    goto :goto_2

    .line 1353
    :cond_2
    goto :goto_1

    .line 1348
    :cond_3
    move v13, v12

    .line 1354
    :goto_2
    move v14, v12

    :goto_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v14, v3, :cond_7

    .line 1355
    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 1356
    const-string v5, "getLanName"

    invoke-static {v3, v5}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1357
    if-eqz v5, :cond_4

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    .line 1358
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_4
    const-string v5, "Original"

    .line 1359
    :goto_4
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v10}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    if-nez v13, :cond_5

    if-nez v14, :cond_5

    goto :goto_5

    :cond_5
    move v7, v12

    goto :goto_6

    :cond_6
    :goto_5
    move v7, v11

    .line 1360
    :goto_6
    new-instance v9, Lapp/patches/ui/JioPlayerSettingsHelper$20;

    invoke-direct {v9, v2, v3, v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$20;-><init>(Ljava/util/List;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Runnable;)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1354
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v4, p2

    goto :goto_3

    .line 1375
    :cond_7
    return-void

    .line 1341
    :cond_8
    :goto_7
    new-instance v9, Lapp/patches/ui/JioPlayerSettingsHelper$19;

    invoke-direct {v9, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$19;-><init>(Ljava/lang/Runnable;)V

    const-string v5, "Original Audio"

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v3, p0

    move-object/from16 v4, p2

    invoke-static/range {v3 .. v9}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1344
    return-void
.end method

.method private static populateQualitySection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 24

    .line 1300
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    const-string v2, "q0"

    invoke-static {v0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1301
    instance-of v3, v2, Ljava/util/List;

    if-eqz v3, :cond_a

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_8

    .line 1307
    :cond_0
    nop

    .line 1308
    nop

    .line 1309
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "e"

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1310
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1311
    nop

    .line 1312
    move v3, v6

    goto :goto_1

    .line 1314
    :cond_1
    goto :goto_0

    .line 1309
    :cond_2
    move v3, v7

    .line 1315
    :goto_1
    move v4, v7

    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_9

    .line 1316
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    .line 1317
    const-string v9, "d"

    invoke-static {v8, v9}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 1318
    const-string v10, "Auto"

    if-eqz v9, :cond_3

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    move-object v13, v9

    goto :goto_3

    :cond_3
    move-object v13, v10

    .line 1319
    :goto_3
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v8, v5}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    if-nez v3, :cond_4

    if-nez v4, :cond_4

    goto :goto_4

    :cond_4
    move v15, v7

    goto :goto_5

    :cond_5
    :goto_4
    move v15, v6

    .line 1320
    :goto_5
    invoke-virtual {v13}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "1080"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_6

    const-string v9, "Full HD"

    move-object v14, v9

    goto :goto_7

    .line 1321
    :cond_6
    invoke-virtual {v13}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string v11, "720"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v9, "HD"

    move-object v14, v9

    goto :goto_7

    .line 1322
    :cond_7
    invoke-virtual {v13, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v9, "Recommended for best experience"

    goto :goto_6

    :cond_8
    const/4 v9, 0x0

    :goto_6
    move-object v14, v9

    .line 1323
    :goto_7
    new-instance v9, Lapp/patches/ui/JioPlayerSettingsHelper$18;

    invoke-direct {v9, v0, v8, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$18;-><init>(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Runnable;)V

    const/16 v16, 0x0

    move-object/from16 v11, p0

    move-object/from16 v12, p2

    move-object/from16 v17, v9

    invoke-static/range {v11 .. v17}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1315
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1334
    :cond_9
    return-void

    .line 1302
    :cond_a
    :goto_8
    new-instance v0, Lapp/patches/ui/JioPlayerSettingsHelper$17;

    invoke-direct {v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$17;-><init>(Ljava/lang/Runnable;)V

    const-string v19, "Auto"

    const-string v20, "Recommended"

    const/16 v21, 0x1

    const/16 v22, 0x0

    move-object/from16 v17, p0

    move-object/from16 v18, p2

    move-object/from16 v23, v0

    invoke-static/range {v17 .. v23}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1305
    return-void
.end method

.method private static populateSpeedSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 12

    .line 1464
    invoke-static {p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->getCurrentSpeed(Landroid/view/View;)F

    move-result v0

    .line 1465
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lapp/patches/ui/JioPlayerSettingsHelper;->SPEED_VALUES:[F

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 1466
    sget-object v3, Lapp/patches/ui/JioPlayerSettingsHelper;->SPEED_VALUES:[F

    aget v3, v3, v2

    .line 1467
    sub-float v4, v0, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3ca3d70a    # 0.02f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_0

    const/4 v4, 0x1

    move v9, v4

    goto :goto_1

    :cond_0
    move v9, v1

    .line 1468
    :goto_1
    sget-object v4, Lapp/patches/ui/JioPlayerSettingsHelper;->SPEED_LABELS:[Ljava/lang/String;

    aget-object v7, v4, v2

    new-instance v11, Lapp/patches/ui/JioPlayerSettingsHelper$24;

    invoke-direct {v11, p1, v3, p3}, Lapp/patches/ui/JioPlayerSettingsHelper$24;-><init>(Landroid/view/View;FLjava/lang/Runnable;)V

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v5, p0

    move-object v6, p2

    invoke-static/range {v5 .. v11}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1465
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1479
    :cond_1
    return-void
.end method

.method private static populateSubtitleSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V
    .locals 15

    .line 1379
    move-object/from16 v0, p3

    if-eqz p4, :cond_0

    const-string v1, "SUBTITLES"

    move-object/from16 v3, p2

    invoke-static {p0, v3, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->addSectionTitle(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object/from16 v3, p2

    .line 1380
    :goto_0
    move-object/from16 v2, p1

    invoke-static {v2}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_online_sub_ctrl

    invoke-static {v2}, Lapp/patches/ui/OfflinePlayerBridge;->resolveSubCtrl(Landroid/view/View;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_after_sub_ctrl

    :cond_online_sub_ctrl
    const-string v1, "d0"

    invoke-static {v2, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1381
    const-string v2, "h"

    invoke-static {v1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    :goto_after_sub_ctrl

    .line 1382
    const-string v2, "l"

    invoke-static {v1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1383
    const-string v4, "H"

    invoke-static {v1, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1384
    if-eqz v4, :cond_1

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    const-string v4, ""

    :goto_1
    move-object v9, v4

    .line 1385
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v4, :cond_3

    const-string v4, "Off"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v4, v11

    goto :goto_3

    :cond_3
    :goto_2
    move v4, v10

    .line 1387
    :goto_3
    instance-of v5, v2, Ljava/util/List;

    if-eqz v5, :cond_4

    check-cast v2, Ljava/util/List;

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    :goto_4
    move-object v12, v2

    .line 1388
    const-string v13, "f"

    if-eqz v12, :cond_6

    .line 1389
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1390
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v13}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1391
    nop

    .line 1392
    move v6, v11

    goto :goto_6

    .line 1394
    :cond_5
    goto :goto_5

    .line 1397
    :cond_6
    move v6, v4

    :goto_6
    new-instance v8, Lapp/patches/ui/JioPlayerSettingsHelper$21;

    invoke-direct {v8, v1, v12, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$21;-><init>(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Runnable;)V

    const-string v4, "Off"

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1420
    move v14, v6

    if-eqz v12, :cond_c

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c

    .line 1421
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_7
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1422
    const-string v3, "b"

    invoke-static {v2, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1423
    if-nez v3, :cond_7

    goto :goto_7

    .line 1424
    :cond_7
    const-string v4, "getId"

    invoke-static {v3, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1425
    const-string v5, "getLanName"

    invoke-static {v3, v5}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1426
    const-string v6, "getName"

    invoke-static {v3, v6}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1427
    if-eqz v5, :cond_8

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_8

    .line 1428
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    .line 1429
    :cond_8
    if-eqz v3, :cond_9

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    :cond_9
    const-string v3, "Subtitle"

    .line 1430
    :goto_8
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v13}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    if-nez v14, :cond_a

    if-eqz v4, :cond_a

    .line 1431
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_9

    :cond_a
    move v6, v11

    goto :goto_a

    :cond_b
    :goto_9
    move v6, v10

    .line 1433
    :goto_a
    new-instance v8, Lapp/patches/ui/JioPlayerSettingsHelper$22;

    invoke-direct {v8, v1, v2, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$22;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Runnable;)V

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, v3

    move-object/from16 v3, p2

    invoke-static/range {v2 .. v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1445
    goto :goto_7

    .line 1448
    :cond_c
    new-instance v8, Lapp/patches/ui/JioPlayerSettingsHelper$23;

    invoke-direct {v8, v0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$23;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    const-string v4, "Search & Sync Subtitles  \u203a"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    move-object/from16 v3, p2

    invoke-static/range {v2 .. v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->addOptionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)V

    .line 1460
    return-void
.end method

.method private static refreshEpisodeNav(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 5

    .line 955
    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return-void

    .line 956
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->resolveEpisodeState(Landroid/view/View;)Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;

    move-result-object p0

    .line 957
    if-eqz p0, :cond_9

    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    goto :goto_5

    .line 962
    :cond_1
    iget v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->currentIndex:I

    .line 963
    const/4 v2, 0x0

    if-lez v0, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    move v3, v2

    .line 964
    :goto_0
    iget-object p0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->list:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ltz v0, :cond_3

    sub-int/2addr p0, v1

    if-ge v0, p0, :cond_4

    goto :goto_1

    :cond_3
    if-le p0, v1, :cond_4

    :goto_1
    goto :goto_2

    :cond_4
    move v1, v2

    .line 965
    :goto_2
    const/high16 p0, 0x3f800000    # 1.0f

    const v0, 0x3ec28f5c    # 0.38f

    if-eqz p1, :cond_6

    .line 966
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 967
    if-eqz v3, :cond_5

    move v4, p0

    goto :goto_3

    :cond_5
    move v4, v0

    :goto_3
    invoke-virtual {p1, v4}, Landroid/view/View;->setAlpha(F)V

    .line 968
    invoke-virtual {p1, v3}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setClickable(Z)V

    .line 970
    :cond_6
    if-eqz p2, :cond_8

    .line 971
    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 972
    if-eqz v1, :cond_7

    goto :goto_4

    :cond_7
    move p0, v0

    :goto_4
    invoke-virtual {p2, p0}, Landroid/view/View;->setAlpha(F)V

    .line 973
    invoke-virtual {p2, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setClickable(Z)V

    .line 975
    :cond_8
    return-void

    .line 958
    :cond_9
    :goto_5
    const/4 p0, 0x0

    const v0, 0x3ec28f5c    # 0.38f

    if-eqz p1, :cond_a

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setClickable(Z)V

    .line 959
    :cond_a
    if-eqz p2, :cond_b

    invoke-virtual {p2, p0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p2, p0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p2, p0}, Landroid/view/View;->setClickable(Z)V

    .line 960
    :cond_b
    return-void
.end method

.method private static resolveEpisodeState(Landroid/view/View;)Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;
    .locals 8

    .line 927
    const-string v0, "f"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "c0"

    invoke-static {p0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 928
    if-nez p0, :cond_0

    return-object v1

    .line 929
    :cond_0
    const-string v2, "a"

    invoke-static {p0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 930
    if-nez p0, :cond_1

    return-object v1

    .line 931
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "S0"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 932
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 933
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 934
    if-nez p0, :cond_2

    return-object v1

    .line 936
    :cond_2
    const-string v2, "s"

    invoke-static {p0, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 937
    const-string v3, "x"

    invoke-static {p0, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 938
    invoke-static {v2, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 939
    invoke-static {v3, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 940
    instance-of v3, v2, Ljava/util/List;

    if-nez v3, :cond_3

    return-object v1

    .line 941
    :cond_3
    check-cast v2, Ljava/util/List;

    .line 942
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    return-object v1

    .line 944
    :cond_4
    new-instance v3, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;

    invoke-direct {v3, v1}, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;-><init>(Lapp/patches/ui/JioPlayerSettingsHelper$1;)V

    .line 945
    iput-object p0, v3, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->viewModel:Ljava/lang/Object;

    .line 946
    iput-object v2, v3, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->list:Ljava/util/List;

    .line 947
    if-eqz v0, :cond_5

    invoke-interface {v2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    goto :goto_0

    :cond_5
    const/4 p0, -0x1

    :goto_0
    iput p0, v3, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->currentIndex:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 948
    return-object v3

    .line 949
    :catchall_0
    move-exception p0

    .line 950
    return-object v1
.end method

.method private static resolveSkipBadge(Landroid/view/View;ZZ)Landroid/view/View;
    .locals 0

    .line 642
    if-eqz p2, :cond_0

    const-string p2, "tv_skip_forward_badge"

    goto :goto_0

    :cond_0
    const-string p2, "tv_skip_backward_badge"

    .line 643
    :goto_0
    if-eqz p1, :cond_1

    const-string p1, "centerControlLayout"

    goto :goto_1

    :cond_1
    const-string p1, "layout_middle"

    :goto_1
    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 644
    if-eqz p1, :cond_2

    .line 645
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 646
    if-eqz p1, :cond_2

    return-object p1

    .line 648
    :cond_2
    invoke-virtual {p0, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3

    .line 139
    if-nez p0, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 141
    :goto_0
    if-eqz v0, :cond_1

    .line 143
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 144
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 145
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    return-void

    .line 147
    :catchall_0
    move-exception v1

    .line 148
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 149
    goto :goto_0

    .line 151
    :cond_1
    return-void
.end method

.method public static showLandscapeOverlay(Landroid/view/View;I)V
    .locals 17

    .line 1033
    move-object/from16 v7, p0

    instance-of v0, v7, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 1034
    :cond_0
    move-object v9, v7

    check-cast v9, Landroid/view/ViewGroup;

    .line 1035
    const-string v0, "jio_player_settings_overlay"

    invoke-virtual {v9, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 1036
    if-eqz v1, :cond_1

    invoke-virtual {v9, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1038
    :cond_1
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 1039
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1040
    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 1041
    const v0, -0x13f7f5f0

    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1042
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1043
    invoke-virtual {v10, v11}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 1044
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-static {v6, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 1046
    new-instance v8, Lapp/patches/ui/JioPlayerSettingsHelper$11;

    invoke-direct {v8, v9, v10}, Lapp/patches/ui/JioPlayerSettingsHelper$11;-><init>(Landroid/view/ViewGroup;Landroid/widget/FrameLayout;)V

    .line 1052
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1053
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1054
    const/high16 v1, 0x42100000    # 36.0f

    invoke-static {v6, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1055
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v6, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v6, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1056
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v1, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1059
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1060
    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1061
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1062
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1063
    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {v6, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1062
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1065
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1066
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1067
    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1068
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1070
    invoke-static {v6, v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->buildCloseButton(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1071
    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {v6, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v6, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1070
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1073
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1074
    const v2, 0x24ffffff

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1075
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1076
    invoke-static {v6, v15}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-direct {v2, v12, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1075
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1078
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1079
    invoke-virtual {v1, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1080
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1082
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v6, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1083
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1085
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1086
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1087
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v12, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1090
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v3, "Quality"

    aput-object v3, v1, v13

    const-string v3, "Audio & Subtitles"

    aput-object v3, v1, v11

    const-string v3, "Playback Speed"

    const/4 v4, 0x2

    aput-object v3, v1, v4

    .line 1091
    new-array v3, v0, [Landroid/widget/TextView;

    .line 1092
    new-array v2, v0, [Landroid/view/View;

    .line 1093
    move/from16 v0, p1

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v13, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v9}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v16

    if-eqz v16, :cond_l_tab_ok

    if-nez v0, :cond_l_tab_ok

    const/4 v0, 0x1

    :cond_l_tab_ok
    filled-new-array {v0}, [I

    move-result-object v0

    .line 1095
    move/from16 v16, v4

    move-object v4, v2

    move-object v2, v0

    new-instance v0, Lapp/patches/ui/JioPlayerSettingsHelper$12;

    const/4 v13, -0x2

    const/4 v15, 0x3

    invoke-direct/range {v0 .. v8}, Lapp/patches/ui/JioPlayerSettingsHelper$12;-><init>([Ljava/lang/String;[I[Landroid/widget/TextView;[Landroid/view/View;Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1115
    const/4 v5, 0x0

    :goto_0
    if-ge v5, v15, :cond_2

    .line 1116
    nop

    .line 1117
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1118
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1119
    const/16 v8, 0x51

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1120
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1122
    const/high16 v11, 0x41e00000    # 28.0f

    invoke-static {v6, v11}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1124
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1125
    aget-object v15, v1, v5

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1126
    const/high16 v15, 0x41700000    # 15.0f

    const/4 v12, 0x2

    invoke-virtual {v11, v12, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1127
    const/16 v15, 0x11

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1128
    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v6, v15}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v6, v15}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v6, v13}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v13

    move-object/from16 p0, v1

    const/4 v1, 0x0

    invoke-virtual {v11, v12, v1, v15, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1129
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v12, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1132
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1133
    const/4 v15, -0x1

    invoke-virtual {v12, v15}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1134
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 1135
    const/high16 v13, 0x40200000    # 2.5f

    invoke-static {v6, v13}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v1, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1134
    invoke-virtual {v7, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1137
    if-nez v5, :cond_l_enable_tab

    invoke-static {v9}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_l_enable_tab

    invoke-static {v7, v11}, Lapp/patches/ui/OfflinePlayerBridge;->disableTab(Landroid/view/View;Landroid/widget/TextView;)V

    goto :goto_l_tab_done

    :cond_l_enable_tab
    new-instance v1, Lapp/patches/ui/JioPlayerSettingsHelper$13;

    invoke-direct {v1, v2, v5, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$13;-><init>([IILjava/lang/Runnable;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_l_tab_done

    .line 1143
    aput-object v11, v3, v5

    .line 1144
    aput-object v12, v4, v5

    .line 1145
    invoke-virtual {v14, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1115
    add-int/lit8 v5, v5, 0x1

    const/4 v11, 0x1

    move-object/from16 v1, p0

    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v15, 0x3

    goto/16 :goto_0

    .line 1148
    :cond_2
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1149
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v15, -0x1

    invoke-direct {v0, v15, v15}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1151
    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 1152
    invoke-virtual {v10}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1153
    return-void
.end method

.method private static showPortraitBottomSheet(Landroid/view/View;I)V
    .locals 0

    invoke-static {p0, p1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->showPortraitSettings(Landroid/view/View;I)V

    return-void
.end method

.method public static stepEpisode(Landroid/view/View;I)V
    .locals 8

    .line 978
    if-nez p0, :cond_0

    return-void

    .line 979
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->resolveEpisodeState(Landroid/view/View;)Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;

    move-result-object v0

    .line 980
    if-eqz v0, :cond_6

    iget-object v1, v0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->list:Ljava/util/List;

    if-eqz v1, :cond_6

    iget-object v1, v0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 981
    iget v1, v0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->currentIndex:I

    .line 982
    const/4 v2, 0x0

    if-gez v1, :cond_1

    move v1, v2

    .line 983
    :cond_1
    add-int/2addr v1, p1

    .line 984
    if-gez v1, :cond_2

    .line 985
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Already on first episode"

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 986
    return-void

    .line 988
    :cond_2
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_3

    .line 989
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Already on last episode"

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 990
    return-void

    .line 992
    :cond_3
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->list:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 994
    :try_start_0
    iget-object v3, v0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->viewModel:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    :goto_0
    if-ge v2, v4, :cond_5

    aget-object v5, v3, v2

    .line 995
    const-string v6, "C"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_4

    .line 996
    iget-object v0, v0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->viewModel:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 997
    return-void

    .line 994
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1000
    :catchall_0
    move-exception v0

    :cond_5
    nop

    .line 1002
    :cond_6
    if-lez p1, :cond_7

    .line 1003
    const-string p1, "c0"

    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1004
    const-string p1, "a"

    invoke-static {p0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1006
    :cond_7
    return-void
.end method

.method public static syncEpisodeStripVisibility(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 897
    if-nez p0, :cond_0

    return-void

    .line 898
    :cond_0
    nop

    .line 899
    const/4 v0, 0x0

    if-eqz p1, :cond_not_restricted

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "isFamilyModeIntercept"

    invoke-static {p1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {p0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->syncRestrictedScrollLock(Landroid/view/View;Z)V

    if-eqz v1, :cond_not_restricted

    const-string v1, "resourceDetectorGroup"

    invoke-static {p0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_not_restricted

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    const/16 v1, 0x8

    const/4 p1, 0x0

    goto :goto_share

    :cond_not_restricted
    if-nez p1, :cond_has_subj

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->syncRestrictedScrollLock(Landroid/view/View;Z)V

    :cond_has_subj
    if-eqz p2, :cond_1

    .line 900
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "isSeries"

    invoke-static {p2, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_0

    .line 901
    :cond_1
    if-eqz p1, :cond_2

    .line 902
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "isTvType"

    invoke-static {p1, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_0

    .line 901
    :cond_2
    move p1, v0

    .line 905
    :goto_0
    const-string p2, "resourceDetectorGroup"

    invoke-static {p0, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 906
    const/16 v1, 0x8

    if-eqz p2, :cond_4

    .line 907
    if-eqz p1, :cond_3

    move v2, v0

    goto :goto_1

    :cond_3
    move v2, v1

    :goto_1
    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 909
    :cond_4
    :goto_share
    const-string p2, "tv_share"

    invoke-static {p0, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 910
    if-eqz p0, :cond_6

    .line 911
    if-eqz p1, :cond_5

    goto :goto_2

    :cond_5
    move v0, v1

    :goto_2
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 913
    :cond_6
    return-void
.end method

.method private static triggerIntegratedSkip(Landroid/view/View;ZZ)V
    .locals 6

    .line 501
    :try_start_0
    const-string v0, "com.transsion.player.longvideo.ui.DoubleTapHelper"

    .line 502
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 501
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 503
    const-string v1, "onDoubleTapSkip"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Object;

    aput-object v4, v3, v2

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 504
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p0, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 505
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 506
    const/4 v0, -0x1

    invoke-static {p0, p1, p2, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->triggerIntegratedSkip(Landroid/view/View;ZZI)V

    .line 507
    return-void
.end method

.method private static triggerIntegratedSkip(Landroid/view/View;ZZI)V
    .locals 15

    .line 511
    move/from16 v1, p1

    move/from16 v2, p3

    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->isLandscapePlayer(Landroid/view/View;)Z

    move-result v3

    .line 512
    const-string v4, "ivForward"

    const-string v5, "ivBackward"

    const-string v6, "iv_middle_screen_change"

    const-string v7, "iv_float"

    if-eqz v3, :cond_1

    .line 513
    if-eqz v1, :cond_0

    move-object v8, v4

    goto :goto_0

    :cond_0
    move-object v8, v5

    goto :goto_0

    .line 514
    :cond_1
    if-eqz v1, :cond_2

    move-object v8, v6

    goto :goto_0

    :cond_2
    move-object v8, v7

    .line 512
    :goto_0
    invoke-static {p0, v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 515
    if-eqz v1, :cond_3

    const-string v9, "tv_skip_backward_badge"

    goto :goto_1

    :cond_3
    const-string v9, "tv_skip_forward_badge"

    :goto_1
    invoke-virtual {p0, v9}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v9

    .line 516
    invoke-static {p0, v3, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->resolveSkipBadge(Landroid/view/View;ZZ)Landroid/view/View;

    move-result-object v10

    .line 517
    if-nez v8, :cond_4

    return-void

    .line 520
    :cond_4
    if-eqz v9, :cond_5

    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v11

    if-nez v11, :cond_5

    .line 521
    invoke-virtual {v9}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 522
    const/16 v11, 0x8

    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    .line 525
    :cond_5
    sget-object v9, Lapp/patches/ui/JioPlayerSettingsHelper;->sSkipSessions:Ljava/util/WeakHashMap;

    invoke-virtual {v9, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;

    .line 526
    if-nez v9, :cond_6

    .line 527
    new-instance v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;

    const/4 v11, 0x0

    invoke-direct {v9, v11}, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;-><init>(Lapp/patches/ui/JioPlayerSettingsHelper$1;)V

    .line 528
    sget-object v11, Lapp/patches/ui/JioPlayerSettingsHelper;->sSkipSessions:Ljava/util/WeakHashMap;

    invoke-virtual {v11, p0, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 530
    :cond_6
    iget-object v11, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->hideRunnable:Ljava/lang/Runnable;

    if-eqz v11, :cond_7

    .line 531
    sget-object v11, Lapp/patches/ui/JioPlayerSettingsHelper;->sHandler:Landroid/os/Handler;

    iget-object v12, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->hideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v11, v12}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 534
    :cond_7
    iget-boolean v11, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->forward:Z

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-ne v11, v1, :cond_8

    iget v11, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->totalSeconds:I

    if-lez v11, :cond_8

    move v11, v12

    goto :goto_2

    :cond_8
    move v11, v13

    .line 535
    :goto_2
    if-lez v2, :cond_9

    .line 536
    iput v2, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->totalSeconds:I

    goto :goto_3

    .line 538
    :cond_9
    const/16 v2, 0xa

    if-eqz v11, :cond_a

    iget v11, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->totalSeconds:I

    add-int/2addr v2, v11

    :cond_a
    iput v2, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->totalSeconds:I

    .line 540
    :goto_3
    iput-boolean v1, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->forward:Z

    .line 543
    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_c

    invoke-virtual {v8}, Landroid/view/View;->getAlpha()F

    move-result v2

    const/high16 v11, 0x3e800000    # 0.25f

    cmpg-float v2, v2, v11

    if-gez v2, :cond_b

    goto :goto_4

    :cond_b
    move v2, v13

    goto :goto_5

    :cond_c
    :goto_4
    move v2, v12

    .line 544
    :goto_5
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    if-eqz v2, :cond_d

    .line 545
    iput-boolean v12, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->revealedTempButton:Z

    .line 546
    invoke-virtual {v8, v13}, Landroid/view/View;->setVisibility(I)V

    .line 547
    invoke-virtual {v8, v14}, Landroid/view/View;->setAlpha(F)V

    .line 548
    invoke-virtual {v8}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v11, 0x6e

    invoke-virtual {v2, v11, v12}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_6

    .line 549
    :cond_d
    if-nez p2, :cond_e

    .line 550
    iput-boolean v13, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->revealedTempButton:Z

    .line 554
    :cond_e
    :goto_6
    invoke-virtual {v8}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 555
    if-eqz v1, :cond_f

    const/high16 v2, 0x41900000    # 18.0f

    goto :goto_7

    :cond_f
    const/high16 v2, -0x3e700000    # -18.0f

    .line 556
    :goto_7
    invoke-virtual {v8, v14}, Landroid/view/View;->setRotation(F)V

    .line 557
    const v11, 0x3f6b851f    # 0.92f

    invoke-virtual {v8, v11}, Landroid/view/View;->setScaleX(F)V

    .line 558
    invoke-virtual {v8, v11}, Landroid/view/View;->setScaleY(F)V

    .line 559
    invoke-virtual {v8}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v11

    .line 560
    invoke-virtual {v11, v2}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 561
    const v11, 0x3f8ccccd    # 1.1f

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 562
    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 563
    const-wide/16 v11, 0x6e

    invoke-virtual {v2, v11, v12}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v11, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v11}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 564
    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v11, Lapp/patches/ui/JioPlayerSettingsHelper$8;

    invoke-direct {v11, v8}, Lapp/patches/ui/JioPlayerSettingsHelper$8;-><init>(Landroid/view/View;)V

    .line 565
    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 576
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 579
    instance-of v2, v10, Landroid/widget/TextView;

    if-eqz v2, :cond_13

    .line 580
    move-object v2, v10

    check-cast v2, Landroid/widget/TextView;

    .line 581
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_10

    const-string v12, "+"

    goto :goto_8

    :cond_10
    const-string v12, "-"

    :goto_8
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->totalSeconds:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "s"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 582
    invoke-virtual {v2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 583
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v11

    if-eqz v11, :cond_12

    .line 584
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 585
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setAlpha(F)V

    .line 586
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    if-eqz v1, :cond_11

    const/high16 v12, -0x3f400000    # -6.0f

    goto :goto_9

    :cond_11
    const/high16 v12, 0x40c00000    # 6.0f

    :goto_9
    invoke-static {v11, v12}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 587
    invoke-virtual {v2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 588
    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 589
    invoke-virtual {v2, v14}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 590
    const-wide/16 v11, 0x78

    invoke-virtual {v2, v11, v12}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v11, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v11}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 591
    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 592
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_a

    .line 595
    :cond_12
    const v11, 0x3f8f5c29    # 1.12f

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setScaleX(F)V

    .line 596
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setScaleY(F)V

    .line 597
    invoke-virtual {v2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v11, 0x82

    invoke-virtual {v2, v11, v12}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 601
    :cond_13
    :goto_a
    nop

    .line 602
    if-eqz v3, :cond_14

    .line 603
    if-eqz v1, :cond_16

    move-object v4, v5

    goto :goto_b

    .line 604
    :cond_14
    if-eqz v1, :cond_15

    move-object v4, v7

    goto :goto_b

    :cond_15
    move-object v4, v6

    .line 602
    :cond_16
    :goto_b
    invoke-static {p0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    .line 606
    iget-boolean v0, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->revealedTempButton:Z

    .line 610
    new-instance v0, Lapp/patches/ui/JioPlayerSettingsHelper$9;

    invoke-direct {v0, v9, v10, v8}, Lapp/patches/ui/JioPlayerSettingsHelper$9;-><init>(Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;Landroid/view/View;Landroid/view/View;)V

    iput-object v0, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->hideRunnable:Ljava/lang/Runnable;

    .line 638
    sget-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->sHandler:Landroid/os/Handler;

    iget-object v1, v9, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;->hideRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3b6

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 639
    return-void
.end method

.method private static unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 116
    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 117
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 118
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 120
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getSafeLandscapeSliderMargin(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;Z)I
    .locals 4

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x42880000    # 68.0f

    invoke-static {p0, v1}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    if-eqz p2, :cond_layout_dir

    invoke-virtual {p2}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_layout_dir

    xor-int/lit8 p3, p3, 0x1

    :cond_layout_dir
    const/4 v1, 0x0

    if-eqz p2, :cond_try_view_insets

    invoke-virtual {p2}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p2

    goto :goto_check_insets

    :cond_try_view_insets
    const/4 p2, 0x0

    :goto_check_insets
    if-nez p2, :cond_have_insets

    if-eqz p1, :cond_have_insets

    invoke-virtual {p1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p2

    :cond_have_insets
    if-eqz p2, :cond_done

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt p1, v2, :cond_api28

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr p1, v1

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    if-eqz p3, :cond_api30_left

    iget v1, p1, Landroid/graphics/Insets;->right:I

    goto :goto_0

    :cond_api30_left
    iget v1, p1, Landroid/graphics/Insets;->left:I

    :goto_0
    goto :cond_done

    :cond_api28
    if-eqz p3, :cond_stable_left

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v1

    goto :goto_1

    :cond_stable_left
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v1

    :goto_1
    const/16 v2, 0x1c

    if-lt p1, v2, :cond_done

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    if-eqz p1, :cond_done

    if-eqz p3, :cond_cutout_left

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result p1

    goto :goto_2

    :cond_cutout_left
    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result p1

    :goto_2
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_done
    add-int/2addr v1, v0

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static updateBrightnessVolume(Landroid/view/View;Landroid/view/ViewGroup;ZI)V
    .locals 10

    .line 656
    if-eqz p0, :cond_13

    if-nez p1, :cond_0

    goto/16 :goto_e

    .line 657
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 658
    const/16 v1, 0x64

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v1, 0x0

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 661
    move-object/from16 v8, p1

    invoke-static {v8}, Lapp/patches/ui/PlayerV2FixesHelper;->isLandscape(Landroid/view/View;)Z

    move-result p1

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 662
    :goto_0
    invoke-static {v0, p0, v8, p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->getSafeLandscapeSliderMargin(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;Z)I

    move-result v3

    .line 663
    const/high16 p1, 0x42ec0000    # 118.0f

    invoke-static {v0, p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 665
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 666
    instance-of v5, v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    if-eqz v5, :cond_7

    .line 667
    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 668
    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 669
    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 670
    if-eqz p2, :cond_4

    const v5, 0x800005

    goto :goto_3

    :cond_4
    const v5, 0x800003

    :goto_3
    or-int/lit8 v5, v5, 0x10

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 671
    iput v1, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 672
    iput v1, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 673
    if-eqz p2, :cond_5

    move v5, v1

    goto :goto_4

    :cond_5
    move v5, v3

    :goto_4
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 674
    if-eqz p2, :cond_6

    goto :goto_5

    :cond_6
    move v3, v1

    :goto_5
    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 675
    invoke-virtual {p0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9

    .line 676
    :cond_7
    instance-of v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    if-eqz v5, :cond_c

    .line 677
    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    .line 678
    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->width:I

    .line 679
    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->height:I

    .line 680
    iput v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->i:I

    .line 681
    iput v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->l:I

    .line 682
    const/4 v5, -0x1

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->e:I

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->h:I

    if-eqz p2, :cond_8

    move v7, v5

    goto :goto_6

    :cond_8
    move v7, v1

    :goto_6
    iput v7, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->t:I

    .line 683
    if-eqz p2, :cond_9

    move v5, v1

    :cond_9
    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->v:I

    .line 684
    iput v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->topMargin:I

    .line 685
    iput v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;->bottomMargin:I

    .line 686
    if-eqz p2, :cond_a

    move v5, v1

    goto :goto_7

    :cond_a
    move v5, v3

    :goto_7
    invoke-virtual {v4, v5}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->setMarginStart(I)V

    .line 687
    if-eqz p2, :cond_b

    goto :goto_8

    :cond_b
    move v3, v1

    :goto_8
    invoke-virtual {v4, v3}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->setMarginEnd(I)V

    .line 688
    invoke-virtual {p0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a

    .line 676
    :cond_c
    :goto_9
    nop

    .line 692
    :goto_a
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 693
    invoke-virtual {p0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 694
    instance-of v3, p0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_12

    .line 695
    check-cast p0, Landroid/view/ViewGroup;

    .line 696
    move v3, v1

    :goto_b
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const-string v5, "jio_bv_vertical_widget"

    if-ge v3, v4, :cond_e

    .line 697
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 698
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    .line 699
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 696
    :cond_d
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 702
    :cond_e
    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 706
    instance-of v4, v3, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_f

    .line 707
    check-cast v3, Landroid/widget/LinearLayout;

    .line 708
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    .line 709
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;

    goto :goto_c

    .line 711
    :cond_f
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 712
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 713
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 714
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 715
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v0, v7}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v7}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v3, v5, v8, v9, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 717
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 718
    const/high16 v7, 0x66000000

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 719
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v0, v7}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 720
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 722
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 723
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {v0, v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 724
    invoke-static {v0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 725
    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 727
    new-instance v4, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;

    invoke-direct {v4, v0}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;-><init>(Landroid/content/Context;)V

    .line 728
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v0, v8}, Lapp/patches/ui/JioPlayerSettingsHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-direct {v7, v0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 729
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v4

    move-object p0, v5

    .line 732
    :goto_c
    invoke-virtual {v0}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 733
    iget v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v5, p1, :cond_10

    .line 734
    iput p1, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 735
    invoke-virtual {v0, v4}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 737
    :cond_10
    new-instance p1, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;

    if-nez p3, :cond_11

    goto :goto_d

    :cond_11
    move v2, v1

    :goto_d
    invoke-direct {p1, p2, v2}, Lapp/patches/ui/JioPlayerSettingsHelper$GestureGlyphDrawable;-><init>(ZZ)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 738
    invoke-virtual {v0, p3}, Lapp/patches/ui/JioPlayerSettingsHelper$VerticalSliderView;->setProgress(I)V

    .line 739
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 741
    :cond_12
    return-void

    .line 656
    :cond_13
    :goto_e
    return-void
.end method

.method public static updatePlayPauseIcon(Landroid/view/View;ZZ)V
    .locals 0

    invoke-static {p0, p1, p2}, Lapp/patches/ui/PlayerV2FixesHelper;->updatePlayPauseIcon(Landroid/view/View;ZZ)V

    return-void
.end method

.method private static updateSpeedLabel(Landroid/view/View;F)V
    .locals 2

    invoke-static {p0}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_online_upd_speed

    invoke-static {p0, p1}, Lapp/patches/ui/OfflinePlayerBridge;->updateSpeedLabel(Landroid/view/View;F)V

    return-void

    :cond_online_upd_speed
    .line 196
    sget-object v0, Lapp/patches/ui/JioPlayerSettingsHelper;->sPlayerSpeeds:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    const-string v0, "tv_play_speed"

    invoke-static {p0, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 198
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 199
    check-cast p0, Landroid/widget/TextView;

    .line 200
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Speed  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lapp/patches/ui/JioPlayerSettingsHelper;->formatSpeedShort(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    :cond_0
    return-void
.end method
