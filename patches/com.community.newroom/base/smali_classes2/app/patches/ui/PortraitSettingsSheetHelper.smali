.class public final Lapp/patches/ui/PortraitSettingsSheetHelper;
.super Ljava/lang/Object;
.source "PortraitSettingsSheetHelper.java"


# static fields
.field private static final OVERLAY_TAG:Ljava/lang/String; = "jio_player_settings_overlay"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dismissOverlayView(Landroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method private static buildHeaderCloseView(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 5

    .line 248
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 249
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 250
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 251
    const/4 v1, 0x0

    .line 252
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    .line 253
    new-instance v1, Lapp/patches/ui/PortraitSettingsSheetHelper$4;

    invoke-direct {v1, p1}, Lapp/patches/ui/PortraitSettingsSheetHelper$4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    const-string p1, "video_detail_ic_dialog_close"

    const-string v1, "mipmap"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 260
    const/16 v1, 0x11

    if-eqz p1, :cond_0

    .line 261
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 263
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {p1, v4, p0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 264
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 265
    invoke-virtual {v0, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    goto :goto_0

    .line 267
    :cond_0
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 268
    const-string p0, "\u2715"

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    const/4 p0, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p1, p0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 270
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 271
    const p0, -0x33000001    # -1.3421772E8f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 272
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 273
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    :goto_0
    return-object v0
.end method

.method private static clearFragmentBackCallback(Landroidx/fragment/app/Fragment;)V
    .locals 2

    .line 442
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "A"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 443
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 444
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 445
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 446
    return-void
.end method

.method public static dismissOpenOverlayOrChildDialog(Landroidx/fragment/app/Fragment;)Z
    .locals 5

    .line 337
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 338
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 339
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findSettingsOverlayInActivity(Landroid/app/Activity;Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 340
    instance-of v3, v2, Landroid/widget/FrameLayout;

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 341
    check-cast v2, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {v2, v1, p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dismissOverlayView(Landroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V

    .line 342
    return v4

    .line 343
    :cond_1
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 344
    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 345
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 346
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->hasOpenOverlayOrDialog(Landroidx/fragment/app/Fragment;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isLandscape(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    move v0, v4

    :cond_3
    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V

    .line 347
    return v4

    .line 350
    :cond_4
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findBottomDialogChild(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    .line 351
    if-eqz v2, :cond_8

    .line 353
    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    :goto_0
    const-string v0, "fl_season_container"

    const-string v3, "id"

    invoke-static {v1, v0, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 354
    if-eqz v0, :cond_7

    .line 356
    :try_start_0
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentManager;->j0(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 357
    invoke-static {v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isActiveChild(Landroidx/fragment/app/Fragment;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 358
    invoke-static {v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->removeChildFragment(Landroidx/fragment/app/Fragment;)V

    .line 359
    invoke-static {p0, v4}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 360
    return v4

    .line 362
    :catchall_0
    move-exception v0

    :cond_6
    nop

    .line 364
    :cond_7
    invoke-static {v2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->removeChildFragment(Landroidx/fragment/app/Fragment;)V

    .line 365
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->clearFragmentBackCallback(Landroidx/fragment/app/Fragment;)V

    .line 366
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isLandscape(Landroid/view/View;)Z

    move-result v0

    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V

    .line 367
    return v4

    .line 370
    :cond_8
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->invokeAndClearFragmentBackCallback(Landroidx/fragment/app/Fragment;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 371
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isLandscape(Landroid/view/View;)Z

    move-result v0

    invoke-static {p0, v0}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V

    .line 372
    return v4

    .line 374
    :cond_9
    return v0
.end method

.method private static dismissOverlayView(Landroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 282
    if-nez p0, :cond_0

    return-void

    .line 283
    :cond_0
    const-string p2, "jio_player_settings_fading"

    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 284
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    .line 285
    :goto_0
    invoke-static {p1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findHostPlayerFragment(Landroid/app/Activity;)Landroidx/fragment/app/Fragment;

    move-result-object p2

    .line 286
    const/4 v0, 0x0

    if-eqz p2, :cond_4

    .line 287
    invoke-static {p2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->hasOpenOverlayOrDialog(Landroidx/fragment/app/Fragment;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isLandscape(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    const/4 v0, 0x1

    .line 288
    :cond_3
    invoke-static {p2, v0}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V

    .line 289
    goto :goto_1

    .line 290
    :cond_4
    invoke-static {p1, v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->syncBackStateForActivity(Landroid/app/Activity;Z)V

    .line 292
    :goto_1
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 293
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 294
    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_5

    .line 295
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 296
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p2

    if-gtz p2, :cond_exit_h_ready

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit8 p2, p2, 0x41

    div-int/lit8 p2, p2, 0x64

    :cond_exit_h_ready
    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 298
    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lapp/patches/ui/PortraitSettingsSheetHelper$5;

    invoke-direct {p2, p0}, Lapp/patches/ui/PortraitSettingsSheetHelper$5;-><init>(Landroid/widget/FrameLayout;)V

    .line 299
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 308
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_2

    .line 310
    :cond_5
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 312
    :goto_2
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 1

    .line 599
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 600
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 599
    :cond_1
    :goto_0
    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static findBottomDialogChild(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/Fragment;
    .locals 4

    .line 378
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 380
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 381
    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 382
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 384
    :cond_1
    const-string v2, "fl_bottom_dialog_container"

    const-string v3, "id"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 385
    if-nez v1, :cond_2

    return-object v0

    .line 386
    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroidx/fragment/app/FragmentManager;->j0(I)Landroidx/fragment/app/Fragment;

    move-result-object p0

    .line 387
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isActiveChild(Landroidx/fragment/app/Fragment;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_3

    move-object v0, p0

    :cond_3
    return-object v0

    .line 388
    :catchall_0
    move-exception p0

    .line 389
    return-object v0
.end method

.method private static findHostPlayerFragment(Landroid/app/Activity;)Landroidx/fragment/app/Fragment;
    .locals 2

    .line 532
    instance-of v0, p0, Landroidx/fragment/app/FragmentActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 534
    :cond_0
    :try_start_0
    check-cast p0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findHostRecursive(Landroidx/fragment/app/FragmentManager;)Landroidx/fragment/app/Fragment;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 535
    :catchall_0
    move-exception p0

    .line 536
    return-object v1
.end method

.method private static findHostRecursive(Landroidx/fragment/app/FragmentManager;)Landroidx/fragment/app/Fragment;
    .locals 5

    .line 541
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 542
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->y0()Ljava/util/List;

    move-result-object p0

    .line 543
    if-nez p0, :cond_1

    return-object v0

    .line 544
    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 545
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/Fragment;

    .line 546
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    .line 547
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 548
    const-string v4, "com.transsion.videodetail.StreamDetailFragment"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 549
    const-string v4, "com.transsion.moviedetail.fragment.MovieDetailFragment"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 553
    :cond_3
    :try_start_0
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findHostRecursive(Landroidx/fragment/app/FragmentManager;)Landroidx/fragment/app/Fragment;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 554
    if-eqz v2, :cond_4

    return-object v2

    .line 555
    :catchall_0
    move-exception v2

    :cond_4
    goto :goto_2

    .line 550
    :cond_5
    :goto_1
    return-object v2

    .line 544
    :cond_6
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 557
    :cond_7
    return-object v0
.end method

.method private static findSettingsOverlayInActivity(Landroid/app/Activity;Landroid/view/View;)Landroid/view/View;
    .locals 2

    .line 467
    const-string v0, "jio_player_settings_overlay"

    if-eqz p1, :cond_0

    .line 468
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 469
    if-eqz p1, :cond_0

    return-object p1

    .line 471
    :cond_0
    if-eqz p0, :cond_2

    .line 472
    const-string p1, "fl_bottom_dialog_container"

    const-string v1, "id"

    invoke-static {p0, p1, v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 473
    if-eqz p1, :cond_1

    .line 474
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 475
    if-eqz p1, :cond_1

    .line 476
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 477
    if-eqz p1, :cond_1

    return-object p1

    .line 480
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 481
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 482
    if-eqz p0, :cond_2

    .line 483
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 487
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasFragmentBackCallback(Landroidx/fragment/app/Fragment;)Z
    .locals 3

    .line 432
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "A"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 433
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 434
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    move v0, v2

    :cond_0
    return v0

    .line 435
    :catchall_0
    move-exception p0

    .line 436
    return v0
.end method

.method public static hasOpenOverlayOrDialog(Landroid/app/Activity;)Z
    .locals 3

    .line 315
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 316
    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findSettingsOverlayInActivity(Landroid/app/Activity;Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 317
    return v2

    .line 319
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findHostPlayerFragment(Landroid/app/Activity;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    .line 320
    if-eqz p0, :cond_2

    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->hasOpenOverlayOrDialog(Landroidx/fragment/app/Fragment;)Z

    move-result p0

    if-eqz p0, :cond_2

    move v0, v2

    :cond_2
    return v0
.end method

.method public static hasOpenOverlayOrDialog(Landroidx/fragment/app/Fragment;)Z
    .locals 2

    .line 324
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 325
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 326
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findSettingsOverlayInActivity(Landroid/app/Activity;Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 327
    return v1

    .line 329
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findBottomDialogChild(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 330
    if-eqz v0, :cond_2

    .line 331
    return v1

    .line 333
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->hasFragmentBackCallback(Landroidx/fragment/app/Fragment;)Z

    move-result p0

    return p0
.end method

.method private static invokeAndClearFragmentBackCallback(Landroidx/fragment/app/Fragment;)Z
    .locals 7

    .line 450
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "A"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 451
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 452
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 453
    if-eqz v3, :cond_1

    .line 454
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "invoke"

    new-array v6, v0, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 455
    new-array v5, v0, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 456
    const/4 v4, 0x0

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 457
    instance-of p0, v3, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    .line 458
    return v2

    .line 460
    :cond_0
    return v2

    .line 462
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 463
    return v0
.end method

.method private static isActiveChild(Landroidx/fragment/app/Fragment;)Z
    .locals 1

    .line 394
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isRemoving()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 395
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isBaseDialogRemoved(Landroidx/fragment/app/Fragment;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 394
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isBaseDialogRemoved(Landroidx/fragment/app/Fragment;)Z
    .locals 3

    .line 400
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 401
    :goto_0
    if-eqz v0, :cond_1

    const-class v1, Landroidx/fragment/app/Fragment;

    if-eq v0, v1, :cond_1

    .line 402
    const-string v1, "com.transsion.play.detail.fragment.BaseBottomDialogFragment"

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 403
    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 404
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 405
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 407
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 409
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 410
    const/4 p0, 0x0

    return p0
.end method

.method private static isLandscape(Landroid/view/View;)Z
    .locals 2

    .line 569
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 570
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    .line 571
    if-eqz p0, :cond_1

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 569
    :cond_2
    :goto_0
    return v0
.end method

.method private static removeChildFragment(Landroidx/fragment/app/Fragment;)V
    .locals 5

    .line 414
    if-nez p0, :cond_0

    return-void

    .line 416
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "l0"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 417
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 418
    return-void

    .line 419
    :catchall_0
    move-exception v0

    .line 421
    :try_start_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 422
    if-eqz v0, :cond_1

    .line 423
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->p()Landroidx/fragment/app/w;

    move-result-object v0

    .line 424
    invoke-virtual {v0, p0}, Landroidx/fragment/app/w;->r(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/w;

    .line 425
    invoke-virtual {v0}, Landroidx/fragment/app/w;->j()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 427
    :catchall_1
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 428
    return-void
.end method

.method private static removeExistingOverlay(Landroid/view/ViewGroup;)V
    .locals 5

    .line 515
    if-nez p0, :cond_0

    return-void

    .line 516
    :cond_0
    const-string v0, "jio_player_settings_overlay"

    const-string v1, "jio_player_settings_fading"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_2

    aget-object v2, v0, v1

    .line 517
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 518
    :goto_1
    if-eqz v3, :cond_1

    .line 519
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 520
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 521
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    .line 522
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 526
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    goto :goto_1

    .line 516
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 529
    :cond_2
    return-void
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 584
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 585
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static applyBorderedSheetSurface(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applySheetSurface(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyOledIfEnabled(Landroid/view/View;)V

    return-void
.end method

.method private static applyOledIfEnabled(Landroid/view/View;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "isEnabled"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v2

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v4, v1, Ljava/lang/Boolean;

    if-eqz v4, :cond_1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    const-string v4, "applyToViewTree"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const-class v3, Landroid/view/View;

    aput-object v3, v5, v2

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x1

    aput-object v2, v5, v3

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static applySheetSurface(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setElevation(F)V

    invoke-static {v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resolveBgColor(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public static applyBottomDialogSurface(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applySheetSurface(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "flContent"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applySheetSurface(Landroid/view/View;)V

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applyOledIfEnabled(Landroid/view/View;)V

    return-void
.end method

.method private static resolveBgColor(Landroid/content/Context;)I
    .locals 2

    .line 589
    const-string v0, "bg_01"

    const-string v1, "color"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 590
    if-eqz v0, :cond_0

    .line 592
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 593
    :catchall_0
    move-exception p0

    .line 595
    :cond_0
    const p0, -0xf4f4f0

    return p0
.end method

.method private static resolvePortraitContainer(Landroid/view/View;Landroid/app/Activity;)Landroid/view/ViewGroup;
    .locals 3

    .line 491
    const v0, 0x1020002

    if-eqz p1, :cond_1

    .line 492
    const-string v1, "fl_bottom_dialog_container"

    const-string v2, "id"

    invoke-static {p1, v1, v2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 493
    if-eqz v1, :cond_0

    .line 494
    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 495
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    .line 496
    check-cast v1, Landroid/view/ViewGroup;

    return-object v1

    .line 499
    :cond_0
    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 500
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 501
    check-cast p1, Landroid/view/ViewGroup;

    return-object p1

    .line 504
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 505
    :goto_0
    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_4

    .line 506
    move-object p1, p0

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, v0, :cond_2

    goto :goto_1

    .line 509
    :cond_2
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    .line 507
    :cond_3
    :goto_1
    return-object p1

    .line 511
    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static showPortraitSettings(Landroid/view/View;I)V
    .locals 19

    .line 36
    move-object/from16 v7, p0

    move/from16 v0, p1

    if-nez v7, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 38
    invoke-static {v1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v9

    .line 39
    invoke-static {v7, v9}, Lapp/patches/ui/PortraitSettingsSheetHelper;->resolvePortraitContainer(Landroid/view/View;Landroid/app/Activity;)Landroid/view/ViewGroup;

    move-result-object v10

    .line 40
    if-nez v10, :cond_1

    return-void

    .line 42
    :cond_1
    invoke-static {v10}, Lapp/patches/ui/PortraitSettingsSheetHelper;->removeExistingOverlay(Landroid/view/ViewGroup;)V

    .line 43
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 44
    invoke-virtual {v9}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 45
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 46
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->removeExistingOverlay(Landroid/view/ViewGroup;)V

    .line 50
    :cond_2
    if-eqz v9, :cond_3

    move-object v6, v9

    goto :goto_0

    :cond_3
    move-object v6, v1

    .line 51
    :goto_0
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 52
    const-string v1, "jio_player_settings_overlay"

    invoke-virtual {v11, v1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 53
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 54
    invoke-virtual {v11, v12}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 55
    invoke-static {v11}, Lapp/patches/ui/PortraitSettingsSheetHelper;->applySheetSurface(Landroid/view/View;)V

    .line 58
    new-instance v8, Lapp/patches/ui/PortraitSettingsSheetHelper$1;

    invoke-direct {v8, v11, v9, v7}, Lapp/patches/ui/PortraitSettingsSheetHelper$1;-><init>(Landroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V

    .line 65
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 66
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 67
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v2, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 74
    const v3, 0x18ffffff

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 75
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 77
    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v6, v14}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v3, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 75
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 82
    const/4 v15, 0x0

    invoke-virtual {v2, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 84
    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v6, v4}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v6, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v2, v5, v15, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 85
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 87
    const/high16 v12, 0x42400000    # 48.0f

    invoke-static {v6, v12}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v5, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 85
    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    const-string v5, "Settings"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    const/4 v5, 0x2

    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 93
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 94
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v12, v15, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    invoke-static {v6, v8}, Lapp/patches/ui/PortraitSettingsSheetHelper;->buildHeaderCloseView(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 102
    const/high16 v5, 0x42300000    # 44.0f

    invoke-static {v6, v5}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 103
    invoke-static {v6, v5}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v12, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 101
    invoke-virtual {v2, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 108
    const v3, 0x1affffff

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 109
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 111
    invoke-static {v6, v14}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v3, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 109
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v6}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v2, v15}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 117
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 119
    const/high16 v4, 0x42280000    # 42.0f

    invoke-static {v6, v4}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 117
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 124
    const/16 v3, 0x10

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 125
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v6, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v6, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v12, v4, v15, v5, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 126
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v12, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 132
    const v3, 0x14ffffff

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 133
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 135
    invoke-static {v6, v14}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v3, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 133
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 140
    invoke-virtual {v2, v15}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 141
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 146
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 150
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v6, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v6, v4}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v6, v3}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v6, v4}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v5, v1, v14, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 151
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v13, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    const-string v1, "Subtitles"

    const-string v2, "Playback Speed"

    const-string v3, "Quality"

    const-string v14, "Audio Language"

    filled-new-array {v3, v14, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 157
    const/4 v14, 0x4

    new-array v3, v14, [Landroid/widget/TextView;

    .line 158
    move/from16 v17, v4

    new-array v4, v14, [Landroid/view/View;

    .line 159
    nop

    .line 160
    const/4 v2, 0x1

    if-ne v0, v2, :cond_4

    const/4 v0, 0x1

    const/4 v2, 0x2

    goto :goto_1

    .line 161
    :cond_4
    const/4 v2, 0x2

    if-ne v0, v2, :cond_5

    const/4 v0, 0x3

    goto :goto_1

    :cond_5
    move v0, v15

    .line 162
    :goto_1
    invoke-static {v7}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v16

    if-eqz v16, :cond_p_init_ok

    const/4 v2, 0x2

    if-ge v0, v2, :cond_p_init_ok

    const/4 v0, 0x2

    :cond_p_init_ok
    filled-new-array {v0}, [I

    move-result-object v0

    .line 164
    move-object v2, v0

    new-instance v0, Lapp/patches/ui/PortraitSettingsSheetHelper$2;

    move/from16 v15, v17

    invoke-direct/range {v0 .. v8}, Lapp/patches/ui/PortraitSettingsSheetHelper$2;-><init>([Ljava/lang/String;[I[Landroid/widget/TextView;[Landroid/view/View;Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 187
    const/4 v5, 0x0

    :goto_2
    if-ge v5, v14, :cond_6

    .line 188
    nop

    .line 189
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 190
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 191
    const/16 v8, 0x51

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 192
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 196
    const/high16 v14, 0x41b00000    # 22.0f

    invoke-static {v6, v14}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 198
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 199
    aget-object v13, v1, v5

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    const/high16 v13, 0x41600000    # 14.0f

    const/4 v15, 0x2

    invoke-virtual {v14, v15, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 201
    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v6, v13}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 p0, v1

    invoke-static {v6, v13}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v13, 0x0

    invoke-virtual {v14, v13, v15, v13, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 202
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v1, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 208
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 209
    const v15, -0x1af6ec

    invoke-virtual {v13, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 210
    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v6, v15}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v13, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 211
    invoke-virtual {v1, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 212
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    .line 214
    const/high16 v15, 0x40200000    # 2.5f

    invoke-static {v6, v15}, Lapp/patches/ui/PortraitSettingsSheetHelper;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v18, v3

    const/4 v3, -0x1

    invoke-direct {v13, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 212
    invoke-virtual {v7, v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    if-eqz v16, :cond_p_enable_tab

    const/4 v3, 0x2

    if-ge v5, v3, :cond_p_enable_tab

    invoke-static {v7, v14}, Lapp/patches/ui/OfflinePlayerBridge;->disableTab(Landroid/view/View;Landroid/widget/TextView;)V

    goto :goto_p_tab_done

    :cond_p_enable_tab
    new-instance v3, Lapp/patches/ui/PortraitSettingsSheetHelper$3;

    invoke-direct {v3, v2, v5, v0}, Lapp/patches/ui/PortraitSettingsSheetHelper$3;-><init>([IILjava/lang/Runnable;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_p_tab_done

    .line 224
    aput-object v14, v18, v5

    .line 225
    aput-object v1, v4, v5

    .line 226
    invoke-virtual {v12, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, v18

    const/4 v13, -0x1

    const/4 v14, 0x4

    const/4 v15, -0x2

    goto/16 :goto_2

    .line 229
    :cond_6
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 231
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    if-eqz v16, :cond_p_no_top

    invoke-static {v10}, Lapp/patches/ui/OfflinePlayerBridge;->resolvePortraitTopOffset(Landroid/view/View;)I

    move-result v3

    if-lez v3, :cond_p_no_top

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :cond_p_no_top
    invoke-virtual {v10, v11, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_enter_h_ready

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit8 v0, v0, 0x41

    div-int/lit8 v0, v0, 0x64

    :cond_enter_h_ready
    int-to-float v0, v0

    invoke-virtual {v11, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 236
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v11, v0}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 237
    invoke-virtual {v11}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 238
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 240
    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 241
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 242
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 244
    const/4 v5, 0x1

    invoke-static {v9, v5}, Lapp/patches/ui/PortraitSettingsSheetHelper;->syncBackStateForActivity(Landroid/app/Activity;Z)V

    .line 245
    return-void
.end method

.method private static syncBackStateForActivity(Landroid/app/Activity;Z)V
    .locals 0

    .line 561
    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->findHostPlayerFragment(Landroid/app/Activity;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    .line 562
    if-eqz p0, :cond_2

    .line 563
    if-nez p1, :cond_1

    invoke-static {p0}, Lapp/patches/ui/PortraitSettingsSheetHelper;->hasOpenOverlayOrDialog(Landroidx/fragment/app/Fragment;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/PortraitSettingsSheetHelper;->isLandscape(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 564
    :goto_1
    invoke-static {p0, p1}, Lapp/patches/ui/PredictiveBackHelper;->syncFragmentBackState(Landroidx/fragment/app/Fragment;Z)V

    .line 566
    :cond_2
    return-void
.end method

.method private static unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 3

    .line 575
    const/4 v0, 0x0

    .line 576
    :goto_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0xc

    if-ge v0, v2, :cond_1

    .line 577
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 578
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    move v0, v1

    goto :goto_0

    .line 580
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
