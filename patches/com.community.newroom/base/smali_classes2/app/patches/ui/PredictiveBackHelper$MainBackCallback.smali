.class final Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;
.super Landroidx/activity/u;
.source "PredictiveBackHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PredictiveBackHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MainBackCallback"
.end annotation


# instance fields
.field private final activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/activity/ComponentActivity;",
            ">;"
        }
    .end annotation
.end field

.field private currentTabIndex:I

.field private final delegate:Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;

.field private homeTabIndex:I

.field private isCurrentHome:Z

.field private suppressRecord:Z

.field private final tabHistory:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/activity/ComponentActivity;Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;)V
    .registers 5

    .line 323
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroidx/activity/u;-><init>(Z)V

    .line 316
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    .line 317
    iput v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->homeTabIndex:I

    .line 318
    iput v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->currentTabIndex:I

    .line 319
    const/4 v1, 0x1

    iput-boolean v1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->isCurrentHome:Z

    .line 320
    iput-boolean v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->suppressRecord:Z

    .line 324
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->activityRef:Ljava/lang/ref/WeakReference;

    .line 325
    iput-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->delegate:Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;

    .line 326
    return-void
.end method

.method private syncEnabled()V
    .registers 3

    .line 357
    iget-boolean v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->isCurrentHome:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_f

    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v1, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    .line 358
    :cond_f
    :goto_f
    invoke-virtual {p0}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->isEnabled()Z

    move-result v0

    if-eq v0, v1, :cond_18

    .line 359
    invoke-virtual {p0, v1}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->setEnabled(Z)V

    .line 361
    :cond_18
    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .registers 5

    .line 365
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->delegate:Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;

    invoke-interface {v0}, Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;->handleWebBackIfNeeded()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 366
    return-void

    .line 368
    :cond_9
    nop

    .line 369
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_33

    .line 370
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    iget-object v2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 371
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    iget-object v2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_4b

    .line 372
    :cond_33
    iget-boolean v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->isCurrentHome:Z

    if-nez v0, :cond_4a

    .line 373
    iget v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->homeTabIndex:I

    .line 374
    iget-object v2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 375
    iget-object v2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    iget v3, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->homeTabIndex:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4b

    .line 372
    :cond_4a
    const/4 v0, -0x1

    .line 377
    :goto_4b
    const/4 v2, 0x0

    if-ltz v0, :cond_72

    iget v3, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->currentTabIndex:I

    if-eq v0, v3, :cond_72

    .line 378
    iput v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->currentTabIndex:I

    .line 379
    iget v3, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->homeTabIndex:I

    if-ne v0, v3, :cond_5a

    move v3, v1

    goto :goto_5b

    :cond_5a
    move v3, v2

    :goto_5b
    iput-boolean v3, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->isCurrentHome:Z

    .line 380
    invoke-direct {p0}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->syncEnabled()V

    .line 381
    iput-boolean v1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->suppressRecord:Z

    .line 383
    :try_start_62
    iget-object v1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->delegate:Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;

    invoke-interface {v1, v0}, Lapp/patches/ui/PredictiveBackHelper$MainBackDelegate;->selectMainTab(I)V
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_6e

    .line 385
    iput-boolean v2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->suppressRecord:Z

    .line 386
    nop

    .line 387
    invoke-direct {p0}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->syncEnabled()V

    .line 388
    return-void

    .line 385
    :catchall_6e
    move-exception v0

    iput-boolean v2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->suppressRecord:Z

    .line 386
    throw v0

    .line 390
    :cond_72
    invoke-virtual {p0, v2}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->setEnabled(Z)V

    .line 391
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/activity/ComponentActivity;

    .line 392
    if-eqz v0, :cond_8c

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_8c

    .line 393
    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->l()V

    .line 395
    :cond_8c
    return-void
.end method

.method onTabSelected(IZ)V
    .registers 5

    .line 329
    iput p1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->currentTabIndex:I

    .line 330
    iput-boolean p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->isCurrentHome:Z

    .line 331
    if-eqz p2, :cond_8

    .line 332
    iput p1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->homeTabIndex:I

    .line 334
    :cond_8
    iget-boolean v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->suppressRecord:Z

    if-nez v0, :cond_59

    .line 335
    if-eqz p2, :cond_1d

    .line 336
    iget-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 337
    iget-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 339
    :cond_1d
    iget-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_30

    .line 340
    iget-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    iget v0, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->homeTabIndex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 343
    :cond_30
    iget-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    :goto_38
    if-lt p2, v0, :cond_50

    .line 344
    iget-object v1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, p1, :cond_4d

    .line 345
    iget-object v1, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 343
    :cond_4d
    add-int/lit8 p2, p2, -0x1

    goto :goto_38

    .line 348
    :cond_50
    iget-object p2, p0, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->tabHistory:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    :cond_59
    :goto_59
    invoke-direct {p0}, Lapp/patches/ui/PredictiveBackHelper$MainBackCallback;->syncEnabled()V

    .line 352
    return-void
.end method
