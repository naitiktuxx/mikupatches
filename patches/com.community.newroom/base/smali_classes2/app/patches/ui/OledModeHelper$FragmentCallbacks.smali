.class final Lapp/patches/ui/OledModeHelper$FragmentCallbacks;
.super Landroidx/fragment/app/FragmentManager$k;
.source "OledModeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/OledModeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FragmentCallbacks"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method static bridge synthetic -$$Nest$fgetactivity(Lapp/patches/ui/OledModeHelper$FragmentCallbacks;)Landroid/app/Activity;
    .registers 1

    iget-object p0, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 491
    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$k;-><init>()V

    .line 492
    iput-object p1, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->activity:Landroid/app/Activity;

    .line 493
    return-void
.end method

.method private applySurfaceForFragment(Landroidx/fragment/app/Fragment;Landroid/view/View;)V
    .registers 5

    .line 515
    iget-object v0, p0, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 516
    if-eqz p2, :cond_b

    .line 517
    invoke-static {p2, v0}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smapplyToViewTree(Landroid/view/View;Z)V

    .line 519
    :cond_b
    instance-of p2, p1, Landroidx/fragment/app/DialogFragment;

    if-eqz p2, :cond_4c

    .line 521
    :try_start_f
    check-cast p1, Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p1}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    .line 522
    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_4a

    .line 523
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 524
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    .line 525
    invoke-static {p1, p2, v0}, Lapp/patches/ui/OledModeHelper;->-$$Nest$smapplyToWindowAndTree(Landroid/view/Window;Landroid/view/View;Z)V

    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->applyIfBottomSheet(Landroid/view/Window;)V

    .line 526
    if-eqz p2, :cond_4a

    .line 528
    invoke-static {}, Lapp/patches/ui/OledModeHelper;->-$$Nest$sfgetsHookedDecorViews()Ljava/util/Set;

    move-result-object v0

    monitor-enter v0
    :try_end_2f
    .catchall {:try_start_f .. :try_end_2f} :catchall_4b

    .line 529
    :try_start_2f
    invoke-static {}, Lapp/patches/ui/OledModeHelper;->-$$Nest$sfgetsHookedDecorViews()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    .line 530
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_2f .. :try_end_38} :catchall_47

    .line 531
    if-eqz v1, :cond_4a

    .line 532
    :try_start_3a
    invoke-virtual {p2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;

    invoke-direct {v1, p0, p1, p2}, Lapp/patches/ui/OledModeHelper$FragmentCallbacks$1;-><init>(Lapp/patches/ui/OledModeHelper$FragmentCallbacks;Landroid/view/Window;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_46
    .catchall {:try_start_3a .. :try_end_46} :catchall_4b

    goto :goto_4a

    .line 530
    :catchall_47
    move-exception p1

    :try_start_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    :try_start_49
    throw p1
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_4b

    .line 543
    :cond_4a
    :goto_4a
    goto :goto_4c

    .line 542
    :catchall_4b
    move-exception p1

    .line 545
    :cond_4c
    :goto_4c
    return-void
.end method


# virtual methods
.method public onFragmentResumed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 509
    instance-of p1, p2, Landroidx/fragment/app/DialogFragment;

    if-eqz p1, :cond_8

    .line 510
    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->applySurfaceForFragment(Landroidx/fragment/app/Fragment;Landroid/view/View;)V

    .line 512
    :cond_8
    return-void
.end method

.method public onFragmentStarted(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 502
    instance-of p1, p2, Landroidx/fragment/app/DialogFragment;

    if-eqz p1, :cond_8

    .line 503
    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->applySurfaceForFragment(Landroidx/fragment/app/Fragment;Landroid/view/View;)V

    .line 505
    :cond_8
    return-void
.end method

.method public onFragmentViewCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;)V
    .registers 5

    .line 497
    invoke-direct {p0, p2, p3}, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;->applySurfaceForFragment(Landroidx/fragment/app/Fragment;Landroid/view/View;)V

    .line 498
    return-void
.end method
