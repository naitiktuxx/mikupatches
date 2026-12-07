.class final Lapp/patches/ui/OledModeHelper$LifecycleCallbacks;
.super Ljava/lang/Object;
.source "OledModeHelper.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/OledModeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LifecycleCallbacks"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/OledModeHelper-IA;)V
    .registers 2

    invoke-direct {p0}, Lapp/patches/ui/OledModeHelper$LifecycleCallbacks;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 456
    invoke-static {p1}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smattachActivityHooks(Landroid/app/Activity;)V

    .line 457
    invoke-static {p1}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smapplyToActivity(Landroid/app/Activity;)V

    .line 458
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 4

    .line 482
    invoke-static {}, Lapp/patches/ui/OledModeHelper;->-$$Nest$sfgetsActivities()Ljava/util/Set;

    move-result-object v0

    monitor-enter v0

    .line 483
    :try_start_5
    invoke-static {}, Lapp/patches/ui/OledModeHelper;->-$$Nest$sfgetsActivities()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 484
    monitor-exit v0

    .line 485
    return-void

    .line 484
    :catchall_e
    move-exception p1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_e

    throw p1
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    .line 472
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .line 468
    invoke-static {p1}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smapplyToActivity(Landroid/app/Activity;)V

    .line 469
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 478
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .line 462
    invoke-static {p1}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smattachActivityHooks(Landroid/app/Activity;)V

    .line 463
    invoke-static {p1}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smapplyToActivity(Landroid/app/Activity;)V

    .line 464
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .line 475
    return-void
.end method
