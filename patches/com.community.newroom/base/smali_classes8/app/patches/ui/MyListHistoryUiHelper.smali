.class public final Lapp/patches/ui/MyListHistoryUiHelper;
.super Ljava/lang/Object;
.source "MyListHistoryUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/MyListHistoryUiHelper$BackChevronView;
    }
.end annotation


# static fields
.field private static final COLOR_CRIMSON:I = -0x1af6ec

.field private static final COLOR_CRIMSON_SOFT:I = -0xbac6

.field private static final COLOR_TEXT_PRIMARY:I = -0xa0a09

.field private static final COLOR_TEXT_SECONDARY:I = -0x67675e

.field private static final DEFAULT_DARK_CANVAS:I = -0xf4f4f1

.field private static final KEY_BOUNCE_ATTACHED:I = 0x5f4d4b21

.field private static final PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

.field private static final PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 44
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/MyListHistoryUiHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    .line 45
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3fe66666    # 1.8f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/MyListHistoryUiHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    return-void
.end method

.method static synthetic access$000()Landroid/view/animation/DecelerateInterpolator;
    .locals 1

    .line 35
    sget-object v0, Lapp/patches/ui/MyListHistoryUiHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    return-object v0
.end method

.method static synthetic access$100()Landroid/view/animation/OvershootInterpolator;
    .locals 1

    .line 35
    sget-object v0, Lapp/patches/ui/MyListHistoryUiHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-object v0
.end method

