.class public final Lcom/miku/tc/ModernUiHelper;
.super Ljava/lang/Object;
.source "ModernUiHelper.java"


# static fields
.field public static final FEATURE_HD:I = 0x1

.field public static final FEATURE_VOWIFI:I = 0x2

.field private static volatile sActiveTab:I

.field private static sAppBarRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sAzIndexViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sCallsListStateRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sCallsScrollPx:F

.field private static sChildAdapterPosLookedUp:Z

.field private static sContactsListRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sContactsScrollPx:F

.field private static sDialerLifecycleHooked:Z

.field private static sDockCapsuleRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;",
            ">;"
        }
    .end annotation
.end field

.field private static sFldLazyIdx:Ljava/lang/reflect/Field;

.field private static sFldLazyOff:Ljava/lang/reflect/Field;

.field private static sFldLazyPos:Ljava/lang/reflect/Field;

.field private static sFragRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sHeaderViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;",
            ">;"
        }
    .end annotation
.end field

.field private static sHistoryListRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastBlurScrollKey:F

.field private static sLazyLookedUp:Z

.field private static sMethodChildAdapterPos:Ljava/lang/reflect/Method;

.field private static sMethodStateInt:Ljava/lang/reflect/Method;

.field private static sOverlayHostRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static sSafeBannerResetDone:Z


# direct methods
.method static bridge synthetic -$$Nest$sfputsActiveTab(I)V
    .locals 0

    sput p0, Lcom/miku/tc/ModernUiHelper;->sActiveTab:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsCallsScrollPx(F)V
    .locals 0

    sput p0, Lcom/miku/tc/ModernUiHelper;->sCallsScrollPx:F

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsContactsListRef(Ljava/lang/ref/WeakReference;)V
    .locals 0

    sput-object p0, Lcom/miku/tc/ModernUiHelper;->sContactsListRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsContactsScrollPx(F)V
    .locals 0

    sput p0, Lcom/miku/tc/ModernUiHelper;->sContactsScrollPx:F

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsHistoryListRef(Ljava/lang/ref/WeakReference;)V
    .locals 0

    sput-object p0, Lcom/miku/tc/ModernUiHelper;->sHistoryListRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastBlurScrollKey(F)V
    .locals 0

    sput p0, Lcom/miku/tc/ModernUiHelper;->sLastBlurScrollKey:F

    return-void
.end method

