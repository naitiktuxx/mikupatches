.class public final Lapp/patches/ui/PlayerControlsSyncHelper;
.super Ljava/lang/Object;
.source "PlayerControlsSyncHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;
    }
.end annotation


# static fields
.field private static final AUTO_HIDE_DELAY_MS:J = 0xbb8L

.field private static final CONTROL_VISIBILITY_NAMES:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PAUSE_BUTTON_NAMES:[Ljava/lang/String;

.field private static final PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEEK_BUTTON_NAMES:[Ljava/lang/String;

.field private static final SEEK_BUTTON_TAGS:[Ljava/lang/String;

.field private static final TAG_CONTROLLER_REF:I = 0x7f0a9846

.field private static final TAG_DIRECTIONAL_HIDING:I = 0x7f0a9834

.field private static final TAG_SKIP_ONLY_ACTIVE:I = 0x7f0a9832


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->MAIN:Landroid/os/Handler;

    .line 25
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    .line 28
    const-string v14, "tvFeedback"

    const-string v15, "tvRotate"

    const-string v1, "cl_bottom_control"

    const-string v2, "ll_middle_bottom_controller"

    const-string v3, "vd_land_bottom_controller"

    const-string v4, "iv_lock"

    const-string v5, "land_gradient_top"

    const-string v6, "land_gradient_bottom"

    const-string v7, "middle_gradient_top"

    const-string v8, "middle_gradient_bottom"

    const-string v9, "land_view1"

    const-string v10, "land_view2"

    const-string v11, "iv_back"

    const-string v12, "vd_land_iv_back"

    const-string v13, "tvSubtitleSetting"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->CONTROL_VISIBILITY_NAMES:[Ljava/lang/String;

    .line 47
    const-string v0, "iv_float"

    const-string v1, "iv_middle_screen_change"

    const-string v2, "ivBackward"

    const-string v3, "ivForward"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_NAMES:[Ljava/lang/String;

    .line 50
    const-string v0, "local_btn_rewind"

    const-string v1, "local_btn_forward"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_TAGS:[Ljava/lang/String;

    .line 53
    const-string v0, "iv_middle_pause"

    const-string v1, "vd_pause"

    const-string v2, "ivCenterPause"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->PAUSE_BUTTON_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static areAnyControlsVisible(Landroid/view/View;)Z
    .registers 4

    .line 142
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 143
    return v0

    .line 145
    :cond_4
    move v1, v0

    :goto_5
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->CONTROL_VISIBILITY_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1d

    .line 146
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->CONTROL_VISIBILITY_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 147
    invoke-static {v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->isViewVisiblyShowing(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 148
    const/4 p0, 0x1

    return p0

    .line 145
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 151
    :cond_1d
    return v0
.end method

.method public static attachLocalController(Ljava/lang/Object;Landroid/view/View;)V
    .registers 3

    .line 135
    if-eqz p0, :cond_11

    if-nez p1, :cond_5

    goto :goto_11

    .line 138
    :cond_5
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const p0, 0x7f0a9846

    invoke-virtual {p1, p0, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 139
    return-void

    .line 136
    :cond_11
    :goto_11
    return-void
.end method

.method public static cancelAutoHide(Ljava/lang/Object;)V
    .registers 1

    .line 295
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findRootViewForObject(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 296
    if-eqz p0, :cond_9

    .line 297
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->cancelPendingAutoHide(Landroid/view/View;)V

    .line 299
    :cond_9
    return-void
.end method

.method private static cancelPendingAutoHide(Landroid/view/View;)V
    .registers 3

    .line 317
    sget-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 318
    :try_start_3
    sget-object v1, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;

    .line 319
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_14

    .line 320
    if-eqz p0, :cond_13

    .line 321
    sget-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 323
    :cond_13
    return-void

    .line 319
    :catchall_14
    move-exception p0

    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw p0
.end method

.method private static findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    .line 563
    const/4 v0, 0x0

    if-eqz p0, :cond_2a

    if-nez p1, :cond_6

    goto :goto_2a

    .line 566
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 567
    if-eqz v1, :cond_29

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-nez v2, :cond_13

    goto :goto_29

    .line 570
    :cond_13
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, p1, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 571
    if-nez p1, :cond_24

    .line 572
    return-object v0

    .line 574
    :cond_24
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 568
    :cond_29
    :goto_29
    return-object v0

    .line 564
    :cond_2a
    :goto_2a
    return-object v0
.end method

.method private static findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 592
    nop

    .line 593
    :goto_1
    if-eqz p0, :cond_12

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_12

    .line 595
    :try_start_7
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_b
    .catch Ljava/lang/NoSuchFieldException; {:try_start_7 .. :try_end_b} :catch_c

    return-object p0

    .line 596
    :catch_c
    move-exception v0

    .line 597
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 598
    goto :goto_1

    .line 600
    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method private static varargs findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 605
    nop

    .line 606
    :goto_1
    if-eqz p0, :cond_16

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_16

    .line 608
    :try_start_7
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 609
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_f
    .catch Ljava/lang/NoSuchMethodException; {:try_start_7 .. :try_end_f} :catch_10

    .line 610
    return-object v0

    .line 611
    :catch_10
    move-exception v0

    .line 612
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 613
    goto :goto_1

    .line 615
    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findRootFromView(Landroid/view/View;)Landroid/view/View;
    .registers 6

    .line 504
    if-nez p0, :cond_4

    .line 505
    const/4 p0, 0x0

    return-object p0

    .line 507
    :cond_4
    nop

    .line 508
    const/4 v0, 0x0

    move-object v1, p0

    :goto_7
    const/16 v2, 0xa

    if-ge v0, v2, :cond_52

    if-eqz v1, :cond_52

    .line 509
    invoke-static {v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->getResourceEntryName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    .line 510
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LongVodPlayerView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_51

    .line 511
    const v3, 0x7f0a9846

    invoke-virtual {v1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_51

    .line 512
    const-string v3, "middle_root"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    .line 513
    const-string v3, "land_root"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    .line 514
    const-string v3, "portrait_root"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    goto :goto_51

    .line 517
    :cond_43
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 518
    instance-of v2, v1, Landroid/view/View;

    if-nez v2, :cond_4c

    .line 519
    goto :goto_52

    .line 521
    :cond_4c
    check-cast v1, Landroid/view/View;

    .line 508
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 515
    :cond_51
    :goto_51
    return-object v1

    .line 523
    :cond_52
    :goto_52
    return-object p0
.end method

.method private static findRootViewForObject(Ljava/lang/Object;)Landroid/view/View;
    .registers 7

    .line 474
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 475
    return-object v0

    .line 477
    :cond_4
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_f

    .line 478
    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findRootFromView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 481
    :cond_f
    :try_start_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "n2"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-static {v1, v2, v4}, Lapp/patches/ui/PlayerControlsSyncHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 482
    const/4 v2, 0x1

    if-eqz v1, :cond_2f

    .line 483
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 484
    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 485
    instance-of v4, v1, Landroid/view/View;

    if-eqz v4, :cond_2f

    .line 486
    check-cast v1, Landroid/view/View;

    return-object v1

    .line 489
    :cond_2f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "D0"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-static {v1, v4, v5}, Lapp/patches/ui/PlayerControlsSyncHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 490
    if-eqz v1, :cond_5c

    .line 491
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 492
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 493
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_5c

    .line 494
    move-object v1, p0

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 495
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_58

    check-cast v1, Landroid/view/View;

    goto :goto_5b

    :cond_58
    move-object v1, p0

    check-cast v1, Landroid/view/View;
    :try_end_5b
    .catchall {:try_start_f .. :try_end_5b} :catchall_5d

    :goto_5b
    return-object v1

    .line 499
    :cond_5c
    goto :goto_5e

    .line 498
    :catchall_5d
    move-exception p0

    .line 500
    :goto_5e
    return-object v0
.end method

.method private static getResourceEntryName(Landroid/view/View;)Ljava/lang/String;
    .registers 4

    .line 578
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 579
    return-object v0

    .line 582
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 583
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :cond_1a

    .line 584
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0
    :try_end_19
    .catchall {:try_start_4 .. :try_end_19} :catchall_1b

    return-object p0

    .line 587
    :cond_1a
    goto :goto_1c

    .line 586
    :catchall_1b
    move-exception p0

    .line 588
    :goto_1c
    return-object v0
.end method

.method static handleAutoHideTick(Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;)V
    .registers 4

    .line 75
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;->access$000(Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 76
    if-eqz v0, :cond_63

    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isViewAttached(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_63

    .line 79
    :cond_13
    sget-object v1, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 80
    :try_start_16
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p0, :cond_20

    .line 81
    monitor-exit v1

    return-void

    .line 83
    :cond_20
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_60

    .line 86
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;->access$100(Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_36

    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;->access$100(Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;)Ljava/lang/ref/WeakReference;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    goto :goto_37

    :cond_36
    move-object p0, v2

    .line 87
    :goto_37
    if-nez p0, :cond_3d

    .line 88
    invoke-static {v2, v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->resolveController(Ljava/lang/Object;Landroid/view/View;)Ljava/lang/Object;

    move-result-object p0

    .line 91
    :cond_3d
    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->areAnyControlsVisible(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_44

    .line 92
    return-void

    .line 96
    :cond_44
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isSeeking(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c

    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isPressing2xSpeed(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_51

    goto :goto_5c

    .line 101
    :cond_51
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isControllerPlaying(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    .line 102
    return-void

    .line 105
    :cond_58
    invoke-static {v0, p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->performAutoHide(Landroid/view/View;Ljava/lang/Object;)V

    .line 106
    return-void

    .line 97
    :cond_5c
    :goto_5c
    invoke-static {v0, p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->scheduleAutoHideInternal(Landroid/view/View;Ljava/lang/Object;)V

    .line 98
    return-void

    .line 84
    :catchall_60
    move-exception p0

    :try_start_61
    monitor-exit v1
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_60

    throw p0

    .line 77
    :cond_63
    :goto_63
    return-void
.end method

.method private static hasAnyActiveSkipSeekButton(Landroid/view/View;)Z
    .registers 5

    .line 348
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_NAMES:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_1a

    .line 349
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->isSkipOnlyActive(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 350
    return v3

    .line 348
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 353
    :cond_1a
    move v1, v0

    :goto_1b
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_TAGS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_32

    .line 354
    sget-object v2, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_TAGS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->isSkipOnlyActive(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 355
    return v3

    .line 353
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 358
    :cond_32
    return v0
.end method

.method private static hideSeekButtonIfNotSkipActive(Landroid/view/View;)V
    .registers 3

    .line 326
    if-eqz p0, :cond_21

    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isSkipOnlyActive(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_21

    .line 329
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 330
    const v0, 0x7f0a9834

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 331
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 332
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 333
    return-void

    .line 327
    :cond_21
    :goto_21
    return-void
.end method

.method private static isBottomChild(Landroid/view/View;)Z
    .registers 4

    .line 366
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 367
    return v0

    .line 369
    :cond_4
    const-string v1, "vd_pause"

    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->getResourceEntryName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 370
    return v0

    .line 372
    :cond_11
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 373
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_31

    .line 374
    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->getResourceEntryName(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 375
    const-string v1, "vd_land_bottom_controller"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    const-string v1, "cl_bottom_control"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    :cond_2f
    const/4 v0, 0x1

    :cond_30
    return v0

    .line 377
    :cond_31
    return v0
.end method

.method private static isControllerPlaying(Ljava/lang/Object;)Z
    .registers 7

    .line 436
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 437
    return v0

    .line 440
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 441
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LongVodPlayerView"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_7f

    const-string v3, "isPlaying"

    const/4 v4, 0x1

    if-eqz v2, :cond_49

    .line 442
    :try_start_17
    const-string v2, "e"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 443
    if-eqz v1, :cond_48

    .line 444
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 445
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 446
    if-eqz p0, :cond_48

    .line 447
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Class;

    invoke-static {v1, v3, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 448
    if-eqz v1, :cond_48

    .line 449
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 450
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_47

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_47

    move v0, v4

    :cond_47
    return v0

    .line 454
    :cond_48
    return v0

    .line 456
    :cond_49
    const-string v2, "H"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-static {v1, v2, v5}, Lapp/patches/ui/PlayerControlsSyncHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 457
    if-eqz v1, :cond_7e

    .line 458
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 459
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 460
    if-eqz p0, :cond_7e

    .line 461
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Class;

    invoke-static {v1, v3, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 462
    if-eqz v1, :cond_7e

    .line 463
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 464
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_7d

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_7a
    .catchall {:try_start_17 .. :try_end_7a} :catchall_7f

    if-eqz p0, :cond_7d

    move v0, v4

    :cond_7d
    return v0

    .line 469
    :cond_7e
    goto :goto_80

    .line 468
    :catchall_7f
    move-exception p0

    .line 470
    :goto_80
    return v0
.end method

.method private static isLoadingActive(Landroid/view/View;)Z
    .registers 7

    .line 381
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 382
    return v0

    .line 385
    :cond_4
    const/4 v1, 0x1

    :try_start_5
    const-string v2, "app.patches.ui.PlayerV2FixesHelper"

    .line 389
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 386
    invoke-static {v2, v0, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 390
    const-string v3, "isAnyLoadingActive"

    new-array v4, v1, [Ljava/lang/Class;

    const-class v5, Landroid/view/View;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 391
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 392
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_35

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_32
    .catchall {:try_start_5 .. :try_end_32} :catchall_36

    if-eqz v2, :cond_35

    .line 393
    return v1

    .line 396
    :cond_35
    goto :goto_37

    .line 395
    :catchall_36
    move-exception v2

    .line 397
    :goto_37
    const-string v2, "progressBar"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 398
    if-eqz v2, :cond_46

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_46

    .line 399
    return v1

    .line 401
    :cond_46
    const-string v2, "vd_surface_loading"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 402
    if-eqz v2, :cond_55

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_55

    .line 403
    return v1

    .line 405
    :cond_55
    const-string v2, "vd_include_load"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 406
    if-eqz v2, :cond_64

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_64

    .line 407
    return v1

    .line 409
    :cond_64
    const-string v2, "layout_loading"

    invoke-static {p0, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 410
    if-eqz p0, :cond_73

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_73

    move v0, v1

    :cond_73
    return v0
.end method

.method private static isPressing2xSpeed(Landroid/view/View;)Z
    .registers 2

    .line 414
    const-string v0, "tvPressSpeed"

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 415
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static isSeeking(Ljava/lang/Object;)Z
    .registers 5

    .line 419
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 420
    return v0

    .line 423
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LongVodPlayerView"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_31

    .line 424
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "P"

    invoke-static {v1, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 425
    if-eqz v1, :cond_31

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v2, v3, :cond_31

    .line 426
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 427
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_30
    .catchall {:try_start_4 .. :try_end_30} :catchall_32

    return p0

    .line 431
    :cond_31
    goto :goto_33

    .line 430
    :catchall_32
    move-exception p0

    .line 432
    :goto_33
    return v0
.end method

.method private static isSkipOnlyActive(Landroid/view/View;)Z
    .registers 3

    .line 362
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

.method private static isViewAttached(Landroid/view/View;)Z
    .registers 1

    .line 556
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    .line 557
    :catchall_5
    move-exception p0

    .line 558
    const/4 p0, 0x1

    return p0
.end method

.method private static isViewVisiblyShowing(Landroid/view/View;)Z
    .registers 5

    .line 155
    const/4 v0, 0x0

    if-eqz p0, :cond_40

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_40

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_15

    goto :goto_40

    .line 158
    :cond_15
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v3, 0x7f0a9834

    invoke-virtual {p0, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 159
    return v0

    .line 161
    :cond_25
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 162
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_3e

    .line 163
    check-cast p0, Landroid/view/View;

    .line 164
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3d

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    cmpg-float p0, p0, v2

    if-gtz p0, :cond_3e

    .line 165
    :cond_3d
    return v0

    .line 168
    :cond_3e
    const/4 p0, 0x1

    return p0

    .line 156
    :cond_40
    :goto_40
    return v0
.end method

.method public static kickAutoHide(Ljava/lang/Object;)V
    .registers 4

    .line 261
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findRootViewForObject(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 262
    if-nez v0, :cond_7

    .line 263
    return-void

    .line 265
    :cond_7
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->resolveController(Ljava/lang/Object;Landroid/view/View;)Ljava/lang/Object;

    move-result-object v1

    .line 266
    if-eqz v1, :cond_1c

    instance-of p0, p0, Landroid/view/View;

    if-nez p0, :cond_1c

    .line 267
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const v2, 0x7f0a9846

    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 269
    :cond_1c
    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->areAnyControlsVisible(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_26

    .line 270
    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->cancelPendingAutoHide(Landroid/view/View;)V

    .line 271
    return-void

    .line 273
    :cond_26
    invoke-static {v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->isControllerPlaying(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 274
    invoke-static {v0, v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->scheduleAutoHideInternal(Landroid/view/View;Ljava/lang/Object;)V

    .line 276
    :cond_2f
    return-void
.end method

.method public static onLocalLoadingEnded(Ljava/lang/Object;)V
    .registers 3

    .line 286
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findRootViewForObject(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 287
    if-eqz v0, :cond_10

    .line 288
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->attachLocalController(Ljava/lang/Object;Landroid/view/View;)V

    .line 289
    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isLoadingActive(Landroid/view/View;)Z

    move-result v1

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->syncLoadingButtons(Landroid/view/View;Z)V

    .line 291
    :cond_10
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V

    .line 292
    return-void
.end method

.method public static onOnlineLoadingEnded(Ljava/lang/Object;)V
    .registers 3

    .line 279
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_e

    .line 280
    move-object v0, p0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isLoadingActive(Landroid/view/View;)Z

    move-result v1

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->syncLoadingButtons(Landroid/view/View;Z)V

    .line 282
    :cond_e
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->kickAutoHide(Ljava/lang/Object;)V

    .line 283
    return-void
.end method

.method private static performAutoHide(Landroid/view/View;Ljava/lang/Object;)V
    .registers 7

    .line 110
    if-eqz p1, :cond_55

    .line 111
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 112
    const-string v1, "LongVodPlayerView"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    .line 113
    nop

    .line 115
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "hideBottomController"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    .line 114
    invoke-static {v0, v2, v3}, Lapp/patches/ui/PlayerControlsSyncHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 116
    if-eqz v0, :cond_30

    .line 117
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    :cond_30
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isLoadingActive(Landroid/view/View;)Z

    move-result p1

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerControlsSyncHelper;->syncLoadingButtons(Landroid/view/View;Z)V

    .line 120
    return-void

    .line 122
    :cond_38
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "x1"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-static {v0, v2, v3}, Lapp/patches/ui/PlayerControlsSyncHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 123
    if-eqz v0, :cond_55

    .line 124
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isLoadingActive(Landroid/view/View;)Z

    move-result p1

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerControlsSyncHelper;->syncLoadingButtons(Landroid/view/View;Z)V
    :try_end_52
    .catchall {:try_start_2 .. :try_end_52} :catchall_53

    .line 126
    return-void

    .line 129
    :catchall_53
    move-exception p1

    goto :goto_56

    .line 130
    :cond_55
    nop

    .line 131
    :goto_56
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isLoadingActive(Landroid/view/View;)Z

    move-result p1

    invoke-static {p0, p1}, Lapp/patches/ui/PlayerControlsSyncHelper;->syncLoadingButtons(Landroid/view/View;Z)V

    .line 132
    return-void
.end method

.method private static resolveController(Ljava/lang/Object;Landroid/view/View;)Ljava/lang/Object;
    .registers 5

    .line 527
    if-eqz p0, :cond_7

    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_7

    .line 528
    return-object p0

    .line 530
    :cond_7
    const-string v0, "LongVodPlayerView"

    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 531
    return-object p0

    .line 533
    :cond_1a
    nop

    .line 534
    const/4 p0, 0x0

    :goto_1c
    const/16 v1, 0xa

    if-ge p0, v1, :cond_53

    if-eqz p1, :cond_53

    .line 535
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 536
    return-object p1

    .line 538
    :cond_31
    const v1, 0x7f0a9846

    invoke-virtual {p1, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    .line 539
    instance-of v2, v1, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_45

    .line 540
    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 541
    if-eqz v1, :cond_45

    .line 542
    return-object v1

    .line 545
    :cond_45
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 546
    instance-of v1, p1, Landroid/view/View;

    if-nez v1, :cond_4e

    .line 547
    goto :goto_53

    .line 549
    :cond_4e
    check-cast p1, Landroid/view/View;

    .line 534
    add-int/lit8 p0, p0, 0x1

    goto :goto_1c

    .line 551
    :cond_53
    :goto_53
    const/4 p0, 0x0

    return-object p0
.end method

.method private static restoreButtonVisible(Landroid/view/View;)V
    .registers 3

    .line 336
    if-nez p0, :cond_3

    .line 337
    return-void

    .line 339
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_d

    .line 340
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 342
    :cond_d
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1a

    .line 343
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 345
    :cond_1a
    return-void
.end method

.method public static restoreCenterButtonsOnShow(Landroid/view/View;)V
    .registers 5

    .line 233
    if-nez p0, :cond_3

    .line 234
    return-void

    .line 236
    :cond_3
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->getResourceEntryName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    .line 237
    const-string v1, "centerControlLayout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "ivForward"

    const-string v3, "ivBackward"

    if-eqz v1, :cond_3c

    .line 238
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findRootFromView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 239
    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->isLoadingActive(Landroid/view/View;)Z

    move-result v0

    .line 240
    invoke-static {p0, v3}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->restoreButtonVisible(Landroid/view/View;)V

    .line 241
    invoke-static {p0, v2}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->restoreButtonVisible(Landroid/view/View;)V

    .line 242
    const-string v1, "ivCenterPause"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 243
    if-eqz p0, :cond_3b

    .line 244
    if-eqz v0, :cond_38

    .line 245
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3b

    .line 247
    :cond_38
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->restoreButtonVisible(Landroid/view/View;)V

    .line 250
    :cond_3b
    :goto_3b
    return-void

    .line 252
    :cond_3c
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    .line 253
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    .line 254
    const-string v1, "iv_float"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    .line 255
    const-string v1, "iv_middle_screen_change"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 256
    :cond_58
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->restoreButtonVisible(Landroid/view/View;)V

    .line 258
    :cond_5b
    return-void
.end method

.method private static scheduleAutoHideInternal(Landroid/view/View;Ljava/lang/Object;)V
    .registers 5

    .line 302
    if-nez p0, :cond_3

    .line 303
    return-void

    .line 305
    :cond_3
    new-instance v0, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;

    invoke-direct {v0, p0, p1}, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;-><init>(Landroid/view/View;Ljava/lang/Object;)V

    .line 306
    sget-object p1, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 307
    :try_start_b
    sget-object v1, Lapp/patches/ui/PlayerControlsSyncHelper;->PENDING_AUTO_HIDE:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;

    .line 308
    if-eqz p0, :cond_1a

    .line 309
    sget-object v1, Lapp/patches/ui/PlayerControlsSyncHelper;->MAIN:Landroid/os/Handler;

    invoke-virtual {v1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 311
    :cond_1a
    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_23

    .line 312
    sget-object p0, Lapp/patches/ui/PlayerControlsSyncHelper;->MAIN:Landroid/os/Handler;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 313
    return-void

    .line 311
    :catchall_23
    move-exception p0

    :try_start_24
    monitor-exit p1
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw p0
.end method

.method public static syncLoadingButtons(Landroid/view/View;Z)V
    .registers 10

    .line 176
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findRootFromView(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 177
    if-nez p0, :cond_7

    .line 178
    return-void

    .line 180
    :cond_7
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->areAnyControlsVisible(Landroid/view/View;)Z

    move-result v0

    .line 181
    const-string v1, "centerControlLayout"

    invoke-static {p0, v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 183
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-nez v0, :cond_af

    .line 184
    move v0, v3

    :goto_17
    sget-object v4, Lapp/patches/ui/PlayerControlsSyncHelper;->PAUSE_BUTTON_NAMES:[Ljava/lang/String;

    array-length v4, v4

    const/4 v5, 0x0

    const v6, 0x7f0a9834

    if-ge v0, v4, :cond_41

    .line 185
    sget-object v4, Lapp/patches/ui/PlayerControlsSyncHelper;->PAUSE_BUTTON_NAMES:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 186
    if-eqz v4, :cond_3e

    invoke-static {v4}, Lapp/patches/ui/PlayerControlsSyncHelper;->isBottomChild(Landroid/view/View;)Z

    move-result v7

    if-nez v7, :cond_3e

    .line 187
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 188
    invoke-virtual {v4, v6, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 189
    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 184
    :cond_3e
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 192
    :cond_41
    move v0, v3

    :goto_42
    sget-object v4, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_NAMES:[Ljava/lang/String;

    array-length v4, v4

    if-ge v0, v4, :cond_55

    .line 193
    sget-object v4, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_NAMES:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-static {p0, v4}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/ui/PlayerControlsSyncHelper;->hideSeekButtonIfNotSkipActive(Landroid/view/View;)V

    .line 192
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 195
    :cond_55
    move v0, v3

    :goto_56
    sget-object v4, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_TAGS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v0, v4, :cond_69

    .line 196
    sget-object v4, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_TAGS:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/ui/PlayerControlsSyncHelper;->hideSeekButtonIfNotSkipActive(Landroid/view/View;)V

    .line 195
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 199
    :cond_69
    if-eqz v1, :cond_df

    .line 200
    const-string p0, "progressBar"

    invoke-static {v1, p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 201
    if-nez p1, :cond_7e

    if-eqz p0, :cond_7c

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_7c

    goto :goto_7e

    :cond_7c
    move p0, v3

    goto :goto_7f

    :cond_7e
    :goto_7e
    const/4 p0, 0x1

    .line 202
    :goto_7f
    if-eqz p0, :cond_96

    .line 203
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 204
    invoke-virtual {v1, v6, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 205
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 206
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Landroid/view/View;->setTranslationY(F)V

    .line 207
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_ae

    .line 208
    :cond_96
    invoke-static {v1}, Lapp/patches/ui/PlayerControlsSyncHelper;->hasAnyActiveSkipSeekButton(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_ae

    .line 209
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 210
    invoke-virtual {v1, v6, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 211
    const/16 p0, 0x8

    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 212
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 214
    :cond_ae
    :goto_ae
    goto :goto_df

    .line 216
    :cond_af
    if-eqz v1, :cond_b7

    .line 217
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 218
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 220
    :cond_b7
    move p1, v3

    :goto_b8
    sget-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_cb

    .line 221
    sget-object v0, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_NAMES:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {p0, v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerControlsSyncHelper;->restoreButtonVisible(Landroid/view/View;)V

    .line 220
    add-int/lit8 p1, p1, 0x1

    goto :goto_b8

    .line 223
    :cond_cb
    nop

    :goto_cc
    sget-object p1, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_TAGS:[Ljava/lang/String;

    array-length p1, p1

    if-ge v3, p1, :cond_df

    .line 224
    sget-object p1, Lapp/patches/ui/PlayerControlsSyncHelper;->SEEK_BUTTON_TAGS:[Ljava/lang/String;

    aget-object p1, p1, v3

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lapp/patches/ui/PlayerControlsSyncHelper;->restoreButtonVisible(Landroid/view/View;)V

    .line 223
    add-int/lit8 v3, v3, 0x1

    goto :goto_cc

    .line 227
    :cond_df
    :goto_df
    return-void
.end method