.method public static applyHeaderChrome(Landroid/app/Activity;Landroid/view/View;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)V
    .locals 16

    .line 359
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    const-string v4, "sans-serif-medium"

    const-string v5, "miku_list_header"

    if-nez v0, :cond_0

    .line 360
    return-void

    .line 362
    :cond_0
    if-eqz v1, :cond_1

    move-object v6, v1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 363
    :goto_0
    if-eqz v6, :cond_c

    instance-of v7, v0, Landroid/view/ViewGroup;

    if-nez v7, :cond_2

    goto/16 :goto_6

    .line 367
    :cond_2
    :try_start_0
    move-object v7, v0

    check-cast v7, Landroid/view/ViewGroup;

    .line 368
    invoke-static {v6}, Lapp/patches/ui/MyListHistoryUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v0

    .line 369
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 370
    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->setMinimumHeight(I)V

    .line 371
    const/4 v9, 0x4

    invoke-static {v6, v9}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v7, v10}, Landroid/view/ViewGroup;->setElevation(F)V

    .line 372
    invoke-virtual {v7, v8, v0, v8, v8}, Landroid/view/ViewGroup;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 375
    :try_start_1
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v10, "goneRightViewLayout"

    new-array v11, v8, [Ljava/lang/Class;

    invoke-virtual {v0, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 376
    new-array v10, v8, [Ljava/lang/Object;

    invoke-virtual {v0, v7, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 378
    goto :goto_1

    .line 377
    :catchall_0
    move-exception v0

    .line 380
    :goto_1
    :try_start_2
    invoke-virtual {v7, v5}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 381
    const-string v10, "miku_clear_btn"

    const-string v11, "miku_list_title"

    if-eqz v0, :cond_5

    .line 382
    :try_start_3
    invoke-virtual {v0, v11}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 383
    instance-of v4, v1, Landroid/widget/TextView;

    if-eqz v4, :cond_3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 384
    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    :cond_3
    invoke-virtual {v0, v10}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 387
    if-eqz v0, :cond_4

    if-eqz v3, :cond_4

    .line 388
    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 390
    :cond_4
    invoke-virtual {v7}, Landroid/view/ViewGroup;->bringToFront()V

    .line 391
    return-void

    .line 394
    :cond_5
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v12, 0x1

    sub-int/2addr v0, v12

    :goto_2
    const/4 v13, 0x0

    const/16 v14, 0x8

    if-ltz v0, :cond_7

    .line 395
    invoke-virtual {v7, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v15

    .line 396
    if-eqz v15, :cond_6

    .line 397
    invoke-virtual {v15, v14}, Landroid/view/View;->setVisibility(I)V

    .line 398
    invoke-virtual {v15, v8}, Landroid/view/View;->setClickable(Z)V

    .line 399
    invoke-virtual {v15, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 400
    invoke-virtual {v7, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 394
    :cond_6
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    .line 404
    :cond_7
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 405
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 406
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 407
    const/16 v5, 0x10

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 408
    invoke-static {v6, v14}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v6, v5}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v0, v15, v8, v9, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 410
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 411
    const/16 v15, 0x2c

    invoke-static {v6, v15}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v15

    .line 412
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    invoke-virtual {v9, v12}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 414
    invoke-virtual {v9, v12}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 415
    new-instance v13, Lapp/patches/ui/MyListHistoryUiHelper$1;

    invoke-direct {v13, v1}, Lapp/patches/ui/MyListHistoryUiHelper$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v9, v13}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 424
    new-instance v1, Lapp/patches/ui/MyListHistoryUiHelper$BackChevronView;

    invoke-direct {v1, v6}, Lapp/patches/ui/MyListHistoryUiHelper$BackChevronView;-><init>(Landroid/content/Context;)V

    .line 425
    const/16 v13, 0x16

    invoke-static {v6, v13}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v13

    .line 426
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x11

    invoke-direct {v15, v13, v13, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v1, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    invoke-static {v9}, Lapp/patches/ui/MyListHistoryUiHelper;->attachBackPressEffect(Landroid/view/View;)V

    .line 428
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 431
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 432
    if-eqz v2, :cond_8

    goto :goto_3

    :cond_8
    const-string v2, ""

    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    const v2, -0xa0a09

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 434
    const/high16 v2, 0x41980000    # 19.0f

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 435
    invoke-static {v4, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 436
    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 437
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 438
    const/4 v2, 0x6

    invoke-static {v6, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v6, v14}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v1, v2, v8, v9, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 439
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v2, v8, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 441
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 443
    if-eqz p3, :cond_b

    .line 444
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 445
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 446
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 447
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 448
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 449
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 450
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 451
    invoke-static {v6, v14}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v9, 0x4

    invoke-static {v6, v9}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v6, v5}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v6, v9}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v1, v2, v10, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 452
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 454
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 455
    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->isHindi()Z

    move-result v9

    if-eqz v9, :cond_9

    const-string v9, "\u0938\u093e\u092b\u093c \u0915\u0930\u0947\u0902"

    goto :goto_4

    :cond_9
    const-string v9, "Clear"

    :goto_4
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 456
    const v9, -0xbac6

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 457
    const/high16 v9, 0x41600000    # 14.0f

    invoke-virtual {v2, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 458
    invoke-static {v4, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 459
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 460
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 462
    invoke-static {v1}, Lapp/patches/ui/MyListHistoryUiHelper;->attachPressBounce(Landroid/view/View;)V

    .line 463
    if-eqz v3, :cond_a

    .line 464
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 466
    :cond_a
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 467
    const/16 v3, 0x24

    invoke-static {v6, v3}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v2, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 466
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 470
    :cond_b
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    .line 471
    const/16 v2, 0x34

    invoke-static {v6, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 470
    invoke-virtual {v7, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    invoke-virtual {v7}, Landroid/view/ViewGroup;->bringToFront()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 474
    goto :goto_5

    .line 473
    :catchall_1
    move-exception v0

    .line 475
    :goto_5
    return-void

    .line 364
    :cond_c
    :goto_6
    return-void
.end method

.method private static applyOledSurface(Landroid/content/Context;Landroid/view/View;Landroid/app/Activity;)V
    .locals 6

    .line 109
    invoke-static {p0}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveCanvasBg(Landroid/content/Context;)I

    move-result p0

    .line 110
    nop

    .line 112
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.OledModeHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 113
    const-string v2, "applySurface"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/view/View;

    aput-object v5, v4, v0

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 114
    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 115
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    move v0, v3

    .line 118
    :cond_0
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 119
    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    .line 120
    if-eqz v3, :cond_1

    .line 121
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    :cond_1
    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    :cond_2
    goto :goto_0

    .line 125
    :catchall_0
    move-exception p2

    .line 127
    :goto_0
    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    .line 128
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 130
    :cond_3
    return-void
.end method

.method private static attachBackPressEffect(Landroid/view/View;)V
    .locals 1

    .line 761
    if-nez p0, :cond_0

    .line 762
    return-void

    .line 764
    :cond_0
    new-instance v0, Lapp/patches/ui/MyListHistoryUiHelper$4;

    invoke-direct {v0}, Lapp/patches/ui/MyListHistoryUiHelper$4;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 787
    return-void
.end method

.method public static attachPressBounce(Landroid/view/View;)V
    .locals 5

    .line 721
    if-nez p0, :cond_0

    .line 722
    return-void

    .line 725
    :cond_0
    :try_start_0
    const-string v0, "app.patches.ui.DialogRedesignHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 726
    const-string v1, "attachPressBounce"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/view/View;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 727
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 728
    return-void

    .line 729
    :catchall_0
    move-exception v0

    .line 731
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4b21

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 732
    return-void

    .line 734
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 735
    new-instance v0, Lapp/patches/ui/MyListHistoryUiHelper$3;

    invoke-direct {v0}, Lapp/patches/ui/MyListHistoryUiHelper$3;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 758
    return-void
.end method

.method private static configureListAndRefresh(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;)V
    .locals 7

    .line 319
    invoke-static {p0}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveDefaultDarkCanvas(Landroid/content/Context;)I

    move-result v0

    .line 320
    invoke-static {p0}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveCanvasBg(Landroid/content/Context;)I

    move-result v1

    .line 321
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz p3, :cond_1

    .line 322
    invoke-virtual {p3, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 323
    const/16 v4, 0x40

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    add-int/2addr v4, p1

    const/16 v5, 0x18

    invoke-static {p0, v5}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p3, v3, v4, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 324
    instance-of v4, p3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_0

    .line 325
    move-object v4, p3

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 327
    :cond_0
    invoke-virtual {p3, v2}, Landroid/view/View;->setOverScrollMode(I)V

    .line 328
    invoke-virtual {p3, v3}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    .line 330
    :cond_1
    if-eqz p2, :cond_2

    .line 331
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 333
    const/4 p3, 0x1

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "setProgressViewOffset"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, p3

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 335
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/16 v4, 0xe

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    add-int/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x44

    invoke-static {p0, v5}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    add-int/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v2, v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    goto :goto_0

    .line 336
    :catchall_0
    move-exception p0

    .line 339
    :goto_0
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "setProgressBackgroundColorSchemeColor"

    new-array v0, p3, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    invoke-virtual {p0, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 341
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 343
    goto :goto_1

    .line 342
    :catchall_1
    move-exception p0

    .line 345
    :goto_1
    :try_start_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "setColorSchemeColors"

    new-array p3, p3, [Ljava/lang/Class;

    const-class v0, [I

    aput-object v0, p3, v3

    invoke-virtual {p0, p1, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 347
    const p1, -0xbac6

    const p3, -0x1af6ec

    filled-new-array {p3, p1}, [I

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 349
    goto :goto_2

    .line 348
    :catchall_2
    move-exception p0

    .line 351
    :cond_2
    :goto_2
    return-void
.end method

.method private static createEmptyStateView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 7

    .line 503
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 504
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 505
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 506
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 508
    invoke-static {p0}, Lapp/patches/ui/MyListHistoryUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v3

    .line 509
    const/16 v4, 0x20

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x28

    invoke-static {p0, v6}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v6, 0x30

    invoke-static {p0, v6}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v0, v5, v3, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 511
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 512
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 513
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 514
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->resolveCardBgColor(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 515
    invoke-static {p0, v1}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const v6, 0x1effffff

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 516
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 517
    const/16 v4, 0x44

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 518
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 519
    const/16 v4, 0x10

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 520
    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    const-string v4, "drawable"

    invoke-static {p0, p1, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 523
    if-eqz p1, :cond_0

    .line 524
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 525
    invoke-virtual {v4, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 526
    const/16 p1, 0x1e

    invoke-static {p0, p1}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 527
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, p1, p1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    :cond_0
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 531
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    const p2, -0xa0a09

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 533
    const/high16 p2, 0x41840000    # 16.5f

    const/4 v3, 0x2

    invoke-virtual {p1, v3, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 534
    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 535
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 536
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 538
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 539
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 540
    const p2, -0x67675e

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 541
    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {p1, v3, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 542
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 543
    invoke-static {p0, v3}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 544
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 546
    const/4 p3, 0x6

    invoke-static {p0, p3}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 547
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    return-object v0
.end method

.method public static createMyListEmptyView(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 482
    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->isHindi()Z

    move-result v0

    .line 483
    nop

    .line 486
    if-eqz v0, :cond_0

    const-string v1, "\u0906\u092a\u0915\u0940 \u0935\u0949\u091a\u0932\u093f\u0938\u094d\u091f \u0916\u093e\u0932\u0940 \u0939\u0948"

    goto :goto_0

    :cond_0
    const-string v1, "Your watchlist is empty"

    .line 487
    :goto_0
    if-eqz v0, :cond_1

    const-string v0, "\u091c\u094b \u092b\u093c\u093f\u0932\u094d\u092e\u0947\u0902, \u0936\u094b \u0914\u0930 \u0915\u0932\u093e\u0915\u093e\u0930 \u0906\u092a \u0938\u0939\u0947\u091c\u0947\u0902\u0917\u0947, \u0935\u0947 \u092f\u0939\u093e\u0901 \u0926\u093f\u0916\u0947\u0902\u0917\u0947"

    goto :goto_1

    .line 488
    :cond_1
    const-string v0, "Movies, shows, and actors you save will appear here"

    .line 483
    :goto_1
    const-string v2, "ic_miku_empty_list"

    invoke-static {p0, v2, v1, v0}, Lapp/patches/ui/MyListHistoryUiHelper;->createEmptyStateView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static createMyListLoadingView(Landroid/content/Context;)Landroid/view/View;
    .locals 8

    .line 553
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 554
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 555
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    invoke-static {p0}, Lapp/patches/ui/MyListHistoryUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v2

    .line 558
    const/16 v4, 0x10

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x44

    invoke-static {p0, v6}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {p0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v6, 0x18

    invoke-static {p0, v6}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v0, v5, v2, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 560
    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x5

    if-ge v2, v4, :cond_0

    .line 561
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 562
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 563
    const/16 v6, 0xe

    invoke-static {p0, v6}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 564
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->resolveCardBgColor(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 565
    invoke-static {p0, v1}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const v7, 0x24ffffff

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 566
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 567
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 568
    const/16 v6, 0x72

    invoke-static {p0, v6}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 569
    const/16 v6, 0xa

    invoke-static {p0, v6}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 570
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 560
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 572
    :cond_0
    return-object v0
.end method

.method private static createProgressiveBlurView(Landroid/content/Context;)Landroid/view/View;
    .locals 4

    .line 791
    :try_start_0
    const-string v0, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 792
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 793
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 794
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 795
    check-cast p0, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 798
    :cond_0
    goto :goto_0

    .line 797
    :catchall_0
    move-exception p0

    .line 799
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createWatchHistoryEmptyView(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 492
    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->isHindi()Z

    move-result v0

    .line 493
    nop

    .line 496
    if-eqz v0, :cond_0

    const-string v1, "\u0905\u092d\u0940 \u0915\u094b\u0908 \u0926\u0947\u0916\u0928\u0947 \u0915\u093e \u0907\u0924\u093f\u0939\u093e\u0938 \u0928\u0939\u0940\u0902"

    goto :goto_0

    :cond_0
    const-string v1, "No watch history yet"

    .line 497
    :goto_0
    if-eqz v0, :cond_1

    const-string v0, "\u091c\u094b \u0935\u0940\u0921\u093f\u092f\u094b \u0914\u0930 \u090f\u092a\u093f\u0938\u094b\u0921 \u0906\u092a \u0926\u0947\u0916\u0947\u0902\u0917\u0947, \u0935\u0947 \u092f\u0939\u093e\u0901 \u0926\u093f\u0916\u0947\u0902\u0917\u0947"

    goto :goto_1

    .line 498
    :cond_1
    const-string v0, "Videos and episodes you watch will appear here"

    .line 493
    :goto_1
    const-string v2, "ic_miku_empty_history"

    invoke-static {p0, v2, v1, v0}, Lapp/patches/ui/MyListHistoryUiHelper;->createEmptyStateView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 850
    if-nez p0, :cond_0

    .line 851
    mul-int/lit8 p1, p1, 0x3

    return p1

    .line 853
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 854
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 700
    if-nez p0, :cond_0

    .line 701
    return-void

    .line 703
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 704
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 705
    new-instance v0, Lapp/patches/ui/MyListHistoryUiHelper$2;

    invoke-direct {v0, p1}, Lapp/patches/ui/MyListHistoryUiHelper$2;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 713
    invoke-static {p0}, Lapp/patches/ui/MyListHistoryUiHelper;->attachPressBounce(Landroid/view/View;)V

    .line 714
    return-void
.end method

.method private static getStatusBarHeightPx(Landroid/content/Context;)I
    .locals 4

    .line 838
    if-nez p0, :cond_0

    .line 839
    const/4 p0, 0x0

    return p0

    .line 841
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 842
    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 843
    if-lez v1, :cond_1

    .line 844
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 846
    :cond_1
    const/16 v0, 0x18

    invoke-static {p0, v0}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static getWatchlistTitle()Ljava/lang/String;
    .locals 1

    .line 59
    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->isHindi()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0935\u0949\u091a\u0932\u093f\u0938\u094d\u091f"

    goto :goto_0

    :cond_0
    const-string v0, "Watchlist"

    :goto_0
    return-object v0
.end method

.method private static invalidateBlurView(Landroid/view/View;)V
    .locals 2

    .line 160
    if-nez p0, :cond_0

    .line 161
    return-void

    .line 163
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 164
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 165
    return-void

    .line 167
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 168
    check-cast p0, Landroid/view/ViewGroup;

    .line 169
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 170
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/MyListHistoryUiHelper;->invalidateBlurView(Landroid/view/View;)V

    .line 169
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 173
    :cond_2
    return-void
.end method

.method public static isHindi()Z
    .locals 2

    .line 52
    :try_start_0
    const-string v0, "hi"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 53
    :catchall_0
    move-exception v0

    .line 54
    const/4 v0, 0x0

    return v0
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 831
    if-nez p0, :cond_0

    .line 832
    const/4 p0, 0x0

    return p0

    .line 834
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static resolveActivity(Landroid/app/Activity;Landroid/content/Context;)Landroid/app/Activity;
    .locals 0

    .line 817
    if-eqz p0, :cond_0

    .line 818
    return-object p0

    .line 820
    :cond_0
    nop

    .line 821
    :goto_0
    instance-of p0, p1, Landroid/content/ContextWrapper;

    if-eqz p0, :cond_2

    .line 822
    instance-of p0, p1, Landroid/app/Activity;

    if-eqz p0, :cond_1

    .line 823
    check-cast p1, Landroid/app/Activity;

    return-object p1

    .line 825
    :cond_1
    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    .line 827
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static resolveCanvasBg(Landroid/content/Context;)I
    .locals 5

    .line 78
    if-eqz p0, :cond_1

    .line 80
    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 81
    const-string v1, "resolveBgColor"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 82
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 83
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 84
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 87
    :cond_0
    goto :goto_0

    .line 86
    :catchall_0
    move-exception p0

    .line 89
    :cond_1
    :goto_0
    const p0, -0xf4f4f1

    return p0
.end method

.method private static resolveDefaultDarkCanvas(Landroid/content/Context;)I
    .locals 2

    .line 93
    if-eqz p0, :cond_1

    .line 95
    :try_start_0
    const-string v0, "bg_01"

    const-string v1, "color"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 96
    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    const v0, 0xffffff

    and-int/2addr v0, p0

    if-eqz v0, :cond_0

    .line 99
    return p0

    .line 103
    :cond_0
    goto :goto_0

    .line 102
    :catchall_0
    move-exception p0

    .line 105
    :cond_1
    :goto_0
    const p0, -0xf4f4f1

    return p0
.end method

.method private static resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;
    .locals 4

    .line 803
    if-eqz p0, :cond_1

    .line 805
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getActivity"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 806
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 807
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 808
    check-cast p0, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 811
    :cond_0
    goto :goto_0

    .line 810
    :catchall_0
    move-exception p0

    .line 813
    :cond_1
    :goto_0
    const/4 p0, 0x0

    invoke-static {p0, p1}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveActivity(Landroid/app/Activity;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method public static resolveWatchlistTitle(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 1

    .line 63
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 64
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 65
    const-string v0, "My List"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 66
    const-string v0, "Your List"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 67
    const-string v0, "List"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 68
    const-string v0, "\u092e\u0947\u0930\u0940 \u0938\u0942\u091a\u0940"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 69
    const-string v0, "\u0938\u0942\u091a\u0940"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    return-object p0

    .line 70
    :cond_1
    :goto_0
    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->getWatchlistTitle()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 74
    :cond_2
    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->getWatchlistTitle()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setClearButtonVisible(Landroid/view/View;Z)V
    .locals 1

    .line 304
    if-nez p0, :cond_0

    .line 305
    return-void

    .line 307
    :cond_0
    const-string v0, "miku_clear_btn"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 308
    if-eqz p0, :cond_2

    .line 309
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 311
    :cond_2
    return-void
.end method

.method public static setupMyListFragment(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/CharSequence;)V
    .locals 10

    .line 186
    const-string v0, "miku_mylist_overlay_host"

    if-nez p1, :cond_0

    .line 187
    return-void

    .line 189
    :cond_0
    if-eqz p0, :cond_1

    move-object v1, p0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 190
    :goto_0
    if-nez v1, :cond_2

    .line 191
    return-void

    .line 194
    :cond_2
    :try_start_0
    invoke-static {p0, v1}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveActivity(Landroid/app/Activity;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 195
    invoke-static {v1}, Lapp/patches/ui/MyListHistoryUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v2

    .line 196
    invoke-static {v1}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveDefaultDarkCanvas(Landroid/content/Context;)I

    move-result v3

    .line 197
    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 199
    instance-of v4, p1, Landroid/view/ViewGroup;

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    if-eqz p3, :cond_4

    if-eqz p2, :cond_4

    .line 200
    move-object v4, p1

    check-cast v4, Landroid/view/ViewGroup;

    .line 201
    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    if-nez v6, :cond_4

    .line 202
    invoke-virtual {v4, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 203
    invoke-virtual {v4, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 205
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 206
    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 207
    invoke-virtual {v6, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 209
    const-string v0, "miku_blur_target"

    invoke-virtual {p3, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 210
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, p3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    invoke-static {v1}, Lapp/patches/ui/MyListHistoryUiHelper;->createProgressiveBlurView(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    .line 215
    const/16 v7, 0x30

    if-eqz v0, :cond_3

    .line 216
    const-string v8, "52"

    invoke-virtual {v0, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 217
    invoke-virtual {v0, v5}, Landroid/view/View;->setClickable(Z)V

    .line 218
    invoke-virtual {v0, v5}, Landroid/view/View;->setFocusable(Z)V

    .line 219
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 221
    const/16 v9, 0x5e

    invoke-static {v1, v9}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    add-int/2addr v9, v2

    invoke-direct {v8, v3, v9, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 219
    invoke-virtual {v6, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    :cond_3
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v0, v3, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    :cond_4
    invoke-static {v1, v2, p3, p4}, Lapp/patches/ui/MyListHistoryUiHelper;->configureListAndRefresh(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;)V

    .line 237
    invoke-static {v1, p1, p0}, Lapp/patches/ui/MyListHistoryUiHelper;->applyOledSurface(Landroid/content/Context;Landroid/view/View;Landroid/app/Activity;)V

    .line 239
    invoke-static {p5}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveWatchlistTitle(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 240
    const/4 p3, 0x0

    invoke-static {p0, p2, p1, v5, p3}, Lapp/patches/ui/MyListHistoryUiHelper;->applyHeaderChrome(Landroid/app/Activity;Landroid/view/View;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 242
    goto :goto_1

    .line 241
    :catchall_0
    move-exception p0

    .line 243
    :goto_1
    return-void
.end method

.method public static setupWatchHistoryFragment(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 8

    .line 256
    if-nez p1, :cond_0

    .line 257
    return-void

    .line 259
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocalFile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 260
    return-void

    .line 262
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 263
    invoke-static {p0, v0}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 264
    if-eqz p0, :cond_2

    .line 265
    move-object v0, p0

    .line 267
    :cond_2
    if-nez v0, :cond_3

    .line 268
    return-void

    .line 271
    :cond_3
    :try_start_0
    invoke-static {v0}, Lapp/patches/ui/MyListHistoryUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v1

    .line 272
    invoke-static {v0}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveDefaultDarkCanvas(Landroid/content/Context;)I

    move-result v2

    .line 273
    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 275
    instance-of v2, p1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_6

    .line 276
    move-object v2, p1

    check-cast v2, Landroid/view/ViewGroup;

    .line 277
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_6

    .line 278
    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 279
    if-eqz v5, :cond_5

    const-string v6, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 280
    const-string v2, "52"

    invoke-virtual {v5, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 281
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 282
    const/16 v4, 0x5e

    invoke-static {v0, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    add-int/2addr v4, v1

    .line 283
    if-eqz v2, :cond_4

    iget v6, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v6, v4, :cond_4

    .line 284
    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 285
    invoke-virtual {v5, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    :cond_4
    invoke-virtual {v5, v3}, Landroid/view/View;->setClickable(Z)V

    .line 288
    invoke-virtual {v5, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 289
    goto :goto_1

    .line 277
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 294
    :cond_6
    :goto_1
    invoke-static {v0, v1, p3, p4}, Lapp/patches/ui/MyListHistoryUiHelper;->configureListAndRefresh(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;)V

    .line 295
    invoke-static {v0, p1, p0}, Lapp/patches/ui/MyListHistoryUiHelper;->applyOledSurface(Landroid/content/Context;Landroid/view/View;Landroid/app/Activity;)V

    .line 297
    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->isHindi()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "\u0926\u0947\u0916\u0928\u0947 \u0915\u093e \u0907\u0924\u093f\u0939\u093e\u0938"

    goto :goto_2

    :cond_7
    const-string p1, "Watch History"

    .line 298
    :goto_2
    const/4 p3, 0x1

    invoke-static {p0, p2, p1, p3, p5}, Lapp/patches/ui/MyListHistoryUiHelper;->applyHeaderChrome(Landroid/app/Activity;Landroid/view/View;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    goto :goto_3

    .line 299
    :catchall_0
    move-exception p0

    .line 301
    :goto_3
    return-void
.end method

.method public static styleMyListStaffCard(Landroid/view/View;Landroid/view/View;)V
    .locals 5

    .line 627
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 628
    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 630
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    .line 631
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v0

    .line 632
    :goto_0
    const/16 v2, 0x8

    if-eqz v1, :cond_4

    if-eqz p0, :cond_4

    .line 633
    const-string v3, "miku_watchlist_play_pill"

    const-string v4, "id"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 634
    if-eqz v1, :cond_3

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 635
    :cond_3
    if-eqz v0, :cond_4

    .line 636
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 639
    :cond_4
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    .line 640
    check-cast p1, Landroid/widget/ImageView;

    .line 641
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 642
    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 643
    const-string v1, "bg_miku_icon_circle"

    const-string v3, "drawable"

    invoke-static {v0, v1, v3}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 644
    if-eqz v1, :cond_5

    .line 645
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 647
    :cond_5
    const-string v1, "ic_header_chevron_right"

    invoke-static {v0, v1, v3}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 648
    if-eqz v1, :cond_6

    .line 649
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 651
    :cond_6
    invoke-static {v0, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 652
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 653
    const v0, -0x47473e

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 654
    invoke-static {p1, p0}, Lapp/patches/ui/MyListHistoryUiHelper;->forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V

    .line 656
    :cond_7
    return-void
.end method

.method public static styleMyListSubjectCard(Landroid/view/View;Landroid/view/View;)V
    .locals 5

    .line 580
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 581
    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 583
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    .line 584
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v0

    .line 585
    :goto_0
    if-nez v1, :cond_3

    .line 586
    return-void

    .line 588
    :cond_3
    if-eqz p1, :cond_4

    .line 589
    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 591
    :cond_4
    const-string v2, "miku_watchlist_play_pill"

    const-string v3, "id"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 592
    if-eqz p0, :cond_5

    if-eqz v2, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    goto :goto_1

    :cond_5
    move-object v2, v0

    .line 593
    :goto_1
    const/4 v4, 0x0

    if-eqz v2, :cond_a

    .line 594
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 595
    const-string p1, "miku_watchlist_play_text"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 596
    if-eqz p1, :cond_6

    invoke-virtual {v2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 597
    :cond_6
    instance-of p1, v0, Landroid/widget/TextView;

    if-eqz p1, :cond_9

    .line 598
    const-string p1, "play"

    const-string v3, "string"

    invoke-static {v1, p1, v3}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 599
    if-eqz p1, :cond_7

    .line 600
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    .line 602
    :cond_7
    check-cast v0, Landroid/widget/TextView;

    invoke-static {}, Lapp/patches/ui/MyListHistoryUiHelper;->isHindi()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "\u091a\u0932\u093e\u090f\u0902"

    goto :goto_2

    :cond_8
    const-string p1, "Play"

    :goto_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 605
    :cond_9
    :goto_3
    invoke-static {v2, p0}, Lapp/patches/ui/MyListHistoryUiHelper;->forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V

    .line 606
    return-void

    .line 608
    :cond_a
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_d

    .line 609
    check-cast p1, Landroid/widget/ImageView;

    .line 610
    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 611
    const-string v0, "bg_miku_play_circle"

    const-string v2, "drawable"

    invoke-static {v1, v0, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 612
    if-eqz v0, :cond_b

    .line 613
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 615
    :cond_b
    const-string v0, "ic_home_watch_play"

    invoke-static {v1, v0, v2}, Lapp/patches/ui/MyListHistoryUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 616
    if-eqz v0, :cond_c

    .line 617
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 619
    :cond_c
    const/16 v0, 0xb

    invoke-static {v1, v0}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 620
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 621
    invoke-virtual {p1}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 622
    invoke-static {p1, p0}, Lapp/patches/ui/MyListHistoryUiHelper;->forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V

    .line 624
    :cond_d
    return-void
.end method

.method public static styleWatchHistoryItem(Landroid/view/View;II)V
    .locals 5

    .line 659
    if-nez p0, :cond_0

    .line 660
    return-void

    .line 662
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 663
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 665
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 666
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "ivTopRightCornerPoint"

    const-string v4, "id"

    invoke-virtual {v2, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 667
    if-eqz v2, :cond_1

    .line 668
    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 669
    if-eqz v2, :cond_1

    .line 670
    invoke-static {v2}, Lapp/patches/ui/MyListHistoryUiHelper;->attachPressBounce(Landroid/view/View;)V

    .line 674
    :cond_1
    const-string v2, "miku_history_play_btn"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 675
    if-eqz v2, :cond_2

    .line 676
    invoke-static {v2, p0}, Lapp/patches/ui/MyListHistoryUiHelper;->forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V

    .line 679
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "tvTime"

    invoke-virtual {v2, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 680
    if-eqz v1, :cond_4

    .line 681
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 682
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_4

    .line 683
    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 684
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x8

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 688
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 689
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_6

    .line 690
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 691
    add-int/lit8 p2, p2, -0x1

    if-ne p1, p2, :cond_5

    const/16 p1, 0x18

    goto :goto_1

    :cond_5
    const/16 p1, 0xa

    :goto_1
    invoke-static {v0, p1}, Lapp/patches/ui/MyListHistoryUiHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 692
    iget p2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq p2, p1, :cond_6

    .line 693
    iput p1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 694
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 697
    :cond_6
    return-void
.end method

.method public static syncOledState(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V
    .locals 5

    .line 133
    if-nez p1, :cond_0

    .line 134
    return-void

    .line 136
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocalFile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 137
    return-void

    .line 139
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 140
    invoke-static {p0, v0}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 141
    if-eqz p0, :cond_2

    .line 142
    move-object v0, p0

    .line 144
    :cond_2
    if-nez v0, :cond_3

    .line 145
    return-void

    .line 147
    :cond_3
    invoke-static {v0, p1, p0}, Lapp/patches/ui/MyListHistoryUiHelper;->applyOledSurface(Landroid/content/Context;Landroid/view/View;Landroid/app/Activity;)V

    .line 148
    if-eqz p2, :cond_4

    .line 150
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v1, "setProgressBackgroundColorSchemeColor"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 152
    invoke-static {v0}, Lapp/patches/ui/MyListHistoryUiHelper;->resolveCanvasBg(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    goto :goto_0

    .line 153
    :catchall_0
    move-exception p0

    .line 156
    :cond_4
    :goto_0
    invoke-static {p1}, Lapp/patches/ui/MyListHistoryUiHelper;->invalidateBlurView(Landroid/view/View;)V

    .line 157
    return-void
.end method
