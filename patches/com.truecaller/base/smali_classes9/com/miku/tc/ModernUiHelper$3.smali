.class Lcom/miku/tc/ModernUiHelper$3;
.super Ljava/lang/Object;
.source "ModernUiHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/ModernUiHelper;->setup(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastTab:I

.field private tick:I

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$appBar:Landroid/view/View;

.field final synthetic val$az:Lcom/miku/tc/HeaderAndDockViews$AzIndexView;

.field final synthetic val$botBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;

.field final synthetic val$bottomBar:Landroid/view/View;

.field final synthetic val$bottomDivider:Landroid/view/View;

.field final synthetic val$capsule:Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$dockPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

.field final synthetic val$fab:Landroid/view/View;

.field final synthetic val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

.field final synthetic val$floatingGroup:Landroid/view/View;

.field final synthetic val$frag:Landroid/view/View;

.field final synthetic val$header:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

.field final synthetic val$msgBadge:Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;

.field final synthetic val$root:Landroid/view/ViewGroup;

.field final synthetic val$topBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/View;Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;Landroid/view/View;Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;Lcom/miku/tc/BlurEngine$BackdropGlassFrame;Lcom/miku/tc/HeaderAndDockViews$AzIndexView;Lcom/miku/tc/BlurEngine$SeamlessBlurView;Lcom/miku/tc/BlurEngine$SeamlessBlurView;Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 479
    iput-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$floatingGroup:Landroid/view/View;

    iput-object p2, p0, Lcom/miku/tc/ModernUiHelper$3;->val$bottomDivider:Landroid/view/View;

    iput-object p3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$content:Landroid/view/ViewGroup;

    iput-object p4, p0, Lcom/miku/tc/ModernUiHelper$3;->val$root:Landroid/view/ViewGroup;

    iput-object p5, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    iput-object p6, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    iput-object p7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$appBar:Landroid/view/View;

    iput-object p8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fab:Landroid/view/View;

    iput-object p9, p0, Lcom/miku/tc/ModernUiHelper$3;->val$msgBadge:Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;

    iput-object p10, p0, Lcom/miku/tc/ModernUiHelper$3;->val$bottomBar:Landroid/view/View;

    iput-object p11, p0, Lcom/miku/tc/ModernUiHelper$3;->val$header:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    iput-object p12, p0, Lcom/miku/tc/ModernUiHelper$3;->val$capsule:Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

    iput-object p13, p0, Lcom/miku/tc/ModernUiHelper$3;->val$dockPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    iput-object p14, p0, Lcom/miku/tc/ModernUiHelper$3;->val$az:Lcom/miku/tc/HeaderAndDockViews$AzIndexView;

    iput-object p15, p0, Lcom/miku/tc/ModernUiHelper$3;->val$topBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$botBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    move-object/from16 p1, p17

    iput-object p1, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 480
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/ModernUiHelper$3;->lastTab:I

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 11

    .line 485
    invoke-static {}, Lcom/miku/tc/BlurEngine;->isInBlurDraw()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 486
    :cond_0
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$floatingGroup:Landroid/view/View;

    invoke-static {v0}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 487
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$bottomDivider:Landroid/view/View;

    invoke-static {v0}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 488
    nop

    .line 489
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    .line 490
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$content:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v3

    iget-object v4, p0, Lcom/miku/tc/ModernUiHelper$3;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v4

    invoke-virtual {v0, v3, v2, v4, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 491
    invoke-static {v1}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 492
    move v0, v1

    .line 494
    :goto_1
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    .line 495
    iget-object v4, p0, Lcom/miku/tc/ModernUiHelper$3;->val$root:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    .line 496
    iget-object v5, p0, Lcom/miku/tc/ModernUiHelper$3;->val$root:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getTop()I

    move-result v5

    if-gtz v5, :cond_5

    iget-object v5, p0, Lcom/miku/tc/ModernUiHelper$3;->val$root:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v5

    if-gtz v5, :cond_5

    iget-object v5, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    .line 497
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v5

    if-gtz v5, :cond_5

    if-lez v3, :cond_3

    if-lez v4, :cond_3

    if-lt v4, v3, :cond_5

    :cond_3
    if-lez v4, :cond_4

    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    .line 499
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v3, :cond_4

    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    if-ge v3, v4, :cond_4

    goto :goto_2

    :cond_4
    move v3, v2

    goto :goto_3

    :cond_5
    :goto_2
    move v3, v1

    .line 500
    :goto_3
    if-eqz v3, :cond_6

    .line 501
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-static {v3}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smconfigureEdgeToEdge(Landroid/view/Window;)V

    .line 502
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$root:Landroid/view/ViewGroup;

    invoke-static {v3}, Lcom/miku/tc/UiTheme;->enforceFullBleedParents(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 503
    invoke-static {v1}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 504
    move v0, v1

    .line 507
    :cond_6
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Lcom/miku/tc/ModernUiHelper$3;->val$appBar:Landroid/view/View;

    invoke-static {v3, v4}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smensureMessagesSearchTopMargin(Landroid/app/Activity;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 508
    move v0, v1

    .line 510
    :cond_7
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fab:Landroid/view/View;

    const/4 v4, 0x0

    if-eqz v3, :cond_9

    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fab:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTranslationY()F

    move-result v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_8

    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fab:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTranslationX()F

    move-result v3

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_9

    .line 511
    :cond_8
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fab:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 512
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fab:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 515
    :cond_9
    iget-object v3, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/miku/tc/GestureController;->readLiveTab(Landroid/app/Activity;)I

    move-result v5

    .line 516
    iget v3, p0, Lcom/miku/tc/ModernUiHelper$3;->lastTab:I

    if-eq v5, v3, :cond_a

    move v3, v1

    goto :goto_4

    :cond_a
    move v3, v2

    .line 517
    :goto_4
    if-nez v3, :cond_b

    iget v6, p0, Lcom/miku/tc/ModernUiHelper$3;->tick:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/miku/tc/ModernUiHelper$3;->tick:I

    rem-int/lit8 v6, v6, 0x18

    if-nez v6, :cond_c

    .line 518
    :cond_b
    iget-object v6, p0, Lcom/miku/tc/ModernUiHelper$3;->val$msgBadge:Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;

    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$bottomBar:Landroid/view/View;

    invoke-static {v7}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smreadMessagesBadgeCount(Landroid/view/View;)I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;->setCount(I)V

    .line 520
    :cond_c
    const/4 v6, 0x2

    if-eqz v3, :cond_13

    .line 521
    iget v7, p0, Lcom/miku/tc/ModernUiHelper$3;->lastTab:I

    .line 522
    iput v5, p0, Lcom/miku/tc/ModernUiHelper$3;->lastTab:I

    .line 523
    invoke-static {v5}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$sfputsActiveTab(I)V

    .line 524
    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$header:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {v8, v5}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->setTab(I)V

    .line 525
    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$capsule:Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

    const/4 v9, -0x1

    if-eq v7, v9, :cond_d

    move v7, v1

    goto :goto_5

    :cond_d
    move v7, v2

    :goto_5
    invoke-virtual {v8, v5, v7}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;->setActiveTab(IZ)V

    .line 526
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$dockPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-static {v7, v5}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smupdateDockIcons(Landroid/view/ViewGroup;I)V

    .line 527
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$az:Lcom/miku/tc/HeaderAndDockViews$AzIndexView;

    const/16 v8, 0x8

    if-ne v5, v6, :cond_e

    move v9, v2

    goto :goto_6

    :cond_e
    move v9, v8

    :goto_6
    invoke-virtual {v7, v9}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->setVisibility(I)V

    .line 528
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$az:Lcom/miku/tc/HeaderAndDockViews$AzIndexView;

    invoke-virtual {v7, v4}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->setTranslationX(F)V

    .line 529
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 530
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    invoke-virtual {v7, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 531
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v7, v9}, Landroid/view/View;->setAlpha(F)V

    .line 532
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$appBar:Landroid/view/View;

    if-eqz v7, :cond_10

    .line 533
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$appBar:Landroid/view/View;

    invoke-virtual {v7, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 534
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$appBar:Landroid/view/View;

    if-ne v5, v1, :cond_f

    move v8, v2

    :cond_f
    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    .line 536
    :cond_10
    if-ne v5, v6, :cond_11

    .line 537
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    invoke-static {v7, v8}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smprepareContactsList(Landroid/app/Activity;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_12

    move v0, v1

    goto :goto_7

    .line 538
    :cond_11
    if-nez v5, :cond_12

    .line 539
    iget-object v7, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    invoke-static {v7, v8}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smprepareCallsList(Landroid/app/Activity;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_12

    move v0, v1

    .line 541
    :cond_12
    :goto_7
    invoke-static {v1}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 545
    :cond_13
    nop

    .line 546
    nop

    .line 547
    const/4 v7, 0x0

    if-nez v5, :cond_15

    .line 548
    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    const v9, 0x7f0a0a6e

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 549
    instance-of v9, v8, Landroid/view/ViewGroup;

    if-eqz v9, :cond_14

    .line 550
    move-object v7, v8

    check-cast v7, Landroid/view/ViewGroup;

    .line 551
    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$sfputsHistoryListRef(Ljava/lang/ref/WeakReference;)V

    .line 552
    invoke-static {v7}, Lcom/miku/tc/ModernUiHelper;->computeVerticalScrollOffset(Landroid/view/ViewGroup;)F

    move-result v8

    .line 553
    invoke-static {v8}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$sfputsCallsScrollPx(F)V

    goto :goto_8

    .line 555
    :cond_14
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smreadCallsLazyScrollPx()F

    move-result v8

    .line 556
    invoke-static {v8}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$sfputsCallsScrollPx(F)V

    .line 558
    :goto_8
    goto :goto_a

    :cond_15
    if-ne v5, v6, :cond_1a

    .line 559
    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    const v9, 0x7f0a054b

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 560
    instance-of v9, v8, Landroid/view/ViewGroup;

    if-eqz v9, :cond_1a

    .line 561
    move-object v7, v8

    check-cast v7, Landroid/view/ViewGroup;

    .line 562
    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$sfputsContactsListRef(Ljava/lang/ref/WeakReference;)V

    .line 563
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    instance-of v8, v8, Landroid/view/View;

    if-eqz v8, :cond_16

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v8

    if-lez v8, :cond_16

    move v8, v1

    goto :goto_9

    :cond_16
    move v8, v2

    .line 564
    :goto_9
    if-nez v3, :cond_17

    if-nez v8, :cond_17

    iget v8, p0, Lcom/miku/tc/ModernUiHelper$3;->tick:I

    rem-int/lit8 v8, v8, 0x10

    if-nez v8, :cond_19

    .line 565
    :cond_17
    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    iget-object v9, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    invoke-static {v8, v9}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smprepareContactsList(Landroid/app/Activity;Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_18

    move v0, v1

    .line 566
    :cond_18
    invoke-static {v7}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smhideContactsSafeBanner(Landroid/view/ViewGroup;)V

    .line 568
    :cond_19
    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    invoke-static {v8, v7}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$smstyleContactsRows(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 569
    invoke-static {v7}, Lcom/miku/tc/ModernUiHelper;->computeVerticalScrollOffset(Landroid/view/ViewGroup;)F

    move-result v8

    .line 570
    invoke-static {v8}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$sfputsContactsScrollPx(F)V

    goto :goto_a

    .line 574
    :cond_1a
    move v8, v4

    :goto_a
    if-eqz v0, :cond_1b

    .line 575
    return v2

    .line 578
    :cond_1b
    if-eqz v7, :cond_1c

    invoke-static {v7}, Lcom/miku/tc/ModernUiHelper;->computeScrollKey(Landroid/view/ViewGroup;)F

    move-result v0

    goto :goto_b

    :cond_1c
    move v0, v8

    .line 579
    :goto_b
    invoke-static {v0}, Lcom/miku/tc/ModernUiHelper;->-$$Nest$sfputsLastBlurScrollKey(F)V

    .line 582
    if-eqz v5, :cond_1e

    if-ne v5, v6, :cond_1d

    goto :goto_c

    .line 588
    :cond_1d
    iget-object v2, p0, Lcom/miku/tc/ModernUiHelper$3;->val$topBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    iget-object v6, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    invoke-static {v6, v1}, Lcom/miku/tc/UiTheme;->topBlurHeight(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v2, v6}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->setVisibleHeight(I)V

    goto :goto_d

    .line 583
    :cond_1e
    :goto_c
    iget-object v2, p0, Lcom/miku/tc/ModernUiHelper$3;->val$header:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {v2, v5, v8, v7}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->updateForScroll(IFLandroid/view/ViewGroup;)F

    move-result v2

    .line 584
    iget-object v6, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    invoke-static {v6, v5}, Lcom/miku/tc/UiTheme;->topBlurHeight(Landroid/content/Context;I)I

    move-result v6

    .line 585
    iget-object v8, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    invoke-static {v8}, Lcom/miku/tc/UiTheme;->headerBtnTop(Landroid/content/Context;)I

    move-result v8

    iget-object v9, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    const/high16 v10, 0x42c80000    # 100.0f

    invoke-static {v9, v10}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v9

    add-int/2addr v8, v9

    iget-object v9, p0, Lcom/miku/tc/ModernUiHelper$3;->val$activity:Landroid/app/Activity;

    const/high16 v10, 0x42880000    # 68.0f

    invoke-static {v9, v10}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v9

    add-int/2addr v8, v9

    .line 586
    iget-object v9, p0, Lcom/miku/tc/ModernUiHelper$3;->val$topBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    int-to-float v10, v6

    sub-int/2addr v8, v6

    int-to-float v6, v8

    mul-float/2addr v6, v2

    add-float/2addr v10, v6

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v9, v2}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->setVisibleHeight(I)V

    .line 587
    nop

    .line 592
    :goto_d
    if-eqz v7, :cond_1f

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v4

    :cond_1f
    move v8, v4

    .line 593
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    .line 594
    if-nez v3, :cond_20

    iget-object v6, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    move v7, v0

    invoke-static/range {v5 .. v10}, Lcom/miku/tc/BlurEngine;->shouldRefresh(ILandroid/view/View;FFJ)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_e

    :cond_20
    move v7, v0

    .line 595
    :goto_e
    move v9, v8

    move v8, v7

    move v7, v5

    iget-object v5, p0, Lcom/miku/tc/ModernUiHelper$3;->val$frag:Landroid/view/View;

    const/4 v6, 0x0

    move v10, v3

    invoke-static/range {v5 .. v10}, Lcom/miku/tc/BlurEngine;->refreshSnapshot(Landroid/view/View;Landroid/view/View;IFFZ)Z

    .line 596
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$topBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->invalidate()V

    .line 597
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$botBlur:Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->invalidate()V

    .line 598
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$dockPill:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 599
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getVisibility()I

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$fabRing:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 600
    :cond_21
    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$header:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/miku/tc/ModernUiHelper$3;->val$header:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->invalidateGlass()V

    .line 602
    :cond_22
    return v1
.end method