.method static bridge synthetic -$$Nest$smconfigureEdgeToEdge(Landroid/view/Window;)V
    .locals 0

    invoke-static {p0}, Lcom/miku/tc/ModernUiHelper;->configureEdgeToEdge(Landroid/view/Window;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smensureMessagesSearchTopMargin(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/ModernUiHelper;->ensureMessagesSearchTopMargin(Landroid/app/Activity;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smhideContactsSafeBanner(Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0}, Lcom/miku/tc/ModernUiHelper;->hideContactsSafeBanner(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smprepareCallsList(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/ModernUiHelper;->prepareCallsList(Landroid/app/Activity;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smprepareContactsList(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/ModernUiHelper;->prepareContactsList(Landroid/app/Activity;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smreadCallsLazyScrollPx()F
    .locals 1

    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->readCallsLazyScrollPx()F

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smreadMessagesBadgeCount(Landroid/view/View;)I
    .locals 0

    invoke-static {p0}, Lcom/miku/tc/ModernUiHelper;->readMessagesBadgeCount(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smstyleContactsRows(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/ModernUiHelper;->styleContactsRows(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdateDockIcons(Landroid/view/ViewGroup;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/ModernUiHelper;->updateDockIcons(Landroid/view/ViewGroup;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 38
    const/4 v0, 0x0

    sput v0, Lcom/miku/tc/ModernUiHelper;->sActiveTab:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addFavoritesMenuItem(Landroid/content/Context;Landroid/view/Menu;)V
    .locals 0

    .line 69
    invoke-static {p0, p1}, Lcom/miku/tc/GlassPopupMenu;->addFavoritesMenuItem(Landroid/content/Context;Landroid/view/Menu;)V

    .line 70
    return-void
.end method

.method public static bindNativeCallRow(Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 77
    invoke-static {p0, p1}, Lcom/miku/tc/CallLogController;->bindNativeCallRow(Landroid/view/View;Ljava/lang/Object;)V

    .line 78
    return-void
.end method

.method public static clearBadgePaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;
    .locals 1

    .line 97
    if-eqz p0, :cond_0

    .line 98
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 99
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 101
    :cond_0
    return-object p0
.end method

.method static computeScrollKey(Landroid/view/ViewGroup;)F
    .locals 8

    .line 245
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 246
    :cond_0
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 247
    :cond_1
    invoke-static {p0}, Lcom/miku/tc/ModernUiHelper;->ensureChildAdapterPosMethod(Landroid/view/ViewGroup;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 248
    if-eqz v0, :cond_6

    .line 250
    :try_start_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 251
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v2

    .line 252
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_5

    .line 253
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 254
    if-nez v4, :cond_2

    goto :goto_1

    .line 255
    :cond_2
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 256
    if-gez v5, :cond_3

    goto :goto_1

    .line 257
    :cond_3
    if-nez v5, :cond_4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-ne v6, v7, :cond_4

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v6

    if-nez v6, :cond_4

    .line 252
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 258
    :cond_4
    int-to-float v0, v5

    const/high16 v1, 0x45000000    # 2048.0f

    mul-float/2addr v0, v1

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-int/2addr v2, p0

    int-to-float p0, v2

    add-float/2addr v0, p0

    return v0

    .line 260
    :catchall_0
    move-exception v0

    :cond_5
    nop

    .line 262
    :cond_6
    invoke-static {p0}, Lcom/miku/tc/ModernUiHelper;->computeVerticalScrollOffset(Landroid/view/ViewGroup;)F

    move-result p0

    return p0

    .line 245
    :cond_7
    :goto_2
    return v0
.end method

.method static computeVerticalScrollOffset(Landroid/view/ViewGroup;)F
    .locals 13

    .line 216
    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 217
    :cond_0
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    .line 218
    :cond_1
    invoke-static {p0}, Lcom/miku/tc/ModernUiHelper;->ensureChildAdapterPosMethod(Landroid/view/ViewGroup;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 219
    const v3, 0x461c3c00    # 9999.0f

    if-eqz v2, :cond_8

    .line 221
    :try_start_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    .line 222
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v5

    .line 223
    nop

    .line 224
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v6, v4, :cond_7

    .line 225
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 226
    if-nez v8, :cond_2

    goto :goto_1

    .line 227
    :cond_2
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, p0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 228
    if-gez v9, :cond_3

    goto :goto_1

    .line 229
    :cond_3
    const/4 v10, 0x1

    if-nez v9, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v11

    const/16 v12, 0x8

    if-ne v11, v12, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v11

    if-nez v11, :cond_4

    .line 230
    nop

    .line 231
    move v7, v10

    .line 224
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 233
    :cond_4
    if-eqz v9, :cond_6

    if-eqz v7, :cond_5

    if-ne v9, v10, :cond_5

    goto :goto_2

    .line 236
    :cond_5
    return v3

    .line 234
    :cond_6
    :goto_2
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 238
    :catchall_0
    move-exception v2

    :cond_7
    nop

    .line 240
    :cond_8
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result p0

    if-eqz p0, :cond_9

    move v0, v3

    :cond_9
    return v0

    .line 216
    :cond_a
    :goto_3
    return v0
.end method

.method private static configureEdgeToEdge(Landroid/view/Window;)V
    .locals 3

    .line 609
    if-nez p0, :cond_0

    return-void

    .line 611
    :cond_0
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 612
    invoke-virtual {p0, v2}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 614
    :cond_1
    invoke-virtual {p0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 615
    invoke-virtual {p0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 616
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_2

    .line 617
    invoke-virtual {p0, v2}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 618
    invoke-virtual {p0, v2}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 620
    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    nop

    .line 621
    return-void
.end method

.method private static containsSafeBannerText(Landroid/view/View;)Z
    .locals 5

    .line 760
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 761
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 762
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "contacts are safe"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 764
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 765
    check-cast p0, Landroid/view/ViewGroup;

    .line 766
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v3, 0x6

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 767
    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    .line 768
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v4}, Lcom/miku/tc/ModernUiHelper;->containsSafeBannerText(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v1

    .line 767
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 771
    :cond_2
    return v2
.end method

.method private static ensureChildAdapterPosMethod(Landroid/view/ViewGroup;)Ljava/lang/reflect/Method;
    .locals 4

    .line 206
    sget-boolean v0, Lcom/miku/tc/ModernUiHelper;->sChildAdapterPosLookedUp:Z

    if-nez v0, :cond_0

    .line 207
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/ModernUiHelper;->sChildAdapterPosLookedUp:Z

    .line 209
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v1, "getChildAdapterPosition"

    new-array v0, v0, [Ljava/lang/Class;

    const-class v2, Landroid/view/View;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Lcom/miku/tc/ModernUiHelper;->sMethodChildAdapterPos:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 210
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 212
    :cond_0
    sget-object p0, Lcom/miku/tc/ModernUiHelper;->sMethodChildAdapterPos:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method private static ensureDialerMergeHook(Landroid/app/Activity;)V
    .locals 1

    .line 634
    sget-boolean v0, Lcom/miku/tc/ModernUiHelper;->sDialerLifecycleHooked:Z

    if-nez v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 635
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p0

    .line 636
    if-nez p0, :cond_1

    return-void

    .line 637
    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/ModernUiHelper;->sDialerLifecycleHooked:Z

    .line 638
    new-instance v0, Lcom/miku/tc/ModernUiHelper$4;

    invoke-direct {v0}, Lcom/miku/tc/ModernUiHelper$4;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 658
    return-void

    .line 634
    :cond_2
    :goto_0
    return-void
.end method

.method private static ensureMessagesSearchTopMargin(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 4

    .line 678
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 679
    :cond_0
    const v1, 0x7f0a1186

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 680
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_1

    .line 681
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 682
    sget v2, Lcom/miku/tc/UiTheme;->sStatusBarPx:I

    const/16 v3, 0x8

    invoke-static {p0, v3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result p0

    add-int/2addr v2, p0

    .line 683
    iget p0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ge p0, v2, :cond_1

    .line 684
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 685
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 686
    const/4 p0, 0x1

    return p0

    .line 689
    :cond_1
    return v0

    .line 678
    :cond_2
    :goto_0
    return v0
.end method

.method private static ensureZOrder(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 624
    invoke-virtual {p0}, Landroid/view/View;->bringToFront()V

    .line 625
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 626
    invoke-virtual {p2}, Landroid/view/View;->bringToFront()V

    .line 627
    invoke-virtual {p3}, Landroid/view/View;->bringToFront()V

    .line 628
    invoke-virtual {p4}, Landroid/view/View;->bringToFront()V

    .line 629
    return-void
.end method

.method static getActiveTab()I
    .locals 1

    .line 151
    sget v0, Lcom/miku/tc/ModernUiHelper;->sActiveTab:I

    return v0
.end method

.method static getAppBar()Landroid/view/View;
    .locals 1

    .line 175
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sAppBarRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sAppBarRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getAvatarColorForKey(Ljava/lang/String;)I
    .locals 0

    .line 105
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->avatarColorForKey(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static getAzIndexView()Landroid/view/View;
    .locals 1

    .line 171
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sAzIndexViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sAzIndexViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getCallsBottomPaddingDp()F
    .locals 3

    .line 135
    sget v0, Lcom/miku/tc/UiTheme;->sDensity:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    sget v0, Lcom/miku/tc/UiTheme;->sDensity:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40600000    # 3.5f

    .line 136
    :goto_0
    sget v1, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    int-to-float v1, v1

    div-float/2addr v1, v0

    const v2, 0x44634000    # 909.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x42700000    # 60.0f

    mul-float/2addr v1, v2

    .line 138
    sget v2, Lcom/miku/tc/UiTheme;->sNavBarPx:I

    if-lez v2, :cond_1

    sget v2, Lcom/miku/tc/UiTheme;->sNavBarPx:I

    int-to-float v2, v2

    div-float/2addr v2, v0

    goto :goto_1

    :cond_1
    const/high16 v2, 0x41800000    # 16.0f

    :goto_1
    const/high16 v0, 0x40c00000    # 6.0f

    add-float/2addr v2, v0

    .line 136
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x42800000    # 64.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x41c00000    # 24.0f

    add-float/2addr v0, v1

    return v0
.end method

.method public static getCallsTopPaddingDp()F
    .locals 3

    .line 129
    sget v0, Lcom/miku/tc/UiTheme;->sDensity:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    sget v0, Lcom/miku/tc/UiTheme;->sDensity:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40600000    # 3.5f

    .line 130
    :goto_0
    sget v1, Lcom/miku/tc/UiTheme;->sStatusBarPx:I

    if-lez v1, :cond_1

    sget v1, Lcom/miku/tc/UiTheme;->sStatusBarPx:I

    int-to-float v1, v1

    div-float/2addr v1, v0

    goto :goto_1

    :cond_1
    const/high16 v1, 0x42200000    # 40.0f

    :goto_1
    sget v2, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    int-to-float v2, v2

    div-float/2addr v2, v0

    const v0, 0x44634000    # 909.0f

    div-float/2addr v2, v0

    const/high16 v0, 0x43680000    # 232.0f

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    return v1
.end method

.method static getContactsList()Landroid/view/ViewGroup;
    .locals 1

    .line 159
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sContactsListRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sContactsListRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method static getDockCapsule()Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;
    .locals 1

    .line 163
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sDockCapsuleRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sDockCapsuleRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method static getHeaderView()Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;
    .locals 1

    .line 167
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sHeaderViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sHeaderViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method static getHistoryList()Landroid/view/ViewGroup;
    .locals 1

    .line 155
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sHistoryListRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sHistoryListRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method static getLastBlurScrollKey()F
    .locals 1

    .line 183
    sget v0, Lcom/miku/tc/ModernUiHelper;->sLastBlurScrollKey:F

    return v0
.end method

.method public static getNativeAvatarBgColors()[Ljava/lang/Integer;
    .locals 1

    .line 109
    sget-object v0, Lcom/miku/tc/UiTheme;->NATIVE_AVATAR_BG:[Ljava/lang/Integer;

    return-object v0
.end method

.method public static getNativeAvatarTextColors()[Ljava/lang/Integer;
    .locals 1

    .line 113
    sget-object v0, Lcom/miku/tc/UiTheme;->NATIVE_AVATAR_TEXT:[Ljava/lang/Integer;

    return-object v0
.end method

.method static getOverlayHost()Landroid/widget/FrameLayout;
    .locals 1

    .line 179
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sOverlayHostRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sOverlayHostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getRealCallFeatures(Landroid/content/Context;Ljava/lang/String;J)I
    .locals 0

    .line 85
    invoke-static {p0, p1, p2, p3}, Lcom/miku/tc/CallLogController;->getFeatures(Landroid/content/Context;Ljava/lang/String;J)I

    move-result p0

    return p0
.end method

.method public static getTransparentDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 117
    invoke-static {}, Lcom/miku/tc/UiTheme;->transparentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private static hideContactsSafeBanner(Landroid/view/ViewGroup;)V
    .locals 8

    .line 736
    nop

    .line 737
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 738
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v2, v0, :cond_3

    .line 739
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 740
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-ne v6, v7, :cond_0

    goto :goto_1

    .line 741
    :cond_0
    invoke-static {v5}, Lcom/miku/tc/ModernUiHelper;->containsSafeBannerText(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 742
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    .line 743
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 744
    if-eqz v3, :cond_1

    iget v6, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eqz v6, :cond_1

    .line 745
    iput v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 746
    invoke-virtual {v5, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 748
    :cond_1
    move v3, v4

    .line 738
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 751
    :cond_3
    if-eqz v3, :cond_4

    sget-boolean v0, Lcom/miku/tc/ModernUiHelper;->sSafeBannerResetDone:Z

    if-nez v0, :cond_4

    .line 752
    sput-boolean v4, Lcom/miku/tc/ModernUiHelper;->sSafeBannerResetDone:Z

    .line 754
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "scrollToPosition"

    new-array v3, v4, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 755
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 757
    :cond_4
    return-void
.end method

.method private static invokeIfExists(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 830
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 831
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 832
    return-void
.end method

.method public static markCallIconColor(Landroid/widget/ImageView;I)V
    .locals 0

    .line 89
    invoke-static {p0, p1}, Lcom/miku/tc/CallLogController;->markCallIconColor(Landroid/widget/ImageView;I)V

    .line 90
    return-void
.end method

.method public static onCallsListUpdated(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 81
    invoke-static {p0, p1}, Lcom/miku/tc/CallLogController;->onCallsListUpdated(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static prepareCallsList(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 3

    .line 693
    const v0, 0x7f0a0a6e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 694
    instance-of v0, p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 695
    :cond_0
    check-cast p1, Landroid/view/ViewGroup;

    .line 696
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/ModernUiHelper;->sHistoryListRef:Ljava/lang/ref/WeakReference;

    .line 697
    nop

    .line 698
    invoke-static {p0, v1}, Lcom/miku/tc/UiTheme;->headerExpandedBottom(Landroid/content/Context;I)I

    move-result v0

    .line 699
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->dockTotalReserve(Landroid/content/Context;)I

    move-result p0

    .line 700
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v2

    if-ne v2, v0, :cond_2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v2

    if-eq v2, p0, :cond_1

    goto :goto_0

    :cond_1
    move p0, v1

    goto :goto_1

    .line 701
    :cond_2
    :goto_0
    invoke-virtual {p1, v1, v0, v1, p0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 702
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 703
    const/4 p0, 0x1

    .line 705
    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 706
    :cond_3
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    .line 707
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 708
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 709
    :cond_4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 711
    :cond_5
    return p0
.end method

.method private static prepareContactsList(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 9

    .line 835
    const v0, 0x7f0a054b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 836
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 837
    :cond_0
    check-cast v0, Landroid/view/ViewGroup;

    .line 838
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/miku/tc/ModernUiHelper;->sContactsListRef:Ljava/lang/ref/WeakReference;

    .line 839
    sget-boolean v1, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    if-eqz v1, :cond_1

    return v2

    .line 843
    :cond_1
    nop

    .line 844
    move-object v1, v0

    move v3, v2

    .line 845
    :goto_0
    const/4 v4, 0x1

    if-eqz v1, :cond_6

    if-eq v1, p1, :cond_6

    .line 846
    instance-of v5, v1, Landroid/view/ViewGroup;

    if-eqz v5, :cond_4

    .line 847
    move-object v5, v1

    check-cast v5, Landroid/view/ViewGroup;

    .line 848
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 849
    :cond_2
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 851
    :cond_3
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-ne v6, p1, :cond_4

    .line 852
    const v6, 0x7f0a01dd

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 853
    const v6, 0x7f0a14bf

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 854
    const v6, 0x7f0a14c3

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 855
    const v6, 0x7f0a07f8

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 856
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 857
    if-eqz v6, :cond_4

    iget v7, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v8, -0x1

    if-eq v7, v8, :cond_4

    .line 858
    iput v8, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 859
    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 860
    move v3, v4

    .line 864
    :cond_4
    invoke-static {v1}, Lcom/miku/tc/UiTheme;->removeAppBarScrollingBehavior(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 865
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 866
    move v3, v4

    .line 868
    :cond_5
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    .line 871
    :cond_6
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_8

    .line 872
    check-cast p1, Landroid/view/ViewGroup;

    .line 873
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 874
    :cond_7
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 876
    :cond_8
    if-eqz v3, :cond_a

    .line 877
    invoke-virtual {v0}, Landroid/view/ViewGroup;->requestLayout()V

    .line 878
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_9

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 879
    :cond_9
    invoke-static {v4}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 881
    :cond_a
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 883
    const/4 p1, 0x2

    new-array v1, p1, [I

    .line 884
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 885
    aget v1, v1, v4

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v5

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 886
    invoke-static {p0, p1}, Lcom/miku/tc/UiTheme;->headerExpandedBottom(Landroid/content/Context;I)I

    move-result p1

    sub-int/2addr p1, v1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 887
    invoke-static {p0}, Lcom/miku/tc/UiTheme;->dockTotalReserve(Landroid/content/Context;)I

    move-result p0

    .line 888
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v1

    if-ne v1, p1, :cond_c

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v1

    if-eq v1, p0, :cond_b

    goto :goto_1

    :cond_b
    move v4, v3

    goto :goto_2

    .line 889
    :cond_c
    :goto_1
    invoke-virtual {v0, v2, p1, v2, p0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 890
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 891
    invoke-static {v4}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 892
    nop

    .line 894
    :goto_2
    return v4
.end method

.method private static readCallsLazyScrollPx()F
    .locals 5

    .line 898
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sCallsListStateRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sCallsListStateRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 899
    :goto_0
    if-nez v0, :cond_1

    sget v0, Lcom/miku/tc/ModernUiHelper;->sCallsScrollPx:F

    return v0

    .line 901
    :cond_1
    :try_start_0
    sget-boolean v1, Lcom/miku/tc/ModernUiHelper;->sLazyLookedUp:Z

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 902
    const/4 v1, 0x1

    sput-boolean v1, Lcom/miku/tc/ModernUiHelper;->sLazyLookedUp:Z

    .line 903
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "e"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/miku/tc/ModernUiHelper;->sFldLazyPos:Ljava/lang/reflect/Field;

    .line 904
    sget-object v1, Lcom/miku/tc/ModernUiHelper;->sFldLazyPos:Ljava/lang/reflect/Field;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    .line 905
    const-string v3, "b"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Lcom/miku/tc/ModernUiHelper;->sFldLazyIdx:Ljava/lang/reflect/Field;

    .line 906
    const-string v3, "c"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/miku/tc/ModernUiHelper;->sFldLazyOff:Ljava/lang/reflect/Field;

    .line 907
    sget-object v1, Lcom/miku/tc/ModernUiHelper;->sFldLazyIdx:Ljava/lang/reflect/Field;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "g"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/miku/tc/ModernUiHelper;->sMethodStateInt:Ljava/lang/reflect/Method;

    .line 909
    :cond_2
    sget-object v1, Lcom/miku/tc/ModernUiHelper;->sFldLazyPos:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 910
    if-eqz v0, :cond_4

    .line 911
    sget-object v1, Lcom/miku/tc/ModernUiHelper;->sMethodStateInt:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/miku/tc/ModernUiHelper;->sFldLazyIdx:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 912
    sget-object v3, Lcom/miku/tc/ModernUiHelper;->sMethodStateInt:Ljava/lang/reflect/Method;

    sget-object v4, Lcom/miku/tc/ModernUiHelper;->sFldLazyOff:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 913
    if-lez v1, :cond_3

    const/high16 v0, 0x447a0000    # 1000.0f

    return v0

    .line 914
    :cond_3
    const/4 v1, 0x0

    int-to-float v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 916
    :catchall_0
    move-exception v0

    :cond_4
    nop

    .line 917
    sget v0, Lcom/miku/tc/ModernUiHelper;->sCallsScrollPx:F

    return v0
.end method

.method private static readMessagesBadgeCount(Landroid/view/View;)I
    .locals 7

    .line 715
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 717
    :cond_0
    nop

    .line 719
    const/4 v1, 0x1

    const v2, 0x7f0a001b

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getMenu"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 720
    instance-of v4, v3, Landroid/view/Menu;

    if-eqz v4, :cond_1

    move-object v4, v3

    check-cast v4, Landroid/view/Menu;

    invoke-interface {v4}, Landroid/view/Menu;->size()I

    move-result v4

    if-le v4, v1, :cond_1

    .line 721
    check-cast v3, Landroid/view/Menu;

    invoke-interface {v3, v1}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/MenuItem;->getItemId()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 723
    :catchall_0
    move-exception v3

    :cond_1
    :goto_0
    nop

    .line 724
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getBadge"

    new-array v5, v1, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 725
    if-nez p0, :cond_2

    return v0

    .line 726
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isVisible"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 727
    if-nez v2, :cond_3

    return v0

    .line 728
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getNumber"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 729
    if-lez p0, :cond_4

    move v1, p0

    :cond_4
    return v1

    .line 730
    :catchall_1
    move-exception p0

    .line 731
    return v0
.end method

.method public static refDp(Landroid/content/Context;F)F
    .locals 0

    .line 121
    invoke-static {p0, p1}, Lcom/miku/tc/UiTheme;->refDp(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method public static refPx(Landroid/content/Context;F)I
    .locals 0

    .line 125
    invoke-static {p0, p1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static requestBlurRebuild()V
    .locals 5

    .line 188
    invoke-static {}, Lcom/miku/tc/BlurEngine;->resetForResume()V

    .line 189
    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sOverlayHostRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/miku/tc/ModernUiHelper;->sOverlayHostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 190
    :goto_0
    sget-object v2, Lcom/miku/tc/ModernUiHelper;->sFragRef:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1

    sget-object v1, Lcom/miku/tc/ModernUiHelper;->sFragRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 191
    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 192
    :cond_2
    if-eqz v0, :cond_3

    .line 193
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->postInvalidateOnAnimation()V

    .line 194
    new-instance v2, Lcom/miku/tc/ModernUiHelper$1;

    invoke-direct {v2, v1, v0}, Lcom/miku/tc/ModernUiHelper$1;-><init>(Landroid/view/View;Landroid/widget/FrameLayout;)V

    const-wide/16 v3, 0x8c

    invoke-virtual {v0, v2, v3, v4}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 203
    :cond_3
    return-void
.end method

.method public static setup(Landroid/app/Activity;)V
    .locals 35

    .line 304
    move-object/from16 v6, p0

    if-nez v6, :cond_0

    return-void

    .line 306
    :cond_0
    :try_start_0
    invoke-static {v6}, Lcom/miku/tc/UiTheme;->initMetrics(Landroid/app/Activity;)V

    .line 307
    invoke-virtual {v6}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/ModernUiHelper;->configureEdgeToEdge(Landroid/view/Window;)V

    .line 308
    invoke-static {v6}, Lcom/miku/tc/GestureController;->install(Landroid/app/Activity;)V

    .line 310
    const v0, 0x7f0a0cb9

    invoke-virtual {v6, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 311
    const v1, 0x1020002

    invoke-virtual {v6, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 312
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_b

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 313
    :cond_1
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v3, 0x5f4d4ba0

    invoke-virtual {v1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    .line 314
    :cond_2
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v3, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 316
    move-object v3, v1

    check-cast v3, Landroid/view/ViewGroup;

    .line 317
    move-object v4, v0

    check-cast v4, Landroid/view/ViewGroup;

    .line 318
    const v0, 0x7f0a08a7

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 319
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/ModernUiHelper;->sFragRef:Ljava/lang/ref/WeakReference;

    .line 320
    const v0, 0x7f0a01e4

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 321
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/ModernUiHelper;->sAppBarRef:Ljava/lang/ref/WeakReference;

    .line 322
    const v0, 0x7f0a02d8

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v10

    .line 323
    const v0, 0x7f0a0887

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 324
    const v0, 0x7f0a0886

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 325
    const v0, 0x7f0a02da

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 326
    if-nez v5, :cond_3

    return-void

    .line 328
    :cond_3
    invoke-static {v1}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 329
    invoke-static {v2}, Lcom/miku/tc/UiTheme;->hideView(Landroid/view/View;)V

    .line 330
    invoke-static {v4}, Lcom/miku/tc/UiTheme;->enforceFullBleedParents(Landroid/view/View;)Z

    .line 331
    invoke-static {v6, v7}, Lcom/miku/tc/ModernUiHelper;->ensureMessagesSearchTopMargin(Landroid/app/Activity;Landroid/view/View;)Z

    .line 336
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 337
    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 338
    invoke-virtual {v0, v9}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 339
    new-instance v11, Ljava/lang/ref/WeakReference;

    invoke-direct {v11, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v11, Lcom/miku/tc/ModernUiHelper;->sOverlayHostRef:Ljava/lang/ref/WeakReference;

    .line 340
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    new-instance v15, Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    const/4 v11, 0x1

    invoke-direct {v15, v6, v5, v11}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;-><init>(Landroid/content/Context;Landroid/view/View;Z)V

    .line 346
    new-instance v13, Lcom/miku/tc/BlurEngine$SeamlessBlurView;

    invoke-direct {v13, v6, v5, v9}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;-><init>(Landroid/content/Context;Landroid/view/View;Z)V

    .line 347
    nop

    .line 348
    invoke-static {v6, v9}, Lcom/miku/tc/UiTheme;->topBlurHeight(Landroid/content/Context;I)I

    move-result v14

    .line 349
    const/4 v9, 0x2

    invoke-static {v6, v9}, Lcom/miku/tc/UiTheme;->topBlurHeight(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v6, v11}, Lcom/miku/tc/UiTheme;->topBlurHeight(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v12, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 347
    invoke-static {v14, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 351
    invoke-static {v6}, Lcom/miku/tc/UiTheme;->dockHeight(Landroid/content/Context;)I

    move-result v12

    .line 352
    invoke-static {v6}, Lcom/miku/tc/UiTheme;->dockBottomMargin(Landroid/content/Context;)I

    move-result v14

    .line 353
    add-int v18, v12, v14

    const/16 v11, 0x12

    invoke-static {v6, v11}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v11

    add-int v11, v18, v11

    .line 355
    move-object/from16 v18, v1

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v19, v2

    const/16 v2, 0x30

    move-object/from16 v20, v3

    const/4 v3, -0x1

    invoke-direct {v1, v3, v9, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v15, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x50

    invoke-direct {v1, v3, v11, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v13, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    const/high16 v1, 0x42c80000    # 100.0f

    invoke-static {v6, v1}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v1

    .line 364
    const v2, 0x440ec000    # 571.0f

    invoke-static {v6, v2}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v2

    .line 365
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 366
    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 367
    invoke-virtual {v3, v11}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 369
    new-instance v11, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-object/from16 v21, v4

    int-to-float v4, v12

    const/high16 v22, 0x3f000000    # 0.5f

    mul-float v4, v4, v22

    move-object/from16 v22, v7

    const/4 v7, 0x0

    invoke-direct {v11, v6, v5, v7, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V

    .line 370
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSurface(I)V

    .line 371
    new-instance v7, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;

    invoke-direct {v7, v6}, Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;-><init>(Landroid/content/Context;)V

    .line 372
    move-object/from16 v23, v13

    new-instance v13, Ljava/lang/ref/WeakReference;

    invoke-direct {v13, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v13, Lcom/miku/tc/ModernUiHelper;->sDockCapsuleRef:Ljava/lang/ref/WeakReference;

    .line 373
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v24, v15

    const/4 v15, -0x1

    invoke-direct {v13, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v7, v13}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    new-instance v13, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;

    invoke-direct {v13, v6}, Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;-><init>(Landroid/content/Context;)V

    .line 379
    const/high16 v15, 0x42080000    # 34.0f

    move-object/from16 v25, v7

    invoke-static {v6, v15}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v7

    .line 380
    const/4 v15, 0x4

    invoke-static {v6, v15}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v15

    .line 381
    mul-int/lit8 v26, v15, 0x2

    move/from16 v27, v15

    sub-int v15, v2, v26

    int-to-float v15, v15

    const/high16 v26, 0x40400000    # 3.0f

    div-float v15, v15, v26

    .line 382
    move/from16 v26, v15

    const/4 v15, 0x0

    :goto_0
    move/from16 v28, v9

    const/4 v9, 0x3

    if-ge v15, v9, :cond_5

    .line 383
    nop

    .line 384
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 385
    move-object/from16 v29, v0

    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 386
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 387
    move-object/from16 v31, v8

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move/from16 v32, v4

    const v4, 0x5f4d4bae

    invoke-virtual {v0, v4, v8}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 388
    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {v6, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    .line 389
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v33, v5

    const/16 v5, 0x11

    invoke-direct {v8, v4, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    const/4 v0, 0x1

    if-ne v15, v0, :cond_4

    .line 391
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v7, v7, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 392
    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v6, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 393
    const/high16 v4, 0x42080000    # 34.0f

    invoke-static {v6, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 394
    invoke-virtual {v9, v13, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 390
    :cond_4
    const/high16 v4, 0x42080000    # 34.0f

    .line 396
    :goto_1
    new-instance v0, Lcom/miku/tc/ModernUiHelper$2;

    invoke-direct {v0, v6, v15}, Lcom/miku/tc/ModernUiHelper$2;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    int-to-float v0, v15

    mul-float v0, v0, v26

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int v0, v27, v0

    .line 400
    add-int/lit8 v15, v15, 0x1

    int-to-float v5, v15

    mul-float v5, v5, v26

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int v5, v27, v5

    .line 401
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    sub-int/2addr v5, v0

    const v4, 0x800013

    move/from16 v30, v7

    const/4 v7, -0x1

    invoke-direct {v8, v5, v7, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 404
    iput v0, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 405
    invoke-virtual {v11, v9, v8}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    move/from16 v9, v28

    move-object/from16 v0, v29

    move/from16 v7, v30

    move-object/from16 v8, v31

    move/from16 v4, v32

    move-object/from16 v5, v33

    goto/16 :goto_0

    .line 407
    :cond_5
    move-object/from16 v29, v0

    move/from16 v32, v4

    move-object/from16 v33, v5

    move-object/from16 v31, v8

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v4, 0x800053

    invoke-direct {v0, v2, v12, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 408
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 409
    iput v14, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 410
    invoke-virtual {v3, v11, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    const/4 v0, 0x0

    if-eqz v10, :cond_6

    .line 414
    invoke-virtual {v10, v0}, Landroid/view/View;->setAlpha(F)V

    .line 415
    const/16 v1, 0x190

    invoke-static {v6, v1}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 419
    :cond_6
    new-instance v1, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move/from16 v4, v32

    move-object/from16 v5, v33

    const/4 v7, 0x1

    invoke-direct {v1, v6, v5, v7, v4}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V

    .line 420
    invoke-virtual {v1, v7}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->setSkipGlass(Z)V

    .line 421
    if-eqz v31, :cond_9

    .line 422
    invoke-virtual/range {v31 .. v31}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_7

    invoke-virtual/range {v31 .. v31}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    move-object/from16 v8, v31

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_2

    :cond_7
    move-object/from16 v8, v31

    .line 423
    :goto_2
    invoke-virtual {v8, v0}, Landroid/view/View;->setElevation(F)V

    .line 424
    invoke-virtual {v8, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 425
    invoke-virtual {v8, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 426
    invoke-virtual {v8, v0}, Landroid/view/View;->setTranslationZ(F)V

    .line 427
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v8, v2}, Landroid/view/View;->setScaleX(F)V

    .line 428
    invoke-virtual {v8, v2}, Landroid/view/View;->setScaleY(F)V

    .line 429
    const/4 v2, 0x0

    invoke-virtual {v8, v2}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 430
    const-string v2, "setCustomSize"

    const/4 v7, 0x1

    new-array v4, v7, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x0

    aput-object v7, v4, v16

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8, v2, v4, v7}, Lcom/miku/tc/ModernUiHelper;->invokeIfExists(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 431
    const-string v2, "setCompatElevation"

    const/4 v7, 0x1

    new-array v4, v7, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x0

    aput-object v7, v4, v16

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v8, v2, v4, v0}, Lcom/miku/tc/ModernUiHelper;->invokeIfExists(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 432
    const-string v0, "setEnsureMinTouchTargetSize"

    const/4 v7, 0x1

    new-array v2, v7, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x0

    aput-object v4, v2, v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8, v0, v2, v4}, Lcom/miku/tc/ModernUiHelper;->invokeIfExists(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 433
    const-string v0, "setBackgroundTintList"

    const/4 v7, 0x1

    new-array v2, v7, [Ljava/lang/Class;

    const-class v4, Landroid/content/res/ColorStateList;

    const/16 v16, 0x0

    aput-object v4, v2, v16

    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8, v0, v2, v4}, Lcom/miku/tc/ModernUiHelper;->invokeIfExists(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 434
    const-string v0, "setRippleColor"

    const/4 v7, 0x1

    new-array v2, v7, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x0

    aput-object v4, v2, v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8, v0, v2, v4}, Lcom/miku/tc/ModernUiHelper;->invokeIfExists(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 435
    const-string v0, "setImageTintList"

    const/4 v7, 0x1

    new-array v2, v7, [Ljava/lang/Class;

    const-class v4, Landroid/content/res/ColorStateList;

    const/16 v16, 0x0

    aput-object v4, v2, v16

    const/16 v17, -0x1

    invoke-static/range {v17 .. v17}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8, v0, v2, v4}, Lcom/miku/tc/ModernUiHelper;->invokeIfExists(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 436
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 437
    instance-of v0, v8, Landroid/widget/ImageView;

    if-eqz v0, :cond_8

    .line 438
    move-object v0, v8

    check-cast v0, Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 440
    :cond_8
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    invoke-direct {v0, v12, v12, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v8, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800055

    invoke-direct {v0, v12, v12, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 442
    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v6, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 443
    iput v14, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 444
    invoke-virtual {v3, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 421
    :cond_9
    move-object/from16 v8, v31

    .line 447
    :goto_3
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v15, -0x1

    invoke-direct {v0, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v29

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 451
    if-eqz v8, :cond_a

    .line 452
    invoke-static {v11, v1, v8}, Lcom/miku/tc/ColorOsPhysics;->attach(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V

    goto :goto_4

    .line 454
    :cond_a
    invoke-static {v11, v1}, Lcom/miku/tc/ColorOsPhysics;->attach(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 456
    :goto_4
    invoke-static {v6}, Lcom/miku/tc/ModernUiHelper;->ensureDialerMergeHook(Landroid/app/Activity;)V

    .line 459
    move-object v9, v13

    move-object v13, v11

    new-instance v11, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-direct {v11, v6, v5}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    .line 460
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v11}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/ModernUiHelper;->sHeaderViewRef:Ljava/lang/ref/WeakReference;

    .line 461
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    move/from16 v4, v28

    const/16 v7, 0x30

    const/4 v15, -0x1

    invoke-direct {v0, v15, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v11, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    move v0, v14

    new-instance v14, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;

    invoke-direct {v14, v6}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;-><init>(Landroid/content/Context;)V

    .line 466
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v14}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lcom/miku/tc/ModernUiHelper;->sAzIndexViewRef:Ljava/lang/ref/WeakReference;

    .line 467
    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {v6, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    .line 468
    const/4 v7, 0x2

    invoke-static {v6, v7}, Lcom/miku/tc/UiTheme;->headerExpandedBottom(Landroid/content/Context;I)I

    move-result v15

    .line 469
    const/16 v7, 0xc8

    invoke-static {v6, v7}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v7

    sget v16, Lcom/miku/tc/UiTheme;->sScreenHeightPx:I

    sub-int v16, v16, v15

    sub-int v16, v16, v12

    sub-int v16, v16, v0

    const/16 v0, 0x18

    invoke-static {v6, v0}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    sub-int v0, v16, v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 470
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x800035

    invoke-direct {v7, v4, v0, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 471
    iput v15, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 472
    const/4 v0, 0x2

    invoke-static {v6, v0}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, v7, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 473
    const/16 v0, 0x8

    invoke-virtual {v14, v0}, Lcom/miku/tc/HeaderAndDockViews$AzIndexView;->setVisibility(I)V

    .line 474
    invoke-virtual {v2, v14, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    move-object/from16 v0, v23

    move-object/from16 v15, v24

    invoke-static {v15, v11, v0, v3, v14}, Lcom/miku/tc/ModernUiHelper;->ensureZOrder(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 479
    invoke-virtual/range {v20 .. v20}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    move-object/from16 v16, v0

    new-instance v0, Lcom/miku/tc/ModernUiHelper$3;

    move-object/from16 v17, v1

    move-object/from16 v34, v2

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    move-object/from16 v3, v20

    move-object/from16 v4, v21

    move-object/from16 v7, v22

    move-object/from16 v12, v25

    invoke-direct/range {v0 .. v17}, Lcom/miku/tc/ModernUiHelper$3;-><init>(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/View;Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;Landroid/view/View;Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;Lcom/miku/tc/BlurEngine$BackdropGlassFrame;Lcom/miku/tc/HeaderAndDockViews$AzIndexView;Lcom/miku/tc/BlurEngine$SeamlessBlurView;Lcom/miku/tc/BlurEngine$SeamlessBlurView;Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)V

    move-object/from16 v1, v34

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_6

    .line 312
    :cond_b
    :goto_5
    return-void

    .line 605
    :catchall_0
    move-exception v0

    :goto_6
    nop

    .line 606
    return-void
.end method

.method public static styleCallInfoIcon(Landroid/widget/ImageView;)V
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/miku/tc/CallLogController;->styleInfoButton(Landroid/widget/ImageView;)V

    .line 94
    return-void
.end method

.method private static styleContactsRows(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 16

    .line 775
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-eqz v1, :cond_f

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 776
    :cond_0
    invoke-static {v1}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v3

    .line 777
    const/high16 v5, 0x18000000

    if-eqz v3, :cond_1

    const v6, 0x26ffffff

    goto :goto_0

    :cond_1
    move v6, v5

    .line 778
    :goto_0
    const/high16 v0, 0x432b0000    # 171.0f

    invoke-static {v1, v0}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v7

    .line 779
    sget v0, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    const v8, 0x444cc000    # 819.0f

    invoke-static {v1, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v8

    sub-int/2addr v0, v8

    const/4 v8, 0x0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 780
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    .line 781
    move v11, v8

    :goto_1
    if-ge v11, v10, :cond_e

    .line 782
    invoke-virtual {v2, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 783
    if-eqz v12, :cond_d

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v13, 0x8

    if-ne v0, v13, :cond_2

    goto/16 :goto_5

    .line 784
    :cond_2
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v13, 0x5f4d4ba4

    invoke-virtual {v12, v13}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_5

    .line 786
    :cond_3
    const v0, 0x7f0a024e

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 787
    if-nez v0, :cond_4

    goto/16 :goto_5

    .line 788
    :cond_4
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v12, v13, v14}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 789
    const/high16 v13, 0x42e20000    # 113.0f

    invoke-static {v1, v13}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v13

    .line 790
    const/high16 v14, 0x42080000    # 34.0f

    invoke-static {v1, v14}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v14

    .line 791
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    .line 792
    if-eqz v15, :cond_7

    iget v4, v15, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v4, v13, :cond_5

    iget v4, v15, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v13, :cond_7

    .line 793
    :cond_5
    iput v13, v15, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 794
    iput v13, v15, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 795
    instance-of v4, v15, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_6

    .line 796
    move-object v4, v15

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 797
    iput v14, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 798
    invoke-virtual {v4, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 800
    :cond_6
    invoke-virtual {v0, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 802
    :cond_7
    const v0, 0x7f0a1475

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 803
    instance-of v4, v0, Landroid/widget/TextView;

    if-eqz v4, :cond_9

    .line 804
    check-cast v0, Landroid/widget/TextView;

    .line 805
    if-eqz v3, :cond_8

    const v4, -0xe0e0f

    goto :goto_2

    :cond_8
    const v4, -0xebe9e6

    :goto_2
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 806
    const/16 v4, 0x1f4

    invoke-static {v4}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 807
    const/high16 v4, 0x42220000    # 40.5f

    invoke-static {v1, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v8, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 809
    :cond_9
    const v0, 0x7f0a1322

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 810
    instance-of v4, v0, Landroid/widget/TextView;

    if-eqz v4, :cond_b

    .line 811
    check-cast v0, Landroid/widget/TextView;

    .line 812
    if-eqz v3, :cond_a

    const v4, -0x6a6a6b

    goto :goto_3

    :cond_a
    const v4, -0xa39c90

    :goto_3
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 813
    const/high16 v4, 0x42060000    # 33.5f

    invoke-static {v1, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v8, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 815
    :cond_b
    new-instance v4, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;

    invoke-direct {v4, v7, v9, v6}, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;-><init>(III)V

    .line 817
    :try_start_0
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    .line 818
    if-eqz v3, :cond_c

    const v13, 0x26ffffff

    goto :goto_4

    :cond_c
    move v13, v5

    :goto_4
    invoke-static {v13}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v13

    new-instance v14, Landroid/graphics/drawable/ColorDrawable;

    const/4 v15, -0x1

    invoke-direct {v14, v15}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-direct {v0, v13, v4, v14}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 817
    invoke-virtual {v12, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 824
    goto :goto_5

    .line 822
    :catchall_0
    move-exception v0

    .line 823
    invoke-virtual {v12, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 781
    :cond_d
    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    .line 826
    :cond_e
    return-void

    .line 775
    :cond_f
    :goto_6
    return-void
.end method

.method public static trackCallsListState(Ljava/lang/Object;)V
    .locals 1

    .line 143
    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/ModernUiHelper;->sCallsListStateRef:Ljava/lang/ref/WeakReference;

    .line 144
    :cond_0
    return-void
.end method

.method static triggerSearch(Landroid/app/Activity;I)V
    .locals 7

    .line 266
    if-nez p0, :cond_0

    return-void

    .line 268
    :cond_0
    const v0, 0x7f0a1186

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 269
    if-eqz v0, :cond_7

    .line 270
    const v2, 0x7f0a0cbd

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 271
    if-nez v2, :cond_1

    .line 272
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "main_header_view"

    const-string v5, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 273
    if-lez v3, :cond_1

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 275
    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->performClick()Z

    move-result v3

    if-eqz v3, :cond_2

    return-void

    .line 276
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 277
    :cond_3
    instance-of v0, v2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_7

    .line 278
    check-cast v2, Landroid/view/ViewGroup;

    .line 279
    move v0, v1

    :goto_0
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_7

    .line 280
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 281
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroid/view/View;->isClickable()Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_1

    .line 282
    :cond_4
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    .line 283
    const v5, 0x7f0a0dbf

    if-eq v4, v5, :cond_6

    const v5, 0x7f0a024e

    if-ne v4, v5, :cond_5

    goto :goto_1

    .line 284
    :cond_5
    invoke-virtual {v3}, Landroid/view/View;->performClick()Z

    move-result v3

    if-eqz v3, :cond_6

    return-void

    .line 279
    :cond_6
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 288
    :cond_7
    const/4 v0, 0x2

    if-ne p1, v0, :cond_8

    .line 289
    const p1, 0x7f0a0b25

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 290
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_8

    return-void

    .line 292
    :catchall_0
    move-exception p1

    :cond_8
    nop

    .line 294
    :try_start_1
    const-string p1, "com.truecaller.search.global.GlobalSearchResultActivity"

    invoke-virtual {p0}, Landroid/app/Activity;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {p1, v1, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 295
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 296
    :catchall_1
    move-exception p0

    :goto_2
    nop

    .line 297
    return-void
.end method

.method public static tryShowGlassPopupMenu(Ljava/lang/Object;)Z
    .locals 0

    .line 73
    invoke-static {p0}, Lcom/miku/tc/GlassPopupMenu;->tryShowGlassPopupMenu(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static updateDockIcons(Landroid/view/ViewGroup;I)V
    .locals 9

    .line 661
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 662
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 663
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_0

    goto :goto_4

    .line 664
    :cond_0
    check-cast v2, Landroid/view/ViewGroup;

    .line 665
    move v3, v0

    :goto_1
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 666
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 667
    instance-of v5, v4, Landroid/widget/ImageView;

    if-eqz v5, :cond_3

    const v5, 0x5f4d4bae

    invoke-virtual {v4, v5}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Ljava/lang/Integer;

    if-eqz v6, :cond_3

    .line 668
    invoke-virtual {v4, v5}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 669
    if-ne v5, p1, :cond_1

    const/4 v6, 0x1

    goto :goto_2

    :cond_1
    move v6, v0

    .line 670
    :goto_2
    if-eqz v6, :cond_2

    const/4 v7, -0x1

    goto :goto_3

    :cond_2
    const v7, -0x47000001

    .line 671
    :goto_3
    check-cast v4, Landroid/widget/ImageView;

    new-instance v8, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;

    invoke-direct {v8, v5, v6, v7}, Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;-><init>(IZI)V

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 665
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 661
    :cond_4
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 675
    :cond_5
    return-void
.end method
