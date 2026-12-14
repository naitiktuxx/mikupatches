.class public final Lapp/patches/ui/JioPipHelper;
.super Ljava/lang/Object;
.source "JioPipHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/JioPipHelper$PipUiState;,
        Lapp/patches/ui/JioPipHelper$SavedVisibility;,
        Lapp/patches/ui/JioPipHelper$SavedConstraint;,
        Lapp/patches/ui/JioPipHelper$SavedSubtitle;
    }
.end annotation


# static fields
.field public static final ACTION_PIP_CONTROL:Ljava/lang/String; = "miku_pip_action_control"

.field private static ACTIVE_ACTIVITY:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONTROL_FORWARD:I = 0x2

.field public static final CONTROL_PLAY_PAUSE:I = 0x1

.field public static final CONTROL_REWIND:I = 0x3

.field public static final EXTRA_CONTROL_TYPE:Ljava/lang/String; = "control_type"

.field public static final KEY_PIP_ENABLE:Ljava/lang/String; = "k_pip_enable"

.field private static final RECEIVERS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Landroid/content/BroadcastReceiver;",
            ">;"
        }
    .end annotation
.end field

.field private static final UI_STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lapp/patches/ui/JioPipHelper$PipUiState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smhandlePipControl(Landroid/app/Activity;I)V
    .registers 2

    invoke-static {p0, p1}, Lapp/patches/ui/JioPipHelper;->handlePipControl(Landroid/app/Activity;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smhandleScreenOff(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->handleScreenOff(Landroid/app/Activity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisActivePlayerPlaying()Z
    .registers 1

    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActivePlayerPlaying()Z

    move-result v0

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 51
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPipHelper;->UI_STATES:Ljava/util/WeakHashMap;

    .line 52
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/JioPipHelper;->RECEIVERS:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildPipActions(Landroid/app/Activity;Z)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Z)",
            "Ljava/util/List<",
            "Landroid/app/RemoteAction;",
            ">;"
        }
    .end annotation

    .line 245
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 246
    const-string v2, "Rewind 10s"

    const/16 v3, 0x12d

    const-string v4, "ic_pip_rewind_10"

    invoke-static {p0, v4, v2, v3, v1}, Lapp/patches/ui/JioPipHelper;->createAction(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)Landroid/app/RemoteAction;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    const/4 v1, 0x1

    const/16 v2, 0x12e

    if-eqz p1, :cond_24

    .line 248
    const-string p1, "ic_pip_pause"

    const-string v3, "Pause"

    invoke-static {p0, p1, v3, v2, v1}, Lapp/patches/ui/JioPipHelper;->createAction(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)Landroid/app/RemoteAction;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    .line 250
    :cond_24
    const-string p1, "ic_pip_play"

    const-string v3, "Play"

    invoke-static {p0, p1, v3, v2, v1}, Lapp/patches/ui/JioPipHelper;->createAction(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)Landroid/app/RemoteAction;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    :goto_2f
    const/16 p1, 0x12f

    const/4 v1, 0x2

    const-string v2, "ic_pip_forward_10"

    const-string v3, "Forward 10s"

    invoke-static {p0, v2, v3, p1, v1}, Lapp/patches/ui/JioPipHelper;->createAction(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)Landroid/app/RemoteAction;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    return-object v0
.end method

.method private static compactSubtitlesInTree(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    .registers 6

    .line 813
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    .line 814
    check-cast p0, Landroid/widget/TextView;

    .line 815
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v0, v2

    .line 816
    iget-object p1, p1, Lapp/patches/ui/JioPipHelper$PipUiState;->savedSubtitles:Ljava/util/List;

    new-instance v2, Lapp/patches/ui/JioPipHelper$SavedSubtitle;

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v3

    invoke-direct {v2, p0, v3}, Lapp/patches/ui/JioPipHelper$SavedSubtitle;-><init>(Landroid/widget/TextView;F)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 817
    invoke-virtual {p0, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 818
    return-void

    .line 820
    :cond_26
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3d

    .line 821
    check-cast p0, Landroid/view/ViewGroup;

    .line 822
    nop

    :goto_2d
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_3d

    .line 823
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/patches/ui/JioPipHelper;->compactSubtitlesInTree(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 822
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    .line 826
    :cond_3d
    return-void
.end method

.method private static computeVideoRational()Landroid/util/Rational;
    .registers 5

    .line 599
    nop

    .line 600
    nop

    .line 601
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActivePlayer()Lcom/transsion/player/orplayer/g;

    move-result-object v0

    .line 602
    const/16 v1, 0x10

    const/16 v2, 0x9

    if-eqz v0, :cond_3c

    .line 604
    :try_start_c
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->getVideoWidth()I

    move-result v3

    .line 605
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->getVideoHeight()I

    move-result v0
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_3b

    .line 606
    if-lez v3, :cond_3a

    if-lez v0, :cond_3a

    .line 607
    int-to-float v1, v3

    int-to-float v2, v0

    div-float/2addr v1, v2

    .line 608
    const v2, 0x3ed70a3d    # 0.42f

    cmpg-float v2, v1, v2

    const/16 v4, 0x64

    if-gez v2, :cond_2a

    .line 609
    nop

    .line 610
    const/16 v0, 0x2a

    move v1, v0

    move v2, v4

    goto :goto_3a

    .line 611
    :cond_2a
    const v2, 0x4018f5c3    # 2.39f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_37

    .line 612
    nop

    .line 613
    const/16 v0, 0xef

    move v1, v0

    move v2, v4

    goto :goto_3a

    .line 615
    :cond_37
    nop

    .line 616
    move v2, v0

    move v1, v3

    .line 620
    :cond_3a
    :goto_3a
    goto :goto_3c

    .line 619
    :catchall_3b
    move-exception v0

    .line 622
    :cond_3c
    :goto_3c
    new-instance v0, Landroid/util/Rational;

    invoke-direct {v0, v1, v2}, Landroid/util/Rational;-><init>(II)V

    return-object v0
.end method

.method private static createAction(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)Landroid/app/RemoteAction;
    .registers 8

    .line 257
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 258
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v1, p1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 259
    if-nez v1, :cond_33

    .line 260
    const/4 v1, 0x3

    if-ne p4, v1, :cond_16

    const-string p1, "video_float_ic_backward"

    goto :goto_29

    .line 261
    :cond_16
    const/4 v1, 0x2

    if-ne p4, v1, :cond_1c

    const-string p1, "video_float_ic_forward"

    goto :goto_29

    .line 262
    :cond_1c
    const-string v1, "ic_pip_pause"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const-string p1, "video_float_ic_pause"

    goto :goto_29

    :cond_27
    const-string p1, "video_float_ic_play"

    .line 263
    :goto_29
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "mipmap"

    invoke-virtual {v1, p1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 265
    :cond_33
    if-eqz v1, :cond_3a

    .line 266
    invoke-static {p0, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p1

    goto :goto_41

    .line 267
    :cond_3a
    const p1, 0x1080024

    invoke-static {p0, p1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p1

    .line 269
    :goto_41
    new-instance v1, Landroid/content/Intent;

    const-string v2, "miku_pip_action_control"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 270
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 271
    const-string v0, "control_type"

    invoke-virtual {v1, v0, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 272
    const/high16 p4, 0xc000000

    invoke-static {p0, p3, v1, p4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 278
    new-instance p3, Landroid/app/RemoteAction;

    invoke-direct {p3, p1, p2, p2, p0}, Landroid/app/RemoteAction;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    return-object p3
.end method

.method private static dismissDialogs(Landroid/app/Activity;)V
    .registers 3

    .line 652
    instance-of v0, p0, Landroidx/fragment/app/FragmentActivity;

    if-nez v0, :cond_5

    return-void

    .line 654
    :cond_5
    :try_start_5
    check-cast p0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 655
    if-nez p0, :cond_e

    return-void

    .line 656
    :cond_e
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->y0()Ljava/util/List;

    move-result-object p0

    .line 657
    if-nez p0, :cond_15

    return-void

    .line 658
    :cond_15
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    .line 659
    instance-of v1, v0, Landroidx/fragment/app/DialogFragment;

    if-eqz v1, :cond_2e

    .line 660
    check-cast v0, Landroidx/fragment/app/DialogFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/DialogFragment;->dismissAllowingStateLoss()V
    :try_end_2e
    .catchall {:try_start_5 .. :try_end_2e} :catchall_30

    .line 662
    :cond_2e
    goto :goto_19

    .line 664
    :cond_2f
    goto :goto_31

    .line 663
    :catchall_30
    move-exception p0

    .line 665
    :goto_31
    return-void
.end method

.method public static dismissMediaSession()V
    .registers 1

    .line 543
    :try_start_0
    sget-object v0, Lcom/transsion/player/mediasession/h;->a:Lcom/transsion/player/mediasession/h;

    invoke-virtual {v0}, Lcom/transsion/player/mediasession/h;->p()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 545
    goto :goto_7

    .line 544
    :catchall_6
    move-exception v0

    .line 546
    :goto_7
    return-void
.end method

.method private static enterPipUi(Landroid/app/Activity;)V
    .registers 10

    .line 340
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->dismissDialogs(Landroid/app/Activity;)V

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->enterPipUi(Landroid/app/Activity;)V

    return-void

    .line 342
    sget-object v0, Lapp/patches/ui/JioPipHelper;->UI_STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/JioPipHelper$PipUiState;

    .line 343
    if-nez v0, :cond_18

    .line 344
    new-instance v0, Lapp/patches/ui/JioPipHelper$PipUiState;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lapp/patches/ui/JioPipHelper$PipUiState;-><init>(Lapp/patches/ui/JioPipHelper-IA;)V

    .line 345
    sget-object v1, Lapp/patches/ui/JioPipHelper;->UI_STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    :cond_18
    iget-boolean v1, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->inPipUi:Z

    if-eqz v1, :cond_1d

    return-void

    .line 348
    :cond_1d
    const/4 v1, 0x1

    iput-boolean v1, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->inPipUi:Z

    .line 349
    iget-object v2, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedViews:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 350
    iget-object v2, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedRatios:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 351
    iget-object v2, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedSubtitles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 352
    const/4 v2, 0x0

    iput-boolean v2, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->wasLandscape:Z

    .line 354
    const v2, 0x1020002

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 355
    if-nez v2, :cond_3c

    return-void

    .line 357
    :cond_3c
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 358
    const-string v3, "fl_player"

    invoke-static {v2, v3, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 359
    const-string v4, "fl_full_player_container"

    invoke-static {v2, v4, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 361
    const-string v5, "guideline"

    const-string v6, "layout_sync_adjust"

    const-string v7, "cdl"

    const-string v8, "v_top_space"

    if-nez v3, :cond_ad

    if-eqz v4, :cond_59

    goto :goto_ad

    .line 398
    :cond_59
    const-string v3, "middle_root"

    invoke-static {v2, v3, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 399
    const-string v4, "land_root"

    invoke-static {v2, v4, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 400
    invoke-static {v2, v8, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 401
    const-string v8, "flPauseAdGroup"

    invoke-static {v2, v8, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 402
    const-string v8, "flLandAdGroup"

    invoke-static {v2, v8, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 403
    const-string v8, "enter_ad_tip"

    invoke-static {v2, v8, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 404
    invoke-static {v2, v6, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 406
    if-eqz v4, :cond_88

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_88

    .line 407
    iput-boolean v1, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->wasLandscape:Z

    .line 408
    invoke-static {v4, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideLocalOverlays(Landroid/view/View;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    goto :goto_ac

    .line 409
    :cond_88
    if-eqz v3, :cond_ac

    .line 410
    invoke-static {v3, v7, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 411
    const-string v1, "subjectDetailLayout"

    invoke-static {v3, v1, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 412
    const-string v1, "fl_download_tips"

    invoke-static {v3, v1, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 413
    const-string v1, "flPremiumGroup"

    invoke-static {v3, v1, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 414
    const-string v1, "fl_series_list_container"

    invoke-static {v3, v1, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 415
    const-string v1, "fl_content_loading"

    invoke-static {v3, v1, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 416
    invoke-static {v3, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideLocalOverlays(Landroid/view/View;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 417
    invoke-static {v3, v5, p0, v0}, Lapp/patches/ui/JioPipHelper;->expandConstraintChild(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 419
    :cond_ac
    :goto_ac
    return-void

    .line 363
    :cond_ad
    :goto_ad
    invoke-static {v2, v8, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 364
    const-string v8, "ivBack"

    invoke-static {v2, v8, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 365
    const-string v8, "v_player_bottom_space"

    invoke-static {v2, v8, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 366
    invoke-static {v2, v7, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 367
    const-string v7, "fl_bottom_dialog_container"

    invoke-static {v2, v7, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 368
    const-string v7, "btn_download"

    invoke-static {v2, v7, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 369
    const-string v7, "activity_tip"

    invoke-static {v2, v7, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 370
    const-string v7, "iv_publish"

    invoke-static {v2, v7, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 371
    const-string v7, "flPortraitPremium"

    invoke-static {v2, v7, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 372
    invoke-static {v2, v6, p0, v0}, Lapp/patches/ui/JioPipHelper;->hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 374
    invoke-static {v4}, Lapp/patches/ui/JioPipHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v6

    .line 375
    if-eqz v6, :cond_ea

    if-eqz v4, :cond_ea

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_ea

    .line 376
    iput-boolean v1, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->wasLandscape:Z

    goto :goto_f4

    .line 378
    :cond_ea
    invoke-static {v3}, Lapp/patches/ui/JioPipHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v6

    .line 379
    if-nez v6, :cond_f4

    .line 380
    invoke-static {v2}, Lapp/patches/ui/JioPipHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v6

    .line 384
    :cond_f4
    :goto_f4
    if-eqz v6, :cond_104

    .line 385
    invoke-static {v6}, Lapp/patches/ui/JioPipHelper;->isLongVodLandscape(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_fe

    .line 386
    iput-boolean v1, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->wasLandscape:Z

    .line 388
    :cond_fe
    invoke-static {v6, v0}, Lapp/patches/ui/JioPipHelper;->hideLongVodOverlays(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 389
    invoke-static {v6, v5, p0, v0}, Lapp/patches/ui/JioPipHelper;->expandConstraintChild(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 391
    :cond_104
    iget-boolean p0, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->wasLandscape:Z

    if-nez p0, :cond_10d

    if-eqz v3, :cond_10d

    .line 392
    invoke-static {v3, v0}, Lapp/patches/ui/JioPipHelper;->expandConstraintToMatchParent(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 394
    :cond_10d
    return-void
.end method

.method private static exitPipUi(Landroid/app/Activity;)V
    .registers 9

    .line 422
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->exitPipUi(Landroid/app/Activity;)V

    return-void

    sget-object v0, Lapp/patches/ui/JioPipHelper;->UI_STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/JioPipHelper$PipUiState;

    .line 423
    nop

    .line 424
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_ac

    .line 425
    iput-boolean v2, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->inPipUi:Z

    .line 426
    iget-boolean v3, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->wasLandscape:Z

    .line 427
    iget-object v4, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedViews:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    :goto_18
    if-ltz v4, :cond_30

    .line 428
    iget-object v5, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedViews:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/ui/JioPipHelper$SavedVisibility;

    .line 429
    iget-object v6, v5, Lapp/patches/ui/JioPipHelper$SavedVisibility;->view:Landroid/view/View;

    if-eqz v6, :cond_2d

    .line 430
    iget-object v6, v5, Lapp/patches/ui/JioPipHelper$SavedVisibility;->view:Landroid/view/View;

    iget v5, v5, Lapp/patches/ui/JioPipHelper$SavedVisibility;->visibility:I

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    .line 427
    :cond_2d
    add-int/lit8 v4, v4, -0x1

    goto :goto_18

    .line 433
    :cond_30
    iget-object v4, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedViews:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 435
    iget-object v4, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedRatios:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    :goto_3c
    if-ltz v4, :cond_82

    .line 436
    iget-object v5, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedRatios:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;

    .line 437
    iget-object v6, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->view:Landroid/view/View;

    if-eqz v6, :cond_7f

    .line 438
    iget-object v6, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->view:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 439
    instance-of v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    if-eqz v7, :cond_7f

    .line 440
    check-cast v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    .line 441
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->width:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->width:I

    .line 442
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->height:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->height:I

    .line 443
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->topMargin:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->topMargin:I

    .line 444
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->bottomMargin:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->bottomMargin:I

    .line 445
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->topToTop:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->i:I

    .line 446
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->topToBottom:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->j:I

    .line 447
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->bottomToTop:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->k:I

    .line 448
    iget v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->bottomToBottom:I

    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->l:I

    .line 449
    iget-object v7, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->dimensionRatio:Ljava/lang/String;

    iput-object v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->I:Ljava/lang/String;

    .line 450
    iget-object v5, v5, Lapp/patches/ui/JioPipHelper$SavedConstraint;->view:Landroid/view/View;

    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    :cond_7f
    add-int/lit8 v4, v4, -0x1

    goto :goto_3c

    .line 454
    :cond_82
    iget-object v4, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedRatios:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 456
    iget-object v4, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedSubtitles:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    :goto_8e
    if-ltz v4, :cond_a6

    .line 457
    iget-object v5, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedSubtitles:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/ui/JioPipHelper$SavedSubtitle;

    .line 458
    iget-object v6, v5, Lapp/patches/ui/JioPipHelper$SavedSubtitle;->tv:Landroid/widget/TextView;

    if-eqz v6, :cond_a3

    .line 459
    iget-object v6, v5, Lapp/patches/ui/JioPipHelper$SavedSubtitle;->tv:Landroid/widget/TextView;

    iget v5, v5, Lapp/patches/ui/JioPipHelper$SavedSubtitle;->textSizePx:F

    invoke-virtual {v6, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 456
    :cond_a3
    add-int/lit8 v4, v4, -0x1

    goto :goto_8e

    .line 462
    :cond_a6
    iget-object v0, v0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedSubtitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    goto :goto_ad

    .line 424
    :cond_ac
    move v3, v2

    .line 465
    :goto_ad
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 466
    if-eqz v3, :cond_104

    if-eqz v0, :cond_104

    .line 467
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 468
    const-string v4, "fl_full_player_container"

    invoke-static {v0, v4, v3}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 469
    if-eqz v4, :cond_c5

    goto :goto_c6

    :cond_c5
    move-object v4, v0

    :goto_c6
    invoke-static {v4}, Lapp/patches/ui/JioPipHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v4

    .line 470
    if-eqz v4, :cond_e6

    invoke-static {v4}, Lapp/patches/ui/JioPipHelper;->isLongVodLandscape(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_e6

    .line 472
    :try_start_d2
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "onBackPressed"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 473
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e3
    .catchall {:try_start_d2 .. :try_end_e3} :catchall_e4

    goto :goto_e5

    .line 474
    :catchall_e4
    move-exception v2

    .line 475
    :goto_e5
    goto :goto_ff

    .line 477
    :cond_e6
    const-string v2, "land_root"

    invoke-static {v0, v2, v3}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 478
    if-eqz v2, :cond_ff

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_ff

    .line 479
    const-string v4, "tvRotate"

    invoke-static {v2, v4, v3}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 480
    if-eqz v2, :cond_ff

    .line 481
    invoke-virtual {v2}, Landroid/view/View;->performClick()Z

    .line 486
    :cond_ff
    :goto_ff
    :try_start_ff
    invoke-virtual {p0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_102
    .catchall {:try_start_ff .. :try_end_102} :catchall_103

    .line 488
    goto :goto_104

    .line 487
    :catchall_103
    move-exception v1

    .line 491
    :cond_104
    :goto_104
    if-eqz v0, :cond_10e

    .line 492
    new-instance v1, Lapp/patches/ui/JioPipHelper$2;

    invoke-direct {v1, p0}, Lapp/patches/ui/JioPipHelper$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 501
    :cond_10e
    return-void
.end method

.method private static expandConstraintChild(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    .registers 4

    .line 709
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p3}, Lapp/patches/ui/JioPipHelper;->expandConstraintToMatchParent(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 710
    return-void
.end method

.method private static expandConstraintToMatchParent(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    .registers 14

    .line 687
    if-nez p0, :cond_3

    return-void

    .line 688
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 689
    instance-of v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    if-eqz v1, :cond_42

    .line 690
    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    .line 691
    iget-object p1, p1, Lapp/patches/ui/JioPipHelper$PipUiState;->savedRatios:Ljava/util/List;

    new-instance v1, Lapp/patches/ui/JioPipHelper$SavedConstraint;

    iget v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->width:I

    iget v4, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->height:I

    iget v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->topMargin:I

    iget v6, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->bottomMargin:I

    iget v7, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->i:I

    iget v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->j:I

    iget v9, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->k:I

    iget v10, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->l:I

    iget-object v11, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->I:Ljava/lang/String;

    move-object v2, p0

    invoke-direct/range {v1 .. v11}, Lapp/patches/ui/JioPipHelper$SavedConstraint;-><init>(Landroid/view/View;IIIIIIIILjava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    const/4 p0, -0x1

    iput p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->width:I

    .line 696
    iput p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->height:I

    .line 697
    const/4 p1, 0x0

    iput p1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->topMargin:I

    .line 698
    iput p1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->bottomMargin:I

    .line 699
    iput p1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->i:I

    .line 700
    iput p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->j:I

    .line 701
    iput p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->k:I

    .line 702
    iput p1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->l:I

    .line 703
    const/4 p0, 0x0

    iput-object p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->I:Ljava/lang/String;

    .line 704
    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 706
    :cond_42
    return-void
.end method

.method private static findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    .line 668
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 669
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, p1, v2, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 670
    if-eqz p1, :cond_14

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_14
    return-object v0
.end method

.method private static findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;
    .registers 4

    .line 713
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 714
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 715
    const-string v2, "com.transsion.player.longvideo.ui.LongVodPlayerView"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 716
    return-object p0

    .line 718
    :cond_15
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_30

    .line 719
    check-cast p0, Landroid/view/ViewGroup;

    .line 720
    const/4 v1, 0x0

    :goto_1c
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_30

    .line 721
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/JioPipHelper;->findLongVodPlayerView(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 722
    if-eqz v2, :cond_2d

    return-object v2

    .line 720
    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    .line 725
    :cond_30
    return-object v0
.end method

.method private static getActiveActivity()Landroid/app/Activity;
    .registers 1

    .line 553
    sget-object v0, Lapp/patches/ui/JioPipHelper;->ACTIVE_ACTIVITY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_d

    sget-object v0, Lapp/patches/ui/JioPipHelper;->ACTIVE_ACTIVITY:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0
.end method

.method private static getActivePlayer()Lcom/transsion/player/orplayer/g;
    .registers 1

    .line 583
    :try_start_0
    sget-object v0, Lko/l0;->a:Lko/l0;

    invoke-virtual {v0}, Lko/l0;->h()Lcom/transsion/player/orplayer/g;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    .line 584
    :catchall_7
    move-exception v0

    .line 585
    const/4 v0, 0x0

    return-object v0
.end method

.method private static handlePipControl(Landroid/app/Activity;I)V
    .registers 10

    .line 286
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActivePlayer()Lcom/transsion/player/orplayer/g;

    move-result-object v0

    .line 287
    if-nez v0, :cond_7

    return-void

    .line 289
    :cond_7
    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-ne p1, v1, :cond_29

    .line 291
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 292
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->pause()V

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lapp/patches/ui/JioPipUiPatchHelper;->syncUserPausedFlag(Landroid/app/Activity;Z)V

    .line 293
    const/4 v1, 0x0

    goto :goto_24

    .line 295
    :cond_17
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->isComplete()Z

    move-result p1

    if-eqz p1, :cond_20

    .line 296
    invoke-interface {v0, v2, v3}, Lcom/transsion/player/orplayer/g;->seekTo(J)V

    .line 298
    :cond_20
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->play()V

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lapp/patches/ui/JioPipUiPatchHelper;->syncUserPausedFlag(Landroid/app/Activity;Z)V

    .line 299
    nop

    .line 301
    :goto_24
    const/4 p1, 0x0

    invoke-static {p0, v1, p1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    .line 302
    goto :goto_58

    :cond_29
    const/4 p0, 0x2

    const-wide/16 v4, 0x2710

    if-ne p1, p0, :cond_45

    .line 303
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->getCurrentPosition()J

    move-result-wide p0

    .line 304
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->getDuration()J

    move-result-wide v6

    .line 305
    add-long/2addr p0, v4

    .line 306
    cmp-long v1, v6, v2

    if-lez v1, :cond_40

    cmp-long v1, p0, v6

    if-lez v1, :cond_40

    goto :goto_41

    .line 307
    :cond_40
    move-wide v6, p0

    :goto_41
    invoke-interface {v0, v6, v7}, Lcom/transsion/player/orplayer/g;->seekTo(J)V

    goto :goto_57

    .line 308
    :cond_45
    const/4 p0, 0x3

    if-ne p1, p0, :cond_57

    .line 309
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->getCurrentPosition()J

    move-result-wide p0

    .line 310
    sub-long/2addr p0, v4

    .line 311
    cmp-long v1, p0, v2

    if-gez v1, :cond_52

    goto :goto_53

    :cond_52
    move-wide v2, p0

    .line 312
    :goto_53
    invoke-interface {v0, v2, v3}, Lcom/transsion/player/orplayer/g;->seekTo(J)V

    goto :goto_58

    .line 308
    :cond_57
    :goto_57
    nop

    .line 314
    :goto_58
    return-void
.end method

.method private static handleScreenOff(Landroid/app/Activity;)V
    .registers 3

    .line 317
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActivePlayer()Lcom/transsion/player/orplayer/g;

    move-result-object v0

    .line 318
    if-eqz v0, :cond_f

    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 319
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->pause()V

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lapp/patches/ui/JioPipUiPatchHelper;->syncUserPausedFlag(Landroid/app/Activity;Z)V

    .line 321
    :cond_f
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    .line 322
    return-void
.end method

.method private static hideIfExists(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    .registers 4

    .line 683
    invoke-static {p0, p1, p2}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p3}, Lapp/patches/ui/JioPipHelper;->hideView(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 684
    return-void
.end method

.method private static hideLocalOverlays(Landroid/view/View;Ljava/lang/String;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    .registers 9

    .line 792
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_5

    return-void

    .line 793
    :cond_5
    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 794
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "guideline"

    const-string v3, "id"

    invoke-virtual {v1, v2, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 795
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v4, "video_land_surface"

    invoke-virtual {v2, v4, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 796
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "video_middle_player_bg"

    invoke-virtual {v4, v5, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 797
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v5, "flRootSubtitle"

    invoke-virtual {p0, v5, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 799
    const/4 p1, 0x0

    :goto_33
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge p1, v3, :cond_57

    .line 800
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 801
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v5

    .line 802
    if-eqz v5, :cond_51

    if-eq v5, v1, :cond_4b

    if-eq v5, v2, :cond_4b

    if-eq v5, v4, :cond_4b

    goto :goto_check_hide_local

    :cond_4b
    goto :goto_54

    :goto_check_hide_local
    if-ne v5, p0, :cond_51

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/view/View;->setAlpha(F)V

    .line 808
    :cond_51
    invoke-static {v3, p2}, Lapp/patches/ui/JioPipHelper;->hideView(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V

    .line 799
    :goto_54
    add-int/lit8 p1, p1, 0x1

    goto :goto_33

    .line 810
    :cond_57
    return-void
.end method

.method private static hideLongVodOverlays(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    .registers 15

    .line 741
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 742
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 743
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 744
    if-nez v1, :cond_15

    return-void

    .line 745
    :cond_15
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 748
    const-string v0, "h"

    const-string v3, "i"

    const-string v4, "j"

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :goto_25
    const/4 v0, 0x3

    if-ge v5, v0, :cond_54

    aget-object v0, v3, v5
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_c5

    .line 750
    :try_start_2a
    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 751
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 752
    if-eqz v0, :cond_4f

    .line 753
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "b"

    new-array v8, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 754
    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 755
    instance-of v6, v0, Landroid/view/View;

    if-eqz v6, :cond_4f

    .line 756
    check-cast v0, Landroid/view/View;

    invoke-static {v0, p1}, Lapp/patches/ui/JioPipHelper;->hideView(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    :try_end_4f
    .catchall {:try_start_2a .. :try_end_4f} :catchall_50

    .line 760
    :cond_4f
    goto :goto_51

    .line 759
    :catchall_50
    move-exception v0

    .line 748
    :goto_51
    add-int/lit8 v5, v5, 0x1

    goto :goto_25

    .line 763
    :cond_54
    :try_start_54
    const-string v5, "d"

    const-string v6, "k"

    const-string v7, "n"

    const-string v8, "o"

    const-string v9, "p"

    const-string v10, "q"

    const-string v11, "r"

    const-string v12, "u"

    filled-new-array/range {v5 .. v12}, [Ljava/lang/String;

    move-result-object v3

    move v5, v4

    :goto_69
    const/16 v0, 0x8

    if-ge v5, v0, :cond_85

    aget-object v0, v3, v5
    :try_end_6f
    .catchall {:try_start_54 .. :try_end_6f} :catchall_c5

    .line 765
    :try_start_6f
    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 766
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 767
    instance-of v6, v0, Landroid/view/View;

    if-eqz v6, :cond_80

    .line 768
    check-cast v0, Landroid/view/View;

    invoke-static {v0, p1}, Lapp/patches/ui/JioPipHelper;->hideView(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    :try_end_80
    .catchall {:try_start_6f .. :try_end_80} :catchall_81

    .line 771
    :cond_80
    goto :goto_82

    .line 770
    :catchall_81
    move-exception v0

    .line 763
    :goto_82
    add-int/lit8 v5, v5, 0x1

    goto :goto_69

    .line 774
    :cond_85
    :try_start_85
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v0, 0x41300000    # 11.0f

    mul-float/2addr p0, v0

    .line 775
    const-string v0, "s"

    const-string v3, "t"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v3

    move v5, v4

    :goto_9b
    const/4 v0, 0x2

    if-ge v5, v0, :cond_c4

    aget-object v0, v3, v5
    :try_end_a0
    .catchall {:try_start_85 .. :try_end_a0} :catchall_c5

    .line 777
    :try_start_a0
    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 778
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 779
    instance-of v6, v0, Landroid/widget/TextView;

    if-eqz v6, :cond_bf

    .line 780
    check-cast v0, Landroid/widget/TextView;

    .line 781
    iget-object v6, p1, Lapp/patches/ui/JioPipHelper$PipUiState;->savedSubtitles:Ljava/util/List;

    new-instance v7, Lapp/patches/ui/JioPipHelper$SavedSubtitle;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v8

    invoke-direct {v7, v0, v8}, Lapp/patches/ui/JioPipHelper$SavedSubtitle;-><init>(Landroid/widget/TextView;F)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 782
    invoke-virtual {v0, v4, p0}, Landroid/widget/TextView;->setTextSize(IF)V
    :try_end_bf
    .catchall {:try_start_a0 .. :try_end_bf} :catchall_c0

    .line 785
    :cond_bf
    goto :goto_c1

    .line 784
    :catchall_c0
    move-exception v0

    .line 775
    :goto_c1
    add-int/lit8 v5, v5, 0x1

    goto :goto_9b

    .line 788
    :cond_c4
    goto :goto_c6

    .line 787
    :catchall_c5
    move-exception v0

    .line 789
    :goto_c6
    return-void
.end method

.method private static hideView(Landroid/view/View;Lapp/patches/ui/JioPipHelper$PipUiState;)V
    .registers 5

    .line 674
    if-nez p0, :cond_3

    return-void

    .line 675
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    .line 676
    const/16 v1, 0x8

    if-eq v0, v1, :cond_18

    .line 677
    iget-object p1, p1, Lapp/patches/ui/JioPipHelper$PipUiState;->savedViews:Ljava/util/List;

    new-instance v2, Lapp/patches/ui/JioPipHelper$SavedVisibility;

    invoke-direct {v2, p0, v0}, Lapp/patches/ui/JioPipHelper$SavedVisibility;-><init>(Landroid/view/View;I)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 678
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 680
    :cond_18
    return-void
.end method

.method private static isActivePlayerPlaying()Z
    .registers 2

    .line 590
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActivePlayer()Lcom/transsion/player/orplayer/g;

    move-result-object v0

    .line 592
    const/4 v1, 0x0

    if-eqz v0, :cond_11

    :try_start_7
    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->isPlaying()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_f

    if-eqz v0, :cond_11

    const/4 v1, 0x1

    goto :goto_11

    .line 593
    :catchall_f
    move-exception v0

    .line 594
    return v1

    .line 592
    :cond_11
    :goto_11
    return v1
.end method

.method public static isActivityInPip(Landroid/app/Activity;)Z
    .registers 1

    .line 557
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public static isActiveActivityInPip()Z
    .registers 1

    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActiveActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result v0

    return v0
.end method

.method private static isLongVodLandscape(Landroid/view/View;)Z
    .registers 4

    .line 730
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "n"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 731
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 732
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 733
    if-eqz p0, :cond_22

    const-string v1, "LAND"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_23

    if-eqz p0, :cond_22

    move v0, v2

    :cond_22
    return v0

    .line 734
    :catchall_23
    move-exception p0

    .line 735
    return v0
.end method

.method public static isPipEnabled()Z
    .registers 3

    .line 63
    const/4 v0, 0x1

    :try_start_1
    sget-object v1, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;

    invoke-virtual {v1}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;

    move-result-object v1

    .line 64
    if-eqz v1, :cond_10

    .line 65
    const-string v2, "k_pip_enable"

    invoke-virtual {v1, v2, v0}, Lcom/tencent/mmkv/MMKV;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    return v0

    .line 68
    :cond_10
    goto :goto_12

    .line 67
    :catchall_11
    move-exception v1

    .line 69
    :goto_12
    return v0
.end method

.method public static isPipSupported(Landroid/content/Context;)Z
    .registers 4

    .line 93
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v1, v2, :cond_a

    goto :goto_1c

    .line 97
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 98
    if-eqz p0, :cond_19

    const-string v1, "android.software.picture_in_picture"

    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_1a

    if-eqz p0, :cond_19

    const/4 v0, 0x1

    :cond_19
    return v0

    .line 99
    :catchall_1a
    move-exception p0

    .line 100
    return v0

    .line 94
    :cond_1c
    :goto_1c
    return v0
.end method

.method private static isScreenInteractive(Landroid/content/Context;)Z
    .registers 3

    .line 574
    const/4 v0, 0x1

    :try_start_1
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    .line 575
    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_14

    if-eqz p0, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :cond_13
    :goto_13
    return v0

    .line 576
    :catchall_14
    move-exception p0

    .line 577
    return v0
.end method

.method public static isViewInPip(Landroid/view/View;)Z
    .registers 3

    .line 561
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 562
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 563
    :goto_8
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1e

    .line 564
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_17

    .line 565
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result p0

    return p0

    .line 567
    :cond_17
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_8

    .line 569
    :cond_1e
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActiveActivityInPip()Z

    move-result p0

    return p0
.end method

.method public static onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    .line 162
    if-nez p0, :cond_3

    return-void

    .line 163
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->detachLayoutWatcher(Landroid/app/Activity;)V

    sget-object v0, Lapp/patches/ui/JioPipHelper;->RECEIVERS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/BroadcastReceiver;

    .line 164
    if-eqz v0, :cond_12

    .line 166
    :try_start_d
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    .line 168
    goto :goto_12

    .line 167
    :catchall_11
    move-exception v0

    .line 170
    :cond_12
    :goto_12
    sget-object v0, Lapp/patches/ui/JioPipHelper;->UI_STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActiveActivity()Landroid/app/Activity;

    move-result-object v0

    .line 172
    if-ne v0, p0, :cond_20

    .line 173
    const/4 p0, 0x0

    sput-object p0, Lapp/patches/ui/JioPipHelper;->ACTIVE_ACTIVITY:Ljava/lang/ref/WeakReference;

    .line 175
    :cond_20
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    .line 142
    if-nez p0, :cond_3

    return-void

    .line 143
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->registerActivity(Landroid/app/Activity;)V

    .line 144
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->restorePreparedIfCanceled(Landroid/app/Activity;)V

    .line 145
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActivePlayerPlaying()Z

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    .line 147
    :cond_14
    return-void
.end method

.method public static onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    :cond_a
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_11

    return-void

    :cond_11
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->stopPlaybackAndDismissSession(Landroid/app/Activity;)V

    :cond_1b
    return-void
.end method

.method public static refreshPipParams(Landroid/app/Activity;)V
    .registers 3

    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :cond_1c

    :cond_15
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActivePlayerPlaying()Z

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    :cond_1c
    :goto_1c
    return-void
.end method

.method private static stopPlaybackAndDismissSession(Landroid/app/Activity;)V
    .registers 3

    :try_start_0
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActivePlayer()Lcom/transsion/player/orplayer/g;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/transsion/player/orplayer/g;->pause()V

    :cond_d
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/patches/ui/JioPipUiPatchHelper;->syncUserPausedFlag(Landroid/app/Activity;Z)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    goto :goto_13

    :catchall_12
    move-exception v0

    :goto_13
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->dismissMediaSession()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    return-void
.end method

.method public static onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .line 150
    if-nez p0, :cond_3

    return-void

    .line 151
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 152
    return-void

    .line 154
    :cond_a
    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p0

    if-eqz p0, :cond_11

    .line 155
    return-void

    .line 158
    :cond_11
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->dismissMediaSession()V

    .line 159
    return-void
.end method

.method public static onPipModeChanged(Landroid/app/Activity;Z)V
    .registers 3

    .line 329
    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_1c

    .line 330
    :cond_f
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->registerActivity(Landroid/app/Activity;)V

    .line 332
    if-eqz p1, :cond_18

    .line 333
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->enterPipUi(Landroid/app/Activity;)V

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->scheduleEnforce(Landroid/app/Activity;)V

    goto :goto_1b

    .line 335
    :cond_18
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->exitPipUi(Landroid/app/Activity;)V

    .line 337
    :goto_1b
    return-void

    .line 329
    :cond_1c
    :goto_1c
    return-void
.end method

.method public static onPlaybackStateChanged(Z)V
    .registers 3

    .line 198
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActiveActivity()Landroid/app/Activity;

    move-result-object v0

    .line 199
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_16

    .line 200
    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    .line 202
    :cond_16
    return-void
.end method

.method public static onUserLeaveHint(Landroid/app/Activity;)V
    .registers 4

    .line 178
    if-nez p0, :cond_3

    return-void

    .line 179
    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_4e

    .line 183
    :cond_10
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z

    move-result v0

    if-nez v0, :cond_chk_sup

    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->stopPlaybackAndDismissSession(Landroid/app/Activity;)V

    return-void

    :cond_chk_sup
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isPipSupported(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_4d

    .line 184
    :cond_1d
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isActivityInPip(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_30

    goto :goto_4c

    .line 185
    :cond_30
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isScreenInteractive(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_37

    return-void

    .line 186
    :cond_37
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActivePlayerPlaying()Z

    move-result v0

    if-nez v0, :cond_3e

    return-void

    .line 188
    :cond_3e
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->prepareForPip(Landroid/app/Activity;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_legacy_pip

    return-void

    :cond_legacy_pip
    if-eqz v0, :cond_4b

    .line 191
    :try_start_46
    invoke-virtual {p0, v0}, Landroid/app/Activity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result v0

    if-nez v0, :cond_4b

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->exitPipUi(Landroid/app/Activity;)V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_4a

    .line 193
    goto :goto_4b

    .line 192
    :catchall_4a
    move-exception v0

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->exitPipUi(Landroid/app/Activity;)V

    .line 195
    :cond_4b
    :goto_4b
    return-void

    .line 184
    :cond_4c
    :goto_4c
    return-void

    .line 183
    :cond_4d
    :goto_4d
    return-void

    .line 181
    :cond_4e
    :goto_4e
    return-void
.end method

.method public static registerActivity(Landroid/app/Activity;)V
    .registers 5

    .line 109
    if-nez p0, :cond_3

    return-void

    .line 110
    :cond_3
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/JioPipHelper;->ACTIVE_ACTIVITY:Ljava/lang/ref/WeakReference;

    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->attachLayoutWatcher(Landroid/app/Activity;)V

    .line 111
    sget-object v0, Lapp/patches/ui/JioPipHelper;->RECEIVERS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 113
    :cond_13
    new-instance v0, Lapp/patches/ui/JioPipHelper$1;

    invoke-direct {v0, p0}, Lapp/patches/ui/JioPipHelper$1;-><init>(Landroid/app/Activity;)V

    .line 127
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 128
    const-string v2, "miku_pip_action_control"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 129
    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 131
    :try_start_27
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_32

    .line 132
    const/4 v2, 0x2

    invoke-virtual {p0, v0, v1, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_35

    .line 134
    :cond_32
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 136
    :goto_35
    sget-object v1, Lapp/patches/ui/JioPipHelper;->RECEIVERS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3a
    .catchall {:try_start_27 .. :try_end_3a} :catchall_3b

    .line 138
    goto :goto_3c

    .line 137
    :catchall_3b
    move-exception p0

    .line 139
    :goto_3c
    return-void
.end method

.method private static resolveVideoContainer(Landroid/app/Activity;Landroid/view/View;)Landroid/view/View;
    .registers 6

    .line 626
    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_f

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_f

    .line 627
    return-object p1

    .line 629
    :cond_f
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 630
    if-nez v0, :cond_19

    return-object p1

    .line 631
    :cond_19
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 633
    const-string v1, "orLongVodView"

    invoke-static {v0, v1, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 634
    if-eqz v1, :cond_32

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_32

    return-object v1

    .line 636
    :cond_32
    const-string v1, "land_root"

    invoke-static {v0, v1, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 637
    const-string v2, "video_land_surface"

    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_4f

    .line 638
    invoke-static {v1, v2, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 639
    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_4f

    return-object v1

    .line 641
    :cond_4f
    const-string v1, "middle_root"

    invoke-static {v0, v1, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 642
    if-eqz v1, :cond_6a

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_6a

    .line 643
    invoke-static {v1, v2, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 644
    if-eqz v1, :cond_6a

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_6a

    return-object v1

    .line 646
    :cond_6a
    const-string v1, "fl_player"

    invoke-static {v0, v1, p0}, Lapp/patches/ui/JioPipHelper;->findByIdName(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 647
    if-eqz p0, :cond_79

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_79

    return-object p0

    .line 648
    :cond_79
    return-object p1
.end method

.method public static setPipEnabled(Z)V
    .registers 3

    .line 74
    :try_start_0
    sget-object v0, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;

    invoke-virtual {v0}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    .line 75
    if-eqz v0, :cond_d

    .line 76
    const-string v1, "k_pip_enable"

    invoke-virtual {v0, v1, p0}, Lcom/tencent/mmkv/MMKV;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 79
    :cond_d
    if-nez p0, :cond_pip_on

    sget-object v0, Lcom/transsion/player/mediasession/h;->a:Lcom/transsion/player/mediasession/h;

    if-eqz v0, :cond_pip_on

    invoke-virtual {v0}, Lcom/transsion/player/mediasession/h;->p()V

    :cond_pip_on
    goto :goto_f

    .line 78
    :catchall_e
    move-exception p0

    .line 80
    :goto_f
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActiveActivity()Landroid/app/Activity;

    move-result-object p0

    .line 81
    if-eqz p0, :cond_29

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_29

    .line 82
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isActivePlayerPlaying()Z

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lapp/patches/ui/JioPipHelper;->updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;

    .line 84
    :cond_29
    return-void
.end method

.method public static syncMediaMetadata(Landroid/support/v4/media/session/MediaSessionCompat;Lcom/transsion/player/mediasession/MediaItem;)V
    .registers 11

    .line 508
    if-nez p0, :cond_3

    return-void

    .line 510
    :cond_3
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z

    move-result v0

    if-nez v0, :cond_pip_meta_ok

    return-void

    :cond_pip_meta_ok
    :try_start_3
    new-instance v0, Landroid/support/v4/media/MediaMetadataCompat$b;

    invoke-direct {v0}, Landroid/support/v4/media/MediaMetadataCompat$b;-><init>()V

    .line 511
    const/4 v1, 0x0

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Lcom/transsion/player/mediasession/MediaItem;->getMediaId()Ljava/lang/String;

    move-result-object v2
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_8c

    goto :goto_11

    :cond_10
    move-object v2, v1

    .line 512
    :goto_11
    const-string v3, ""

    if-nez v2, :cond_16

    move-object v2, v3

    .line 513
    :cond_16
    if-eqz p1, :cond_1d

    :try_start_18
    invoke-virtual {p1}, Lcom/transsion/player/mediasession/MediaItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    goto :goto_1e

    :cond_1d
    move-object v4, v1

    .line 514
    :goto_1e
    if-eqz v4, :cond_2a

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2c

    :cond_2a
    const-string v4, "Miku"

    .line 515
    :cond_2c
    if-eqz p1, :cond_32

    invoke-virtual {p1}, Lcom/transsion/player/mediasession/MediaItem;->getSubTitle()Ljava/lang/String;

    move-result-object v1

    .line 516
    :cond_32
    if-nez v1, :cond_35

    goto :goto_36

    :cond_35
    move-object v3, v1

    .line 518
    :goto_36
    nop

    .line 519
    const-wide/16 v5, 0x0

    if-eqz p1, :cond_56

    invoke-virtual {p1}, Lcom/transsion/player/mediasession/MediaItem;->getDuration()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_56

    invoke-virtual {p1}, Lcom/transsion/player/mediasession/MediaItem;->getDuration()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_56

    .line 520
    invoke-virtual {p1}, Lcom/transsion/player/mediasession/MediaItem;->getDuration()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_65

    .line 522
    :cond_56
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->getActivePlayer()Lcom/transsion/player/orplayer/g;

    move-result-object p1

    .line 523
    if-eqz p1, :cond_65

    .line 524
    invoke-interface {p1}, Lcom/transsion/player/orplayer/g;->getDuration()J

    move-result-wide v7

    .line 525
    cmp-long p1, v7, v5

    if-lez p1, :cond_65

    move-wide v5, v7

    .line 529
    :cond_65
    :goto_65
    const-string p1, "android.media.metadata.MEDIA_ID"

    invoke-virtual {v0, p1, v2}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 530
    const-string p1, "android.media.metadata.TITLE"

    invoke-virtual {v0, p1, v4}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 531
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7f

    .line 532
    const-string p1, "android.media.metadata.ARTIST"

    invoke-virtual {v0, p1, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 533
    const-string p1, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {v0, p1, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 535
    :cond_7f
    const-string p1, "android.media.metadata.DURATION"

    invoke-virtual {v0, p1, v5, v6}, Landroid/support/v4/media/MediaMetadataCompat$b;->b(Ljava/lang/String;J)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 536
    invoke-virtual {v0}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/support/v4/media/session/MediaSessionCompat;->h(Landroid/support/v4/media/MediaMetadataCompat;)V
    :try_end_8b
    .catchall {:try_start_18 .. :try_end_8b} :catchall_8c

    .line 538
    goto :goto_8d

    .line 537
    :catchall_8c
    move-exception p0

    .line 539
    :goto_8d
    return-void
.end method

.method public static togglePipEnabled()Z
    .registers 1

    .line 87
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z

    move-result v0

    .line 88
    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lapp/patches/ui/JioPipHelper;->setPipEnabled(Z)V

    .line 89
    return v0
.end method

.method public static updatePipParams(Landroid/app/Activity;ZLandroid/view/View;)Landroid/app/PictureInPictureParams;
    .registers 7

    .line 209
    const/4 v0, 0x0

    if-eqz p0, :cond_88

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v1, v2, :cond_b

    goto/16 :goto_88

    .line 210
    :cond_b
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_87

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_19

    goto/16 :goto_87

    .line 211
    :cond_19
    invoke-static {p0}, Lapp/patches/ui/JioPipHelper;->isPipSupported(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_20

    return-object v0

    .line 214
    :cond_20
    :try_start_20
    new-instance v1, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v1}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    .line 215
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->isPipEnabled()Z

    move-result v2

    if-eqz v2, :cond_pip_disabled_params

    .line 217
    invoke-static {}, Lapp/patches/ui/JioPipHelper;->computeVideoRational()Landroid/util/Rational;

    move-result-object v3

    .line 218
    invoke-virtual {v1, v3}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    .line 220
    invoke-static {p0, p1}, Lapp/patches/ui/JioPipHelper;->buildPipActions(Landroid/app/Activity;Z)Ljava/util/List;

    move-result-object v3

    .line 221
    invoke-virtual {v1, v3}, Landroid/app/PictureInPictureParams$Builder;->setActions(Ljava/util/List;)Landroid/app/PictureInPictureParams$Builder;

    .line 223
    invoke-static {p0}, Lapp/patches/ui/JioPipUiPatchHelper;->computeSourceRectHint(Landroid/app/Activity;)Landroid/graphics/Rect;

    move-result-object v3

    if-eqz v3, :cond_69

    .line 227
    invoke-virtual {v1, v3}, Landroid/app/PictureInPictureParams$Builder;->setSourceRectHint(Landroid/graphics/Rect;)Landroid/app/PictureInPictureParams$Builder;

    .line 231
    :cond_69
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt p2, v3, :cond_7d

    .line 232
    const/4 p2, 0x1

    invoke-virtual {v1, p1}, Landroid/app/PictureInPictureParams$Builder;->setAutoEnterEnabled(Z)Landroid/app/PictureInPictureParams$Builder;

    .line 233
    invoke-virtual {v1, p2}, Landroid/app/PictureInPictureParams$Builder;->setSeamlessResizeEnabled(Z)Landroid/app/PictureInPictureParams$Builder;

    goto :cond_7d

    :cond_pip_disabled_params
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt p2, v3, :cond_7d

    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Landroid/app/PictureInPictureParams$Builder;->setAutoEnterEnabled(Z)Landroid/app/PictureInPictureParams$Builder;

    invoke-virtual {v1, p2}, Landroid/app/PictureInPictureParams$Builder;->setSeamlessResizeEnabled(Z)Landroid/app/PictureInPictureParams$Builder;

    .line 236
    :cond_7d
    invoke-virtual {v1}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object p1

    .line 237
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setPictureInPictureParams(Landroid/app/PictureInPictureParams;)V
    :try_end_84
    .catchall {:try_start_20 .. :try_end_84} :catchall_85

    .line 238
    return-object p1

    .line 239
    :catchall_85
    move-exception p0

    .line 240
    return-object v0

    .line 210
    :cond_87
    :goto_87
    return-object v0

    .line 209
    :cond_88
    :goto_88
    return-object v0
.end method
