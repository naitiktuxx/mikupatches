.class public final Lapp/patches/ui/DownloadsUiHelper;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/DownloadsUiHelper$BackChevronView;
    }
.end annotation


# static fields
.field private static final COLOR_CRIMSON_SOFT:I = -0xbac6

.field private static final COLOR_ERR_TEXT:I = -0x969f

.field private static final COLOR_PAUSED_TEXT:I = -0x2f2f26

.field private static final COLOR_TEXT_PRIMARY:I = -0xa0a09

.field private static final COLOR_TEXT_SECONDARY:I = -0x67675e

.field private static final COLOR_TEXT_SUBTLE:I = -0x47473c

.field private static final DEFAULT_DARK_CANVAS:I = -0xf4f4f1

.field private static final EASE_OUT_CUBIC:Landroid/view/animation/PathInterpolator;

.field private static final KEY_BOUNCE_ATTACHED:I = 0x5f4d4c31

.field private static final KEY_DL_PREV_SIZE:I = 0x5f4d4c36

.field private static final KEY_DL_PREV_TOP_KEY:I = 0x5f4d4c37

.field private static final KEY_EMPTY_SYNC_WATCHER:I = 0x5f4d4c34

.field private static final KEY_INSET_WATCHER:I = 0x5f4d4c35

.field private static final KEY_LAST_DRAWABLE:I = 0x5f4d4c32

.field private static final KEY_SCROLL_OBSERVER:I = 0x5f4d4c33

.field private static final KEY_APPBAR_LAYOUT_WATCHER:I = 0x5f4d4c39

.field private static final KEY_PLAY_FWD_TAG:I = 0x5f4d4c3a

.field private static final KEY_STICKY_AVAIL_RAW:I = 0x5f4d4c3b

.field private static final KEY_DL_ITEM_STATE:I = 0x5f4d4c3c

.field private static final KEY_EMPTY_SYNC_SIG:I = 0x5f4d4c3d

.field private static final PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

.field private static final PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

.field private static volatile sLastCompletionMs:J

.field private static final sProgressTickMap:Ljava/util/HashMap;

.field private static final sResCache:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 65
    const-wide/16 v0, 0x0

    sput-wide v0, Lapp/patches/ui/DownloadsUiHelper;->sLastCompletionMs:J

    .line 67
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/DownloadsUiHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    .line 68
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3fe66666    # 1.8f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/DownloadsUiHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    .line 69
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb851ec    # 0.36f

    const v3, 0x3e6147ae    # 0.22f

    invoke-direct {v0, v3, v1, v2, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lapp/patches/ui/DownloadsUiHelper;->EASE_OUT_CUBIC:Landroid/view/animation/PathInterpolator;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/DownloadsUiHelper;->sProgressTickMap:Ljava/util/HashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/DownloadsUiHelper;->sResCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public static shouldDispatchDownloadingUpdate(Ljava/lang/String;I)Z
    .locals 7

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result v2

    if-eqz v2, :cond_miku_allow_scroll_tick

    const/4 v2, 0x0

    return v2

    :cond_miku_allow_scroll_tick
    if-nez p0, :cond_1

    const-string p0, ""

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-object p1, Lapp/patches/ui/DownloadsUiHelper;->sProgressTickMap:Ljava/util/HashMap;

    monitor-enter p1

    :try_start_0
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/16 v0, 0x1e0

    cmp-long v0, v4, v0

    if-gez v0, :cond_2

    monitor-exit p1

    const/4 p0, 0x0

    return p0

    :cond_2
    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v0

    const/16 v4, 0x40

    if-le v0, v4, :cond_3

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    :cond_3
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p1

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    return-void
.end method

.method static synthetic access$000(Landroid/view/ViewGroup;Z)V
    .locals 0

    .line 48
    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->syncDynamicTopChrome(Landroid/view/ViewGroup;Z)V

    return-void
.end method

.method static synthetic access$100(Landroid/view/View;Landroid/content/Context;Z)V
    .locals 0

    .line 48
    invoke-static {p0, p1, p2}, Lapp/patches/ui/DownloadsUiHelper;->applyAppBarTopPadding(Landroid/view/View;Landroid/content/Context;Z)V

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$200(Landroid/view/View;)V
    .locals 0

    .line 48
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyStateForDownloading(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;I)I
    .locals 0

    .line 48
    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$400()Landroid/view/animation/PathInterpolator;
    .locals 1

    .line 48
    sget-object v0, Lapp/patches/ui/DownloadsUiHelper;->EASE_OUT_CUBIC:Landroid/view/animation/PathInterpolator;

    return-object v0
.end method

.method static synthetic access$500()Landroid/view/animation/DecelerateInterpolator;
    .locals 1

    .line 48
    sget-object v0, Lapp/patches/ui/DownloadsUiHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    return-object v0
.end method

.method static synthetic access$600()Landroid/view/animation/OvershootInterpolator;
    .locals 1

    .line 48
    sget-object v0, Lapp/patches/ui/DownloadsUiHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-object v0
.end method

.method private static applyAppBarTopPadding(Landroid/view/View;Landroid/content/Context;Z)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_check_done

    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_clip_done

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    :cond_clip_done
    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v0

    :cond_apply_pad
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p1

    if-lez p1, :cond_miku_appbar_pad_go

    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result v1

    if-eqz v1, :cond_miku_appbar_pad_go

    return-void

    :cond_miku_appbar_pad_go
    if-eq p1, v0, :cond_check_done

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    invoke-virtual {p0, p1, v0, p2, v1}, Landroid/view/View;->setPadding(IIII)V

    :cond_check_done
    return-void
.end method

.method private static applyCanvasColors(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;IZ)V
    .locals 0

    .line 147
    invoke-virtual {p1, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 148
    if-eqz p2, :cond_0

    .line 149
    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 151
    :cond_0
    if-eqz p4, :cond_2

    .line 152
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 153
    instance-of p2, p1, Landroid/view/View;

    if-eqz p2, :cond_1

    .line 154
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 156
    :cond_1
    if-eqz p0, :cond_2

    .line 157
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 158
    if-eqz p0, :cond_2

    .line 159
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1, p3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 163
    :cond_2
    return-void
.end method

.method public static applyOledSurface(Landroid/view/View;)V
    .locals 5

    .line 98
    if-nez p0, :cond_0

    .line 99
    return-void

    .line 102
    :cond_0
    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 103
    const-string v1, "applySurface"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/view/View;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 104
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    goto :goto_0

    .line 105
    :catchall_0
    move-exception p0

    .line 107
    :goto_0
    return-void
.end method

.method private static attachBackPressEffect(Landroid/view/View;)V
    .locals 1

    .line 1230
    if-nez p0, :cond_0

    .line 1231
    return-void

    .line 1233
    :cond_0
    new-instance v0, Lapp/patches/ui/DownloadsUiHelper$12;

    invoke-direct {v0}, Lapp/patches/ui/DownloadsUiHelper$12;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1256
    return-void
.end method

.method private static attachBlurInvalidator(Landroid/view/View;Landroid/view/View;)V
    .locals 3

    .line 1178
    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 1181
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4c33

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1182
    return-void

    .line 1184
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1185
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    new-instance v0, Lapp/patches/ui/DownloadsUiHelper$10;

    invoke-direct {v0, p1}, Lapp/patches/ui/DownloadsUiHelper$10;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 1194
    return-void

    .line 1179
    :cond_2
    :goto_0
    return-void
.end method

.method private static attachDownloadingVisibilitySync(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    .line 429
    const-string v0, "flDownloadingContainer"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 430
    if-eqz p0, :cond_0

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 431
    :goto_0
    if-eqz p0, :cond_2

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4c34

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 434
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 435
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    new-instance v0, Lapp/patches/ui/DownloadsUiHelper$4;

    invoke-direct {v0, p1}, Lapp/patches/ui/DownloadsUiHelper$4;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 442
    return-void

    .line 432
    :cond_2
    :goto_1
    return-void
.end method

.method public static attachPressBounce(Landroid/view/View;)V
    .locals 3

    .line 1197
    if-nez p0, :cond_0

    .line 1198
    return-void

    .line 1200
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4c31

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1201
    return-void

    .line 1203
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1204
    new-instance v0, Lapp/patches/ui/DownloadsUiHelper$11;

    invoke-direct {v0}, Lapp/patches/ui/DownloadsUiHelper$11;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1227
    return-void
.end method

.method private static clearTopInsetsOnHierarchy(Landroid/view/View;Landroid/view/View;Z)V
    .locals 4

    .line 167
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 168
    nop

    .line 169
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    .line 170
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 168
    invoke-virtual {p0, v1, v0, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 172
    :cond_0
    if-eqz p1, :cond_1

    .line 173
    nop

    .line 174
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    .line 175
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 173
    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 177
    :cond_1
    if-eqz p2, :cond_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_2

    .line 178
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 179
    nop

    .line 180
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    .line 181
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    .line 179
    invoke-virtual {p0, p1, v0, p2, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 183
    :cond_2
    return-void
.end method

.method private static computeDownloadItemKey(Ljava/lang/Object;)Ljava/lang/String;
    .locals 6

    .line 927
    const-string v0, ""

    if-nez p0, :cond_0

    .line 928
    return-object v0

    .line 930
    :cond_0
    const-string v1, "getSubjectId"

    invoke-static {p0, v1}, Lapp/patches/ui/DownloadsUiHelper;->invokeGetterString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 931
    const-string v2, "getResourceId"

    invoke-static {p0, v2}, Lapp/patches/ui/DownloadsUiHelper;->invokeGetterString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 932
    const-string v3, "getName"

    invoke-static {p0, v3}, Lapp/patches/ui/DownloadsUiHelper;->invokeGetterString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 933
    const-string v4, "getPostId"

    invoke-static {p0, v4}, Lapp/patches/ui/DownloadsUiHelper;->invokeGetterString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 934
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "|"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 935
    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v0

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 936
    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    move-object v4, v0

    :goto_2
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 937
    if-eqz v3, :cond_4

    move-object v0, v3

    :cond_4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 938
    const-string v1, "|||"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_5
    return-object v0
.end method

.method public static computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I
    .locals 3

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result p1

    if-nez p0, :cond_0

    return p1

    :cond_0
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_insets_done

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    if-eqz v1, :cond_insets_done

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_legacy_insets

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->top:I

    goto :goto_check_max

    :cond_legacy_insets
    invoke-virtual {v1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    :goto_check_max
    if-le v0, p1, :cond_insets_done

    move p1, v0

    :cond_insets_done
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v0, 0x1

    aget v0, v1, v0

    if-lez v0, :cond_1

    sub-int v0, p1, v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p0

    :cond_1
    return p1
.end method

.method public static createDownloadsEmptyView(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 10

    .line 977
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 978
    const-string v1, "miku_dl_empty_view"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 979
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 983
    new-instance v1, Lapp/patches/ui/DownloadsUiHelper$7;

    invoke-direct {v1}, Lapp/patches/ui/DownloadsUiHelper$7;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 994
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 995
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 996
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 997
    const/16 v4, 0x20

    invoke-static {p0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x0

    invoke-static {p0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {v1, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 999
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1000
    const-string v5, "bg_miku_icon_circle"

    const-string v6, "drawable"

    invoke-static {p0, v5, v6}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 1001
    if-eqz v5, :cond_0

    .line 1002
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    goto :goto_0

    .line 1004
    :cond_0
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1005
    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1006
    const v7, 0x16ffffff

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1007
    invoke-static {p0, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    const v7, 0x24ffffff

    invoke-virtual {v5, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1008
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1010
    :goto_0
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1011
    const-string v5, "ic_miku_empty_downloads"

    invoke-static {p0, v5, v6}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 1012
    if-eqz v5, :cond_1

    .line 1013
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1015
    :cond_1
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x22

    invoke-static {p0, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v9, 0x11

    invoke-direct {v5, v8, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1016
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x48

    invoke-static {p0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v3, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1018
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1019
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1020
    goto :goto_1

    .line 1021
    :cond_2
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->isHindi()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1022
    const-string p2, "\u0905\u092d\u0940 \u0915\u094b\u0908 \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0928\u0939\u0940\u0902"

    goto :goto_1

    .line 1023
    :cond_3
    const-string p2, "Your downloads will show up here"

    .line 1019
    :goto_1
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1024
    const p2, -0xa0a09

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1025
    const/high16 p2, 0x41840000    # 16.5f

    const/4 v4, 0x2

    invoke-virtual {v3, v4, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1026
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1027
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1028
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {p2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1030
    const/16 v7, 0x10

    invoke-static {p0, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1031
    invoke-virtual {v1, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1033
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1034
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->isHindi()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1035
    const-string v3, "\u0911\u092b\u093c\u0932\u093e\u0907\u0928 \u0926\u0947\u0916\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u092e\u0942\u0935\u0940\u091c\u093c \u092f\u093e \u0936\u094b\u091c\u093c \u0938\u0947\u0935 \u0915\u0930\u0947\u0902\u0964"

    goto :goto_2

    .line 1036
    :cond_4
    const-string v3, "Save movies and series to watch offline anytime."

    .line 1034
    :goto_2
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1037
    const v3, -0x67675e

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1038
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {p2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1039
    invoke-virtual {p2, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1040
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1042
    const/4 v7, 0x6

    invoke-static {p0, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1043
    invoke-virtual {v1, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1045
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1046
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 1047
    goto :goto_3

    .line 1048
    :cond_5
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->isHindi()Z

    move-result p3

    if-eqz p3, :cond_6

    const-string p3, "\u092b\u094d\u0930\u0940 \u0938\u094b\u0930\u094d\u0938 \u0916\u094b\u091c\u0947\u0902"

    goto :goto_3

    :cond_6
    const-string p3, "Find more free sources"

    .line 1046
    :goto_3
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1049
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1050
    const/high16 p3, 0x41580000    # 13.5f

    invoke-virtual {p2, v4, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1051
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1052
    invoke-virtual {p2, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1053
    const-string p3, "bg_miku_dl_play_pill"

    invoke-static {p0, p3, v6}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 1054
    if-eqz p3, :cond_7

    .line 1055
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1057
    :cond_7
    const/16 p3, 0x16

    invoke-static {p0, p3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {p0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, p3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-static {p0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p2, v3, v6, p3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1058
    invoke-static {p2}, Lapp/patches/ui/DownloadsUiHelper;->attachPressBounce(Landroid/view/View;)V

    .line 1059
    new-instance p3, Lapp/patches/ui/DownloadsUiHelper$8;

    invoke-direct {p3, p1}, Lapp/patches/ui/DownloadsUiHelper$8;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1072
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 1073
    const/16 p3, 0x28

    invoke-static {p0, p3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-direct {p1, v5, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1074
    const/16 p3, 0x14

    invoke-static {p0, p3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1075
    invoke-virtual {v1, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1077
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1079
    iput v9, p0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1080
    invoke-virtual {v0, v1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1081
    return-object v0
.end method

.method private static createPlainBackButton(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 4

    .line 289
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 290
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 291
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 292
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 293
    new-instance v1, Lapp/patches/ui/DownloadsUiHelper$BackChevronView;

    invoke-direct {v1, p0}, Lapp/patches/ui/DownloadsUiHelper$BackChevronView;-><init>(Landroid/content/Context;)V

    .line 294
    const/16 v2, 0x16

    invoke-static {p0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 295
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x11

    invoke-direct {v2, p0, p0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->attachBackPressEffect(Landroid/view/View;)V

    .line 297
    return-object v0
.end method

.method private static createProgressiveBlurView(Landroid/content/Context;)Landroid/view/View;
    .locals 4

    .line 1260
    :try_start_0
    const-string v0, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1261
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 1262
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1263
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 1264
    check-cast p0, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1267
    :cond_0
    goto :goto_0

    .line 1266
    :catchall_0
    move-exception p0

    .line 1268
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static dp(Landroid/content/Context;I)I
    .locals 0

    .line 1312
    if-nez p0, :cond_0

    .line 1313
    mul-int/lit8 p1, p1, 0x3

    return p1

    .line 1315
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 1316
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static findFileManagerScope(Landroid/view/View;)Landroid/view/View;
    .locals 5

    .line 557
    const/4 v0, 0x0

    move-object v1, v0

    .line 558
    :goto_0
    if-eqz p0, :cond_3

    const-string v2, "miku_dl_sticky_host"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object p0

    :cond_0
    if-nez v1, :cond_1

    .line 559
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 560
    const-string v3, "flDownloadingContainer"

    const-string v4, "id"

    invoke-static {v2, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 561
    if-eqz v2, :cond_1

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 562
    move-object v1, p0

    .line 564
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 565
    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_2

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object p0, v0

    .line 566
    goto :goto_0

    .line 567
    :cond_3
    return-object v1
.end method

.method private static findTransitionSceneRoot(Landroid/view/View;)Landroid/view/ViewGroup;
    .locals 5

    .line 503
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 504
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 505
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "cl_root"

    const-string v4, "id"

    invoke-static {v2, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 506
    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 507
    :goto_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 508
    check-cast v2, Landroid/view/ViewGroup;

    return-object v2

    .line 510
    :cond_1
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    .line 511
    check-cast v0, Landroid/view/ViewGroup;

    return-object v0

    .line 514
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 515
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    :cond_3
    return-object v1
.end method

.method private static getStatusBarHeightPx(Landroid/content/Context;)I
    .locals 4

    .line 1300
    if-nez p0, :cond_0

    .line 1301
    const/4 p0, 0x0

    return p0

    .line 1303
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1304
    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1305
    if-lez v1, :cond_1

    .line 1306
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 1308
    :cond_1
    const/16 v0, 0x18

    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static hideDownloadingContainerAnimated(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method private static unused_hideDownloadingContainerAnimated(Landroid/view/View;)V
    .locals 7

    .line 473
    if-nez p0, :cond_0

    .line 474
    return-void

    .line 476
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lapp/patches/ui/DownloadsUiHelper;->sLastCompletionMs:J

    .line 477
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    .line 478
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 479
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyStateForDownloading(Landroid/view/View;)V

    .line 480
    return-void

    .line 482
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findTransitionSceneRoot(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    .line 483
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isLaidOut()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 485
    :try_start_0
    new-instance v2, Landroid/transition/TransitionSet;

    invoke-direct {v2}, Landroid/transition/TransitionSet;-><init>()V

    .line 486
    new-instance v3, Landroid/transition/ChangeBounds;

    invoke-direct {v3}, Landroid/transition/ChangeBounds;-><init>()V

    .line 487
    const-wide/16 v4, 0x12c

    invoke-virtual {v3, v4, v5}, Landroid/transition/ChangeBounds;->setDuration(J)Landroid/transition/Transition;

    .line 488
    sget-object v4, Lapp/patches/ui/DownloadsUiHelper;->EASE_OUT_CUBIC:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v3, v4}, Landroid/transition/ChangeBounds;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    .line 489
    new-instance v4, Landroid/transition/Fade;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Landroid/transition/Fade;-><init>(I)V

    .line 490
    invoke-virtual {v4, p0}, Landroid/transition/Fade;->addTarget(Landroid/view/View;)Landroid/transition/Transition;

    .line 491
    const-wide/16 v5, 0xb4

    invoke-virtual {v4, v5, v6}, Landroid/transition/Fade;->setDuration(J)Landroid/transition/Transition;

    .line 492
    invoke-virtual {v2, v3}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 493
    invoke-virtual {v2, v4}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 494
    invoke-static {v0, v2}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 496
    goto :goto_0

    .line 495
    :catchall_0
    move-exception v0

    .line 498
    :cond_2
    :goto_0
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 499
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyStateForDownloading(Landroid/view/View;)V

    .line 500
    return-void
.end method

.method private static injectMainChrome(Landroid/view/ViewGroup;Landroid/app/Activity;ZLandroid/view/View;Landroid/view/View;)V
    .locals 8

    .line 208
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 209
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v1

    .line 210
    const/16 v2, 0x2c

    invoke-static {v0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 211
    add-int/2addr v4, v1

    const/16 v5, 0x14

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    add-int/2addr v4, v5

    :cond_1
    if-eqz p2, :cond_2

    const-string p4, "miku_dl_panel_back"

    invoke-virtual {p0, p4}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_2

    .line 228
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->createPlainBackButton(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 229
    invoke-virtual {v4, p4}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 230
    invoke-static {v0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p4

    .line 231
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, p4, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 232
    const p4, 0x800033

    iput p4, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 233
    const/16 p4, 0x8

    invoke-static {v0, p4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p4

    invoke-virtual {v2, p4}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 234
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 235
    new-instance p4, Lapp/patches/ui/DownloadsUiHelper$1;

    invoke-direct {p4, p3, p1}, Lapp/patches/ui/DownloadsUiHelper$1;-><init>(Landroid/view/View;Landroid/app/Activity;)V

    invoke-virtual {v4, p4}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 246
    invoke-virtual {p0, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    :cond_2
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const p3, 0x5f4d4c35

    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 250
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p3, p1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 251
    new-instance p1, Lapp/patches/ui/DownloadsUiHelper$2;

    invoke-direct {p1, p0, p2}, Lapp/patches/ui/DownloadsUiHelper$2;-><init>(Landroid/view/ViewGroup;Z)V

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 259
    :cond_3
    return-void
.end method

.method private static invokeGetterString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 943
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 944
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 945
    if-eqz p0, :cond_0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    .line 946
    :catchall_0
    move-exception p0

    .line 947
    return-object v0
.end method

.method public static isDownloadPanelActivity(Landroid/app/Activity;)Z
    .locals 1

    .line 1174
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DownloadPanelActivity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isHindi()Z
    .locals 2

    .line 76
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

    .line 77
    :catchall_0
    move-exception v0

    .line 78
    const/4 v0, 0x0

    return v0
.end method

.method public static onDownloadedListSubmit(Ljava/lang/Object;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 835
    if-eqz p0, :cond_0

    :cond_0
    return-void

    .line 840
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getView"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 841
    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_1

    .line 842
    check-cast p0, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 841
    :cond_1
    move-object p0, v0

    .line 845
    :goto_0
    goto :goto_1

    .line 844
    :catchall_0
    move-exception p0

    move-object p0, v0

    .line 846
    :goto_1
    if-nez p0, :cond_2

    .line 847
    return-void

    .line 849
    :cond_2
    const-string v2, "miku_dl_rv_target"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 850
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-nez v2, :cond_3

    .line 851
    return-void

    .line 853
    :cond_3
    check-cast p0, Landroid/view/ViewGroup;

    .line 854
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_2

    :cond_4
    move v2, v1

    .line 856
    :goto_2
    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 855
    :cond_5
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->computeDownloadItemKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 858
    const v0, 0x5f4d4c36

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 859
    const v4, 0x5f4d4c37

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    .line 860
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0, v0, v6}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 861
    invoke-virtual {p0, v4, p1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 863
    instance-of v0, v3, Ljava/lang/Integer;

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Landroid/view/ViewGroup;->isLaidOut()Z

    move-result v0

    if-eqz v0, :cond_d

    if-gtz v2, :cond_6

    goto :goto_6

    .line 866
    :cond_6
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 867
    const/4 v3, 0x1

    if-le v2, v0, :cond_7

    move v4, v3

    goto :goto_3

    :cond_7
    move v4, v1

    .line 868
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sget-wide v8, Lapp/patches/ui/DownloadsUiHelper;->sLastCompletionMs:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0xdac

    cmp-long v6, v6, v8

    if-gez v6, :cond_8

    move v6, v3

    goto :goto_4

    :cond_8
    move v6, v1

    .line 869
    :goto_4
    instance-of v7, v5, Ljava/lang/String;

    if-eqz v7, :cond_9

    if-eqz p1, :cond_9

    check-cast v5, Ljava/lang/String;

    .line 870
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    move v1, v3

    goto :goto_5

    :cond_9
    nop

    .line 871
    :goto_5
    if-nez v4, :cond_c

    if-eqz v6, :cond_a

    if-ge v2, v0, :cond_c

    :cond_a
    if-eqz v1, :cond_b

    if-ge v2, v0, :cond_c

    .line 872
    :cond_b
    return-void

    .line 875
    :cond_c
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 876
    new-instance v0, Lapp/patches/ui/DownloadsUiHelper$6;

    invoke-direct {v0, p0}, Lapp/patches/ui/DownloadsUiHelper$6;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 924
    return-void

    .line 864
    :cond_d
    :goto_6
    return-void
.end method

.method public static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Lapp/patches/ui/DownloadsUiHelper;->sResCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v2, :cond_1

    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-virtual {v1, p2, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_1

    move-object v2, v1

    :cond_1
    invoke-virtual {v2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return p0

    :cond_4
    :goto_0
    return v0
.end method

.method public static resolveCanvasBg(Landroid/content/Context;)I
    .locals 5

    .line 83
    if-eqz p0, :cond_1

    .line 85
    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 86
    const-string v1, "resolveBgColor"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 87
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 88
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 89
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 92
    :cond_0
    goto :goto_0

    .line 91
    :catchall_0
    move-exception p0

    .line 94
    :cond_1
    :goto_0
    const p0, -0xf4f4f1

    return p0
.end method

.method public static resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;
    .locals 4

    .line 1272
    if-eqz p0, :cond_1

    .line 1274
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getActivity"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1275
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1276
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 1277
    check-cast p0, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1280
    :cond_0
    goto :goto_0

    .line 1279
    :catchall_0
    move-exception p0

    .line 1282
    :cond_1
    :goto_0
    nop

    .line 1283
    :goto_1
    instance-of p0, p1, Landroid/content/ContextWrapper;

    if-eqz p0, :cond_3

    .line 1284
    instance-of p0, p1, Landroid/app/Activity;

    if-eqz p0, :cond_2

    .line 1285
    check-cast p1, Landroid/app/Activity;

    return-object p1

    .line 1287
    :cond_2
    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_1

    .line 1289
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static setupDownloadMain(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 115
    if-nez p1, :cond_0

    .line 116
    return-void

    .line 118
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 119
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 120
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v1

    .line 122
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveCanvasBg(Landroid/content/Context;)I

    move-result v0

    .line 123
    invoke-static {p0, p1, p2, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->applyCanvasColors(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;IZ)V

    .line 124
    invoke-static {p1, p2, v1}, Lapp/patches/ui/DownloadsUiHelper;->clearTopInsetsOnHierarchy(Landroid/view/View;Landroid/view/View;Z)V

    .line 126
    if-eqz p3, :cond_1

    .line 127
    const-string p2, "miku_blur_target"

    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 129
    :cond_1
    if-eqz p4, :cond_2

    .line 130
    const/4 p2, 0x4

    invoke-virtual {p4, p2}, Landroid/view/View;->setVisibility(I)V

    .line 131
    invoke-virtual {p4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 132
    if-eqz p2, :cond_2

    .line 133
    const/4 v0, 0x1

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 134
    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 135
    invoke-virtual {p4, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    :cond_2
    instance-of p2, p1, Landroid/view/ViewGroup;

    if-eqz p2, :cond_3

    .line 140
    move-object p2, p1

    check-cast p2, Landroid/view/ViewGroup;

    invoke-static {p2, p0, v1, p4, p3}, Lapp/patches/ui/DownloadsUiHelper;->injectMainChrome(Landroid/view/ViewGroup;Landroid/app/Activity;ZLandroid/view/View;Landroid/view/View;)V

    .line 142
    :cond_3
    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->applyOledSurface(Landroid/view/View;)V

    .line 143
    return-void
.end method

.method public static setupFileManager(Ljava/lang/Object;Landroid/view/View;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/patches/ui/DownloadsUiHelper;->lockViewPagerSwipe(Landroid/content/Context;Landroid/view/View;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->applyOledSurface(Landroid/view/View;)V

    return-void
.end method

.method private static unused_setupFileManager(Ljava/lang/Object;Landroid/view/View;)V
    .locals 5

    .line 326
    if-nez p1, :cond_0

    .line 327
    return-void

    .line 329
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 330
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 331
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result p0

    .line 332
    nop

    .line 333
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    .line 334
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 332
    const/4 v4, 0x0

    invoke-virtual {p1, v1, v4, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 336
    const-string v1, "cl_root"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 337
    if-eqz v1, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 338
    :goto_0
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    .line 339
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Lapp/patches/ui/DownloadsUiHelper;->findAppBarInGroup(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-static {v1, v0, p0}, Lapp/patches/ui/DownloadsUiHelper;->applyAppBarTopPadding(Landroid/view/View;Landroid/content/Context;Z)V

    const v2, 0x5f4d4c39

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v2, Lapp/patches/ui/DownloadsUiHelper$3;

    invoke-direct {v2, v1, v0, p0}, Lapp/patches/ui/DownloadsUiHelper$3;-><init>(Landroid/view/View;Landroid/content/Context;Z)V

    invoke-virtual {v1, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_2
    invoke-static {v0, p1}, Lapp/patches/ui/DownloadsUiHelper;->lockViewPagerSwipe(Landroid/content/Context;Landroid/view/View;)V

    invoke-static {v0, p1}, Lapp/patches/ui/DownloadsUiHelper;->styleDownloadsHeaderRow(Landroid/content/Context;Landroid/view/View;)V

    invoke-static {v0, p1}, Lapp/patches/ui/DownloadsUiHelper;->attachDownloadingVisibilitySync(Landroid/content/Context;Landroid/view/View;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->applyOledSurface(Landroid/view/View;)V

    .line 359
    return-void
.end method

.method public static setupSeriesListActivity(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/CharSequence;)V
    .locals 11

    .line 1090
    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 1093
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1094
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveCanvasBg(Landroid/content/Context;)I

    move-result v1

    .line 1095
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1096
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 1098
    const/16 v3, 0x8

    if-eqz p2, :cond_1

    .line 1099
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1101
    :cond_1
    if-eqz p3, :cond_2

    .line 1102
    const-string p2, "miku_blur_target"

    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1103
    invoke-virtual {p3, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1106
    :cond_2
    const-string p2, "miku_series_host"

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p2

    .line 1107
    instance-of v1, p2, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_3

    .line 1108
    check-cast p2, Landroid/widget/FrameLayout;

    goto :goto_0

    .line 1109
    :cond_3
    instance-of p2, p1, Landroid/widget/FrameLayout;

    if-eqz p2, :cond_4

    move-object p2, p1

    check-cast p2, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_4
    const/4 p2, 0x0

    .line 1110
    :goto_0
    if-eqz p2, :cond_8

    const-string v1, "miku_series_header"

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_8

    .line 1111
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result v4

    .line 1112
    const/16 v5, 0x34

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    add-int/2addr v5, v4

    .line 1113
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->createProgressiveBlurView(Landroid/content/Context;)Landroid/view/View;

    move-result-object v6

    .line 1114
    const/16 v7, 0x30

    const/4 v8, -0x1

    if-eqz v6, :cond_5

    .line 1115
    const-string v9, "52"

    invoke-virtual {v6, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1116
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 1117
    const/16 v10, 0x18

    invoke-static {v0, v10}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v10

    add-int/2addr v10, v5

    invoke-direct {v9, v8, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1118
    iput v7, v9, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1119
    invoke-virtual {p2, v6, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1120
    if-eqz p3, :cond_5

    .line 1121
    invoke-static {p3, v6}, Lapp/patches/ui/DownloadsUiHelper;->attachBlurInvalidator(Landroid/view/View;Landroid/view/View;)V

    .line 1125
    :cond_5
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1126
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1127
    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1128
    const/16 v1, 0x10

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1129
    invoke-static {v0, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p3, v3, v4, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1130
    const/4 v1, 0x1

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1132
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->createPlainBackButton(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 1133
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2c

    invoke-static {v0, v6}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v0, v6}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v4, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1134
    invoke-virtual {p3, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1135
    new-instance v4, Lapp/patches/ui/DownloadsUiHelper$9;

    invoke-direct {v4, p0}, Lapp/patches/ui/DownloadsUiHelper$9;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1142
    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1143
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->isHindi()Z

    move-result p4

    if-eqz p4, :cond_7

    const-string p4, "\u090f\u092a\u093f\u0938\u094b\u0921"

    goto :goto_1

    :cond_7
    const-string p4, "Episodes"

    :goto_1
    invoke-virtual {p0, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1144
    const p4, -0xa0a09

    invoke-virtual {p0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1145
    const/4 p4, 0x2

    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {p0, p4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1146
    const-string p4, "sans-serif-medium"

    invoke-static {p4, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p4

    invoke-virtual {p0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1147
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1148
    sget-object p4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1149
    const/4 p4, 0x6

    invoke-static {v0, p4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p4

    invoke-virtual {p0, p4, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1150
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p4, v2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, p0, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1152
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v8, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1154
    iput v7, p0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1155
    invoke-virtual {p2, p3, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1157
    :cond_8
    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->applyOledSurface(Landroid/view/View;)V

    .line 1158
    return-void

    .line 1091
    :cond_9
    :goto_2
    return-void
.end method

.method public static showDownloadingContainerAnimated(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method private static unused_showDownloadingContainerAnimated(Landroid/view/View;)V
    .locals 6

    .line 445
    if-nez p0, :cond_0

    .line 446
    return-void

    .line 448
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 449
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyStateForDownloading(Landroid/view/View;)V

    .line 450
    return-void

    .line 452
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findTransitionSceneRoot(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    .line 453
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 455
    :try_start_0
    new-instance v1, Landroid/transition/TransitionSet;

    invoke-direct {v1}, Landroid/transition/TransitionSet;-><init>()V

    .line 456
    new-instance v2, Landroid/transition/ChangeBounds;

    invoke-direct {v2}, Landroid/transition/ChangeBounds;-><init>()V

    .line 457
    const-wide/16 v3, 0x118

    invoke-virtual {v2, v3, v4}, Landroid/transition/ChangeBounds;->setDuration(J)Landroid/transition/Transition;

    .line 458
    sget-object v3, Lapp/patches/ui/DownloadsUiHelper;->EASE_OUT_CUBIC:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v2, v3}, Landroid/transition/ChangeBounds;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    .line 459
    new-instance v3, Landroid/transition/Fade;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/transition/Fade;-><init>(I)V

    .line 460
    invoke-virtual {v3, p0}, Landroid/transition/Fade;->addTarget(Landroid/view/View;)Landroid/transition/Transition;

    .line 461
    const-wide/16 v4, 0xf0

    invoke-virtual {v3, v4, v5}, Landroid/transition/Fade;->setDuration(J)Landroid/transition/Transition;

    .line 462
    invoke-virtual {v1, v2}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 463
    invoke-virtual {v1, v3}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 464
    invoke-static {v0, v1}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 466
    goto :goto_0

    .line 465
    :catchall_0
    move-exception v0

    .line 468
    :cond_2
    :goto_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 469
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyStateForDownloading(Landroid/view/View;)V

    .line 470
    return-void
.end method

.method public static styleAllEpisodesItem(Landroid/view/View;)V
    .locals 6

    .line 952
    if-nez p0, :cond_0

    .line 953
    return-void

    .line 955
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 956
    const-string v1, "v_all_ep_btn"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 957
    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v3

    .line 958
    :goto_0
    if-eqz v1, :cond_2

    .line 959
    const-string v4, "bg_miku_dl_save_pill"

    const-string v5, "drawable"

    invoke-static {v0, v4, v5}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 960
    if-eqz v4, :cond_2

    .line 961
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundResource(I)V

    .line 964
    :cond_2
    const-string v1, "tv_all_episodes"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 965
    if-eqz v0, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 966
    :cond_3
    instance-of v0, v3, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 967
    check-cast v3, Landroid/widget/TextView;

    const v0, -0xa0a09

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 969
    :cond_4
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->attachPressBounce(Landroid/view/View;)V

    .line 970
    return-void
.end method

.method public static styleDownloadedItem(Ljava/lang/Object;Landroid/view/View;ZZ)V
    .locals 5

    .line 738
    if-nez p1, :cond_0

    .line 739
    return-void

    .line 741
    :cond_0
    const v0, 0x5f4d4c3e

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_miku_first_style_dl

    return-void

    :cond_miku_first_style_dl
    invoke-virtual {p1, v0, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 742
    const-string p3, "miku_dl_card"

    const-string v0, "id"

    invoke-static {p0, p3, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 743
    const/4 v1, 0x0

    if-eqz p3, :cond_1

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    goto :goto_0

    :cond_1
    move-object p3, v1

    .line 744
    :goto_0
    const-string v2, "drawable"

    if-eqz p3, :cond_2

    .line 745
    const-string v3, "bg_miku_media_card"

    invoke-static {p0, v3, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 746
    if-eqz v3, :cond_2

    .line 747
    invoke-virtual {p3, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 751
    :cond_2
    const-string p3, "tv_btn"

    invoke-static {p0, p3, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 752
    if-eqz p3, :cond_3

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    goto :goto_1

    :cond_3
    move-object p3, v1

    .line 753
    :goto_1
    if-eqz p3, :cond_6

    const/16 p2, 0x8

    invoke-virtual {p3, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    const-string p2, "miku_dl_play_btn"

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_miku_dl_no_play

    invoke-static {p2, p1}, Lapp/patches/ui/DownloadsUiHelper;->forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V

    :cond_miku_dl_no_play
    const/4 v4, 0x0

    .line 766
    const-string p2, "tv_save_to"

    invoke-static {p0, p2, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 767
    if-eqz p2, :cond_7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    goto :goto_2

    :cond_7
    move-object p2, v1

    .line 768
    :goto_2
    instance-of p3, p2, Landroid/widget/TextView;

    const v3, -0x47473c

    if-eqz p3, :cond_9

    .line 769
    check-cast p2, Landroid/widget/TextView;

    .line 770
    const-string p3, "bg_miku_dl_save_pill"

    invoke-static {p0, p3, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 771
    if-eqz p3, :cond_8

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 772
    :cond_8
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 773
    const/16 p3, 0xc

    invoke-static {p0, p3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, p3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, v2, v4, p3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 776
    :cond_9
    const-string p2, "tv_name"

    invoke-static {p0, p2, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 777
    if-eqz p2, :cond_a

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    goto :goto_3

    :cond_a
    move-object p2, v1

    .line 778
    :goto_3
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_b

    .line 779
    check-cast p2, Landroid/widget/TextView;

    const p3, -0xa0a09

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 782
    :cond_b
    const-string p2, "tv_file_size"

    invoke-static {p0, p2, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 783
    if-eqz p2, :cond_c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    goto :goto_4

    :cond_c
    move-object p2, v1

    .line 784
    :goto_4
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_d

    .line 785
    check-cast p2, Landroid/widget/TextView;

    const p3, -0x67675e

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 788
    :cond_d
    const-string p2, "tv_series_count"

    invoke-static {p0, p2, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 789
    if-eqz p2, :cond_e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    goto :goto_5

    :cond_e
    move-object p2, v1

    .line 790
    :goto_5
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_f

    .line 791
    check-cast p2, Landroid/widget/TextView;

    const p3, -0xbac6

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 794
    :cond_f
    const-string p2, "tv_read_progress"

    invoke-static {p0, p2, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 795
    if-eqz p2, :cond_10

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 796
    :cond_10
    instance-of p2, v1, Landroid/widget/TextView;

    if-eqz p2, :cond_11

    .line 797
    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 800
    :cond_11
    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->styleMoreButton(Landroid/content/Context;Landroid/view/View;)V

    .line 801
    return-void
.end method

.method public static styleDownloadedRecycler(Ljava/lang/Object;Landroid/view/View;)V
    .locals 4

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "miku_dl_rv_target"

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->disableRecyclerWobble(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "DownloadSeriesListActivity"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    if-eqz v1, :cond_3

    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result p0

    const/16 v1, 0x38

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    add-int/2addr p0, v1

    const/16 v1, 0x1c

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v2, p0, v2, v0}, Landroid/view/View;->setPadding(IIII)V

    move-object p0, p1

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_2

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_2
    return-void

    :cond_3
    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->attachUnifiedRecycler(Ljava/lang/Object;Landroid/view/View;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    return-void
.end method

.method private static unused_styleDownloadedRecycler(Ljava/lang/Object;Landroid/view/View;)V
    .locals 4

    .line 804
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 805
    return-void

    .line 807
    :cond_0
    const-string v0, "miku_dl_rv_target"

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->disableRecyclerWobble(Landroid/view/View;)V

    .line 808
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 809
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 810
    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 811
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DownloadSeriesListActivity"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v1

    .line 812
    :goto_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result p0

    .line 816
    const/16 v3, 0x1c

    if-eqz v2, :cond_2

    .line 817
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->getStatusBarHeightPx(Landroid/content/Context;)I

    move-result p0

    const/16 v2, 0x38

    invoke-static {v0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    add-int/2addr p0, v2

    .line 818
    invoke-static {v0, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    goto :goto_1

    .line 819
    :cond_2
    invoke-static {p1, v0}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result p0

    const/16 v2, 0x5c

    invoke-static {v0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    add-int/2addr p0, v2

    const/16 v2, 0x60

    invoke-static {v0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 826
    :goto_1
    invoke-virtual {p1, v1, p0, v1, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 827
    move-object p0, p1

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    instance-of v2, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_miku_skip_fixed_dl

    move-object v2, p1

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    :cond_miku_skip_fixed_dl
    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    .line 828
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 829
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_4

    .line 830
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 832
    :cond_4
    return-void
.end method

.method public static styleDownloadingHeader(Landroid/view/View;)V
    .locals 9

    .line 579
    if-nez p0, :cond_0

    .line 580
    return-void

    .line 582
    :cond_0
    move-object v8, p0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 583
    const/16 v1, 0x10

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v0, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v4, 0x8

    invoke-static {v0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p0, v2, v3, v1, v5}, Landroid/view/View;->setPadding(IIII)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->disableParentRecyclerWobble(Landroid/view/View;)V

    .line 585
    const-string v1, "tv_title"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 586
    const/4 v3, 0x2

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    .line 587
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 588
    instance-of v6, v1, Landroid/widget/TextView;

    if-eqz v6, :cond_1

    .line 589
    check-cast v1, Landroid/widget/TextView;

    .line 590
    const v6, -0xa0a09

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 591
    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {v1, v3, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 592
    const-string v6, "sans-serif-medium"

    const/4 v7, 0x1

    invoke-static {v6, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v6, -0x435c28f6    # -0.02f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 593
    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 594
    instance-of v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v7, :cond_1

    .line 595
    move-object v7, v6

    check-cast v7, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v7, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 596
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadingCountBadge(Landroid/view/View;)V

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncPanelHeaderAlignment(Landroid/view/View;)V

    const-string v1, "tv_transfer"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 603
    if-eqz v1, :cond_3

    .line 604
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 605
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 606
    check-cast p0, Landroid/widget/TextView;

    .line 607
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 608
    invoke-virtual {p0, v1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 609
    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 610
    const/16 v1, 0x8

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v1, v2, v5, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 611
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p0, v3, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 612
    const-string v0, "sans-serif-medium"

    invoke-static {v0, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 613
    const v0, -0xbac6

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 614
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 615
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_2

    .line 616
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 617
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 619
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->attachPressBounce(Landroid/view/View;)V

    .line 622
    :cond_3
    invoke-static {v8}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyFromInlineView(Landroid/view/View;)V

    return-void
.end method

.method public static styleDownloadingItem(Landroid/view/View;IZ)V
    .locals 12

    .line 625
    if-nez p0, :cond_0

    .line 626
    return-void

    .line 628
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "id"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_st_act

    const/4 v6, 0x2

    if-ne p1, v6, :cond_st_noact

    :cond_st_act
    if-nez p2, :cond_st_noact

    move p2, v1

    goto :goto_st_act

    :cond_st_noact
    move p2, v5

    :goto_st_act
    const/4 v6, 0x4

    if-ne p1, v6, :cond_st_pau

    move v6, v1

    goto :goto_st_pau

    :cond_st_pau
    move v6, v5

    :goto_st_pau
    const/4 v7, 0x6

    if-ne p1, v7, :cond_st_fai

    goto :goto_st_key

    :cond_st_fai
    move v1, v5

    :goto_st_key
    const/4 v8, 0x0

    if-eqz p2, :cond_key_p

    or-int/lit8 v8, v8, 0x1

    :cond_key_p
    if-eqz v6, :cond_key_f

    or-int/lit8 v8, v8, 0x2

    :cond_key_f
    if-eqz v1, :cond_key_done

    or-int/lit8 v8, v8, 0x4

    :cond_key_done
    const-string v3, "drawable"

    const v9, 0x5f4d4c3c

    invoke-virtual {p0, v9}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_full_dl_style

    move v8, v1

    goto :cond_2

    :cond_full_dl_style
    invoke-virtual {p0, v9, v8}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move v8, v1

    .line 629
    const-string p1, "miku_dl_card"

    invoke-static {v0, p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 630
    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p0

    .line 631
    :goto_0
    if-eqz v1, :cond_2

    .line 632
    const-string v7, "bg_miku_media_card"

    invoke-static {v0, v7, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 633
    if-eqz v7, :cond_2

    .line 634
    invoke-virtual {v1, v7}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_2
    const-string p1, "card_cover"

    invoke-static {v0, p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    goto :goto_1

    :cond_3
    move-object p1, v4

    :goto_1
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    instance-of v9, v7, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v9, :cond_4

    check-cast v7, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v9, v7, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v9, :cond_4

    iput v5, v7, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p1, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    move v1, v8

    .line 654
    const-string p1, "pb_download"

    invoke-static {v0, p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 655
    if-eqz p1, :cond_9

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    goto :goto_5

    :cond_9
    move-object p1, v4

    .line 656
    :goto_5
    nop

    .line 657
    if-eqz p1, :cond_f

    .line 658
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v7

    .line 659
    if-eqz p2, :cond_a

    const-string v9, "bg_miku_dl_progress_active"

    goto :goto_6

    .line 662
    :cond_a
    if-eqz v6, :cond_b

    const-string v9, "bg_miku_dl_progress_paused"

    goto :goto_6

    .line 663
    :cond_b
    if-eqz v1, :cond_c

    const-string v9, "bg_miku_dl_progress_failed"

    goto :goto_6

    :cond_c
    const-string v9, "bg_miku_dl_progress_waiting"

    .line 664
    :goto_6
    invoke-static {v0, v9, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    .line 665
    if-eqz v9, :cond_10

    const v8, 0x5f4d4c32

    invoke-virtual {p1, v8}, Landroid/widget/ProgressBar;->getTag(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_10

    .line 666
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 667
    if-eqz v9, :cond_10

    .line 668
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_d

    .line 669
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v10}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v10

    goto :goto_7

    :cond_d
    move-object v10, v4

    .line 670
    :goto_7
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getSecondaryProgress()I

    move-result v4

    invoke-virtual {p1, v9}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 671
    if-eqz v10, :cond_e

    invoke-virtual {v10}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_e

    .line 672
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_e

    :cond_e
    invoke-virtual {p1, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 675
    invoke-virtual {p1, v7}, Landroid/widget/ProgressBar;->setProgress(I)V

    invoke-virtual {p1, v5}, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V

    invoke-virtual {p1, v4}, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V

    const/4 v4, 0x0

    .line 676
    invoke-virtual {p1, v8, v11}, Landroid/widget/ProgressBar;->setTag(ILjava/lang/Object;)V

    goto :goto_8

    .line 657
    :cond_f
    move v7, v5

    .line 682
    :cond_10
    :goto_8
    const-string p1, "tv_state_progress"

    invoke-static {v0, p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 683
    if-eqz p1, :cond_11

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    goto :goto_9

    :cond_11
    move-object p1, v4

    .line 684
    :goto_9
    if-eqz p1, :cond_12

    .line 685
    const v8, -0x67675e

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 686
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    .line 687
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_12

    if-lez v7, :cond_12

    const/16 v9, 0x64

    if-gt v7, v9, :cond_12

    .line 688
    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    .line 689
    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_12

    .line 690
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " \u00b7 "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 695
    :cond_12
    const-string p1, "tv_time_or_status"

    invoke-static {v0, p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 696
    if-eqz p1, :cond_13

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    goto :goto_a

    :cond_13
    move-object p1, v4

    .line 697
    :goto_a
    if-eqz p1, :cond_17

    .line 698
    if-eqz v6, :cond_14

    const v1, -0x4f4f46

    goto :goto_b

    .line 699
    :cond_14
    if-eqz v1, :cond_15

    const v1, -0x969f

    goto :goto_b

    .line 700
    :cond_15
    if-eqz p2, :cond_16

    const v1, -0xbac6

    goto :goto_b

    :cond_16
    const v1, -0x47473c

    .line 701
    :goto_b
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 702
    invoke-virtual {p1, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 703
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 704
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 705
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 709
    :cond_17
    const-string p1, "iv_state_bg"

    invoke-static {v0, p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 710
    if-eqz p1, :cond_18

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    goto :goto_c

    :cond_18
    move-object p1, v4

    .line 711
    :goto_c
    instance-of v1, p1, Landroid/widget/ImageView;

    if-eqz v1, :cond_1d

    .line 712
    check-cast p1, Landroid/widget/ImageView;

    .line 713
    const-string v1, "bg_miku_dl_circle_glass"

    invoke-static {v0, v1, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 714
    if-eqz v1, :cond_19

    .line 715
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_d

    .line 717
    :cond_19
    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 719
    :goto_d
    if-eqz p2, :cond_1b

    .line 720
    const-string p2, "ic_miku_dl_pause"

    invoke-static {v0, p2, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 721
    if-eqz p2, :cond_1a

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 722
    :cond_1a
    goto :goto_e

    .line 723
    :cond_1b
    const-string p2, "ic_miku_dl_resume"

    invoke-static {v0, p2, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 724
    if-eqz p2, :cond_1c

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 726
    :cond_1c
    :goto_e
    const/4 p2, 0x7

    invoke-static {v0, p2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p2

    .line 727
    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 730
    :cond_1d
    invoke-static {v0, p0}, Lapp/patches/ui/DownloadsUiHelper;->styleMoreButton(Landroid/content/Context;Landroid/view/View;)V

    .line 731
    return-void
.end method

.method private static syncDownloadingProgressText(Landroid/content/Context;Landroid/view/View;)V
    .locals 5

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "id"

    const-string v1, "pb_download"

    invoke-static {p0, v1, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/ProgressBar;

    if-nez v2, :cond_2

    return-void

    :cond_2
    check-cast v1, Landroid/widget/ProgressBar;

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v1

    if-lez v1, :cond_3

    const/16 v2, 0x64

    if-gt v1, v2, :cond_3

    const-string v2, "tv_state_progress"

    invoke-static {p0, v2, v0}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_3

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u00b7 "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private static styleDownloadsHeaderRow(Landroid/content/Context;Landroid/view/View;)V
    .locals 6

    .line 374
    const-string v0, "tv_available_size"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 375
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 376
    :goto_0
    if-nez p1, :cond_1

    .line 377
    return-void

    .line 379
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 380
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_2

    .line 381
    return-void

    .line 383
    :cond_2
    check-cast p1, Landroid/view/ViewGroup;

    .line 384
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 385
    const/16 v2, 0x10

    invoke-static {p0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x6

    invoke-static {p0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v5, 0x8

    invoke-static {p0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, v3, v4, v2, p0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 386
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 387
    if-eqz p0, :cond_3

    .line 388
    const/4 v2, -0x2

    iput v2, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 389
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    :cond_3
    move p0, v0

    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge p0, v2, :cond_9

    .line 393
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 394
    instance-of v3, v2, Landroid/widget/TextView;

    if-nez v3, :cond_4

    .line 395
    goto :goto_3

    .line 397
    :cond_4
    check-cast v2, Landroid/widget/TextView;

    .line 398
    const/4 v3, 0x2

    if-nez p0, :cond_7

    .line 399
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->isHindi()Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921"

    goto :goto_2

    :cond_5
    const-string v4, "Downloads"

    :goto_2
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 400
    const v4, -0xa0a09

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 402
    const-string v3, "sans-serif-medium"

    const/4 v4, 0x1

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v3, -0x435c28f6    # -0.02f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 403
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 404
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 405
    instance-of v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_6

    .line 406
    move-object v4, v3

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 407
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    :cond_6
    goto :goto_3

    .line 410
    :cond_7
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 412
    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 413
    const v4, -0x67675e

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 414
    const/high16 v4, 0x41480000    # 12.5f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 415
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 416
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 417
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ne p0, v3, :cond_8

    .line 418
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 419
    instance-of v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_8

    .line 420
    move-object v4, v3

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 421
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    :cond_8
    :goto_3
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 426
    :cond_9
    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->syncPanelHeaderAlignment(Landroid/view/View;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyFromInlineView(Landroid/view/View;)V

    return-void
.end method

.method private static styleMoreButton(Landroid/content/Context;Landroid/view/View;)V
    .locals 2

    .line 1161
    const-string v0, "iv_more"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1162
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 1163
    :goto_0
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 1164
    check-cast p1, Landroid/widget/ImageView;

    const v0, 0x5f4d4c3c

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_more_first_style

    return-void

    :cond_more_first_style
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0, v1}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 1165
    const-string v1, "drawable"

    const-string v0, "bg_miku_icon_circle"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_miku_more_bg_done

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    :cond_miku_more_bg_done
    const-string v0, "ic_miku_dl_more_dots"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1167
    if-eqz v0, :cond_1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1168
    :cond_1
    const v0, -0x4f4f46

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v0, 0x8

    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 1169
    invoke-virtual {p1, p0, p0, p0, p0}, Landroid/widget/ImageView;->setPadding(IIII)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->attachPressBounce(Landroid/view/View;)V

    .line 1171
    :cond_2
    return-void
.end method

.method private static forwardClickToParentAndBounce(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x5f4d4c3a

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    new-instance v0, Lapp/patches/ui/DownloadsUiHelper$13;

    invoke-direct {v0, p1}, Lapp/patches/ui/DownloadsUiHelper$13;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->attachPressBounce(Landroid/view/View;)V

    return-void
.end method

.method public static syncDownloadingCountBadge(Landroid/view/View;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "miku_dl_count_badge"

    move-object v2, p0

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v5, v4, Landroid/view/View;

    if-eqz v5, :cond_2

    move-object v2, v4

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    :cond_2
    const-string v1, "tv_title"

    const-string v4, "id"

    invoke-static {v0, v1, v4}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    :cond_3
    instance-of v1, v4, Landroid/widget/TextView;

    if-nez v1, :cond_4

    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_return

    move-object v4, p0

    :cond_4
    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_empty_str

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_has_str

    :cond_empty_str
    const-string v0, ""

    :goto_has_str
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_no_match

    add-int/lit8 v2, v1, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x29

    if-eq v5, v6, :cond_check_open

    const v6, 0xff09

    if-ne v5, v6, :cond_no_match

    :cond_check_open
    const/16 v5, 0x28

    invoke-virtual {v0, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    const v6, 0xff08

    invoke-virtual {v0, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-ltz v5, :cond_no_match

    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v0, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_no_match

    const/4 v6, 0x0

    :loop_digit
    if-ge v6, v2, :cond_all_digits

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isDigit(C)Z

    move-result v7

    if-eqz v7, :cond_no_match

    add-int/lit8 v6, v6, 0x1

    goto :loop_digit

    :cond_all_digits
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_skip_title_set

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_skip_title_set

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_skip_title_set
    instance-of v0, v3, Landroid/widget/TextView;

    if-eqz v0, :cond_return

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_set_badge_text

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_check_badge_vis

    :cond_set_badge_text
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_check_badge_vis
    invoke-virtual {v3}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_return

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_badge_sync

    :cond_no_match
    instance-of v0, v3, Landroid/widget/TextView;

    if-eqz v0, :cond_return

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/16 v1, 0x8

    if-eqz v0, :cond_set_vis

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_set_vis

    const/4 v1, 0x0

    :cond_set_vis
    invoke-virtual {v3}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_return

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_return
    :goto_badge_sync
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyFromInlineView(Landroid/view/View;)V

    return-void
.end method

.method private static applyHeaderBox(Landroid/view/View;IIIII)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMinimumHeight()I

    move-result v0

    if-eq v0, p1, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_1
    if-lez p1, :cond_wrap

    move v1, p1

    goto :goto_h

    :cond_wrap
    const/4 v1, -0x2

    :goto_h
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_check_pad

    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p1, v1, :cond_check_pad

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_check_pad
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    if-ne v0, p2, :cond_pad

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    if-ne v0, p3, :cond_pad

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    if-ne v0, p4, :cond_pad

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    if-eq v0, p5, :cond_done

    :cond_pad
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/view/View;->setPadding(IIII)V

    :cond_done
    return-void
.end method

.method private static syncPanelHeaderAlignment(Landroid/view/View;)V
    .locals 11

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    invoke-static {v1, v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v2

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    const-string v10, "id"

    const/4 v4, 0x0

    if-eqz v3, :cond_no_container

    const-string v5, "flDownloadingContainer"

    invoke-static {v0, v5, v10}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_no_container

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    :cond_no_container
    const/4 v1, 0x0

    if-eqz v4, :cond_not_vis

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_not_vis

    const/4 v1, 0x1

    :cond_not_vis
    const-string v5, "tv_title"

    invoke-static {v0, v5, v10}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_skip_dl_hdr

    if-eqz v4, :cond_find_in_any

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    goto :goto_check_tv

    :cond_find_in_any
    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    :goto_check_tv
    if-eqz v6, :cond_skip_dl_hdr

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v5, v4, Landroid/view/View;

    if-eqz v5, :cond_skip_dl_hdr

    check-cast v4, Landroid/view/View;

    const/16 v5, 0x10

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    if-eqz v2, :cond_main_dl_hdr

    const/16 v5, 0x2c

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x3a

    invoke-static {v0, v6}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto :goto_apply_dl_hdr

    :cond_main_dl_hdr
    const/16 v5, 0x2c

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    move v6, v8

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_apply_dl_hdr
    invoke-static/range {v4 .. v9}, Lapp/patches/ui/DownloadsUiHelper;->applyHeaderBox(Landroid/view/View;IIIII)V

    :cond_skip_dl_hdr
    if-eqz v3, :cond_done

    const-string v5, "tv_available_size"

    invoke-static {v0, v5, v10}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_done

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_done

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v5, v4, Landroid/view/View;

    if-eqz v5, :cond_done

    check-cast v4, Landroid/view/View;

    const/16 v5, 0x10

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    if-eqz v2, :cond_normal_dls_row

    if-nez v1, :cond_normal_dls_row

    const/16 v5, 0x2c

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x3a

    invoke-static {v0, v6}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto :goto_apply_dls_row

    :cond_normal_dls_row
    const/16 v5, 0x2c

    invoke-static {v0, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    move v6, v8

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-static {v0, v9}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    :goto_apply_dls_row
    invoke-static/range {v4 .. v9}, Lapp/patches/ui/DownloadsUiHelper;->applyHeaderBox(Landroid/view/View;IIIII)V

    :cond_done
    return-void
.end method

.method private static syncDynamicTopChrome(Landroid/view/ViewGroup;Z)V
    .locals 6

    .line 262
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v1

    if-eqz v1, :cond_top_pad_ok

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v4

    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/view/ViewGroup;->setPadding(IIII)V

    :cond_top_pad_ok
    const-string v1, "clContent"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_cl_content_ok

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_cl_content_ok

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    if-eqz v3, :cond_cl_content_pad_ok

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/view/View;->setPadding(IIII)V

    :cond_cl_content_pad_ok
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_cl_content_ok

    move-object v3, v2

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz v4, :cond_cl_content_ok

    const/4 v4, 0x0

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_cl_content_ok
    const-string v1, "cl_root"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_appbar_ok

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_appbar_ok

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Lapp/patches/ui/DownloadsUiHelper;->findAppBarInGroup(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_appbar_ok

    invoke-static {v1, v0, p1}, Lapp/patches/ui/DownloadsUiHelper;->applyAppBarTopPadding(Landroid/view/View;Landroid/content/Context;Z)V

    :cond_appbar_ok
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    .line 263
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v1

    const-string p1, "miku_dl_panel_back"

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 276
    if-eqz p0, :cond_2

    .line 277
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 278
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_2

    .line 279
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 280
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v0, v1, :cond_2

    .line 281
    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 282
    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    :cond_2
    return-void
.end method

.method private static syncEmptyStateForDownloading(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    const-string v0, "miku_dl_empty_view"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private static unused_syncEmptyStateForDownloading(Landroid/view/View;)V
    .locals 5

    .line 519
    if-nez p0, :cond_0

    .line 520
    return-void

    .line 522
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 523
    if-nez p0, :cond_1

    .line 524
    return-void

    .line 526
    :cond_1
    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result v0

    if-eqz v0, :cond_miku_empty_sync_go

    return-void

    :cond_miku_empty_sync_go
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "flDownloadingContainer"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_sig_no_fl

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_sig_fl

    :cond_sig_no_fl
    const/4 v1, 0x0

    :goto_sig_fl
    const/4 v2, 0x0

    if-eqz v1, :cond_sig_fl_vis_done

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_sig_fl_vis_done

    const/4 v2, 0x1

    :cond_sig_fl_vis_done
    if-eqz v1, :cond_sig_fl_h_zero

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    goto :goto_sig_fl_h

    :cond_sig_fl_h_zero
    const/4 v1, 0x0

    :goto_sig_fl_h
    const/4 v3, 0x0

    const-string v4, "miku_dl_rv_target"

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v4, :cond_sig_rv_done

    const-string v4, "miku_dl_rv_target"

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v4

    if-eqz v4, :cond_sig_rv_done

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v4

    if-lez v4, :cond_sig_rv_done

    const/4 v3, 0x1

    :cond_sig_rv_done
    shl-int/lit8 v2, v2, 0x1c

    shl-int/lit8 v3, v3, 0x1b

    xor-int/2addr v2, v3

    shl-int/lit8 v1, v1, 0xc

    xor-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    xor-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0x5f4d4c3d

    invoke-virtual {p0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_sig_changed

    return-void

    :cond_sig_changed
    invoke-virtual {p0, v2, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncPanelHeaderAlignment(Landroid/view/View;)V

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V

    .line 527
    const-string v1, "flDownloadingContainer"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 528
    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 529
    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    move v0, v1

    .line 531
    :goto_1
    const-string v2, "miku_dl_empty_view"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 532
    if-eqz p0, :cond_8

    .line 533
    if-eqz v0, :cond_4

    const/16 v0, 0x8

    goto :goto_2

    :cond_4
    move v0, v1

    .line 534
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eq v2, v0, :cond_8

    .line 535
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 536
    invoke-virtual {p0}, Landroid/view/View;->isLaidOut()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-nez v2, :cond_6

    .line 537
    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    move v3, v4

    :goto_3
    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 538
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 539
    :cond_6
    if-nez v0, :cond_7

    .line 540
    invoke-virtual {p0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 541
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 542
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xf0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Lapp/patches/ui/DownloadsUiHelper;->EASE_OUT_CUBIC:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_4

    .line 544
    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/DownloadsUiHelper$5;

    invoke-direct {v1, p0}, Lapp/patches/ui/DownloadsUiHelper$5;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 550
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 554
    :cond_8
    :goto_4
    return-void
.end method

.method public static syncMainOled(Ljava/lang/Object;Landroid/view/View;)V
    .locals 5

    .line 301
    if-nez p1, :cond_0

    .line 302
    return-void

    .line 304
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 305
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    .line 306
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v1

    .line 307
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveCanvasBg(Landroid/content/Context;)I

    move-result v2

    .line 308
    const-string v3, "clContent"

    const-string v4, "id"

    invoke-static {v0, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 309
    if-eqz v0, :cond_1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 311
    :goto_0
    invoke-static {p0, p1, v0, v2, v1}, Lapp/patches/ui/DownloadsUiHelper;->applyCanvasColors(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;IZ)V

    .line 312
    invoke-static {p1, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->clearTopInsetsOnHierarchy(Landroid/view/View;Landroid/view/View;Z)V

    .line 314
    instance-of p0, p1, Landroid/view/ViewGroup;

    if-eqz p0, :cond_2

    .line 315
    move-object p0, p1

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v1}, Lapp/patches/ui/DownloadsUiHelper;->syncDynamicTopChrome(Landroid/view/ViewGroup;Z)V

    .line 317
    :cond_2
    const-string p0, "24"

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 318
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 319
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 321
    :cond_3
    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyStateForDownloading(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p1, p0}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyHeaderBg(Landroid/view/View;Landroid/content/Context;)V

    .line 322
    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->applyOledSurface(Landroid/view/View;)V

    .line 323
    return-void
.end method

.method public static updateStoragePill(Ljava/lang/Object;Landroid/view/View;Ljava/lang/CharSequence;)V
    .locals 0

    .line 571
    if-nez p1, :cond_0

    .line 572
    return-void

    .line 574
    :cond_0
    invoke-static {p2}, Lapp/patches/ui/DownloadsUnifiedHelper;->onAvailSizeUpdated(Ljava/lang/CharSequence;)V

    invoke-static {p1, p2}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyAvailText(Landroid/view/View;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static findAppBarInGroup(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v3, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static disableRecyclerWobble(Landroid/view/View;)V
    .locals 3

    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    move-object v0, p0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/RecyclerView$j;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$j;)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getOverScrollMode()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    invoke-virtual {p0, v2}, Landroid/view/View;->setOverScrollMode(I)V

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->isVerticalScrollBarEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    :cond_3
    return-void
.end method

.method private static disableParentRecyclerWobble(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :cond_1
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    const-string v1, "recycler_view"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->disableRecyclerWobble(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method private static lockViewPagerSwipe(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "view_pager"

    const-string v1, "id"

    invoke-static {p0, v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v1, :cond_4

    move-object v1, v0

    check-cast v1, Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v1}, Landroidx/viewpager2/widget/ViewPager2;->isUserInputEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getOverScrollMode()I

    move-result v2

    const/4 p0, 0x2

    if-eq v2, p0, :cond_3

    invoke-virtual {v0, p0}, Landroid/view/View;->setOverScrollMode(I)V

    :cond_3
    invoke-virtual {v1}, Landroidx/viewpager2/widget/ViewPager2;->getChildCount()I

    move-result v0

    if-lez v0, :cond_4

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroidx/viewpager2/widget/ViewPager2;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getOverScrollMode()I

    move-result v1

    if-eq v1, p0, :cond_4

    invoke-virtual {v0, p0}, Landroid/view/View;->setOverScrollMode(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method public static syncDownloadsBlurAndPadding(Landroid/view/View;)V
    .locals 10

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-static {v1, v0}, Lapp/patches/ui/DownloadsUiHelper;->lockViewPagerSwipe(Landroid/content/Context;Landroid/view/View;)V

    const-string v2, "view_pager"

    const-string v3, "id"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_3
    move-object v2, v3

    :goto_0
    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v4

    const/16 v5, 0x2c

    invoke-static {v1, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    add-int/2addr v5, v4

    const-string v6, "24"

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    const/16 v8, 0xc

    invoke-static {v1, v8}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    if-eqz v5, :cond_5

    iget v9, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v9, v8, :cond_5

    iput v8, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v6, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    const-string v5, "miku_dl_sticky_host"

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_8

    const-string v6, "miku_dl_sticky_box"

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    const-string v8, "miku_dl_sticky_manage"

    invoke-virtual {v5, v8}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v5

    invoke-static {v3, v1}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v3

    invoke-static {v3}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v3

    if-eqz v6, :cond_7

    if-eqz v3, :cond_6

    const/16 v3, 0x3a

    goto :goto_1

    :cond_6
    const/16 v3, 0x10

    :goto_1
    invoke-static {v1, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v8, 0x10

    invoke-static {v1, v8}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v6, v3, v4, v8, v7}, Landroid/view/View;->setPadding(IIII)V

    :cond_7
    if-eqz v5, :cond_8

    const v3, 0x5f4d4c42

    invoke-virtual {v5, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_8

    new-instance v6, Lapp/patches/ui/DownloadsUiHelper$15;

    invoke-direct {v6, v0}, Lapp/patches/ui/DownloadsUiHelper$15;-><init>(Landroid/view/View;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v3, v6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_8
    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyHeaderBg(Landroid/view/View;Landroid/content/Context;)V

    if-eqz v2, :cond_9

    const/16 v3, 0x3e

    invoke-static {v1, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    add-int/2addr v3, v4

    invoke-static {v2, v1}, Lapp/patches/ui/DownloadsUnifiedHelper;->computeDockOcclusionPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x2

    invoke-static {v1, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    add-int/2addr v4, v1

    invoke-static {v2, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyViewportPadding(Landroid/view/View;II)V

    :cond_9
    const-string v1, "miku_dl_rv_target"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_a

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncUnifiedRecyclerBounds(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_a
    return-void
.end method

.method private static unused_syncDownloadsBlurAndPadding(Landroid/view/View;)V
    .locals 14

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result v2

    if-eqz v2, :cond_miku_sync_blur_go

    const-string v2, "miku_dl_rv_target"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_miku_sync_blur_go

    const v3, 0x5f4d4c42

    invoke-virtual {v2, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_miku_sync_blur_go

    return-void

    :cond_miku_sync_blur_go
    const-string v7, "id"

    const-string v2, "cl_root"

    invoke-static {v1, v2, v7}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_4

    return-void

    :cond_4
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2}, Lapp/patches/ui/DownloadsUiHelper;->findAppBarInGroup(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_5

    return-void

    :cond_5
    const-string v5, "view_pager"

    invoke-static {v1, v5, v7}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_7

    return-void

    :cond_7
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    if-nez v6, :cond_8

    return-void

    :cond_8
    invoke-static {v1, v0}, Lapp/patches/ui/DownloadsUiHelper;->lockViewPagerSwipe(Landroid/content/Context;Landroid/view/View;)V

    const/4 v8, 0x0

    const/4 v12, 0x0

    const-string v9, "flDownloadingContainer"

    invoke-static {v1, v9, v7}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-eqz v9, :cond_9

    invoke-virtual {v0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    if-eqz v12, :cond_9

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-nez v9, :cond_9

    const/4 v8, 0x1

    :cond_9
    const/4 v9, 0x0

    invoke-static {v9, v1}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v9

    invoke-static {v9}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v9

    invoke-static {v3, v1, v9}, Lapp/patches/ui/DownloadsUiHelper;->applyAppBarTopPadding(Landroid/view/View;Landroid/content/Context;Z)V

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v10

    if-gtz v10, :cond_a

    invoke-static {v3, v1}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v10

    :cond_a
    const-string v11, "tv_available_size"

    invoke-static {v1, v11, v7}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    const/4 v4, 0x0

    const/4 v11, 0x0

    if-eqz v7, :cond_b

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_b

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v13, v7, Landroid/view/View;

    if-eqz v13, :cond_b

    move-object v4, v7

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v11

    :cond_b
    if-gtz v11, :cond_d

    const/16 v7, 0x2c

    invoke-static {v1, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v11

    :cond_d
    add-int/2addr v10, v11

    const-string v7, "52"

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_blur_synced

    const/4 v11, 0x0

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v13

    if-eqz v13, :cond_blur_vis_ok

    invoke-virtual {v7, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_blur_vis_ok
    const/16 v11, 0x1c

    invoke-static {v1, v11}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v11

    add-int/2addr v11, v10

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    if-eqz v13, :cond_blur_lp_ok

    iget v5, v13, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v5, v11, :cond_blur_lp_ok

    iput v11, v13, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v7, v13}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_blur_lp_ok
    invoke-virtual {v7}, Landroid/view/View;->invalidate()V

    :cond_blur_synced
    invoke-static/range {v0 .. v4}, Lapp/patches/ui/DownloadsUiHelper;->setupStickyHeaderOverlay(Landroid/view/View;Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyHeaderBg(Landroid/view/View;Landroid/content/Context;)V

    if-nez v8, :cond_11

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    instance-of v11, v7, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;

    if-eqz v11, :cond_10

    move-object v11, v7

    check-cast v11, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;

    invoke-virtual {v11}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;->f()Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;

    move-result-object v13

    if-eqz v13, :cond_10

    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;->o(Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_10
    const/16 v7, 0x30

    invoke-static {v1, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v11

    add-int/2addr v11, v10

    goto :goto_1

    :cond_11
    instance-of v7, v3, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v7, :cond_miku_ab_beh_done

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    instance-of v11, v7, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;

    if-eqz v11, :cond_miku_ab_beh_done

    move-object v11, v7

    check-cast v11, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;

    invoke-virtual {v11}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;->f()Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;

    move-result-object v13

    instance-of v13, v13, Lapp/patches/ui/DownloadsAppBarBehavior;

    if-nez v13, :cond_miku_ab_beh_done

    new-instance v13, Lapp/patches/ui/DownloadsAppBarBehavior;

    invoke-direct {v13}, Lapp/patches/ui/DownloadsAppBarBehavior;-><init>()V

    invoke-virtual {v11, v13}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;->o(Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_miku_ab_beh_done
    invoke-static {v0, v2, v12, v9, v10}, Lapp/patches/ui/DownloadsUiHelper;->syncDownloadingContainerBounds(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;ZI)V

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    instance-of v11, v7, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;

    if-eqz v11, :cond_13

    move-object v11, v7

    check-cast v11, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;

    invoke-virtual {v11}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;->f()Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;

    move-result-object v13

    const/16 v5, 0x1c

    invoke-static {v1, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    add-int/2addr v5, v10

    instance-of v2, v13, Lapp/patches/ui/FullBleedScrollingBehavior;

    if-eqz v2, :cond_miku_new_fb_beh

    check-cast v13, Lapp/patches/ui/FullBleedScrollingBehavior;

    invoke-virtual {v13, v5}, Lapp/patches/ui/FullBleedScrollingBehavior;->setOverlayPx(I)V

    goto :goto_miku_fb_ok

    :cond_miku_new_fb_beh
    new-instance v13, Lapp/patches/ui/FullBleedScrollingBehavior;

    invoke-direct {v13, v5}, Lapp/patches/ui/FullBleedScrollingBehavior;-><init>(I)V

    invoke-virtual {v11, v13}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$f;->o(Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_miku_fb_ok
    :cond_13
    const/16 v7, 0x30

    invoke-static {v1, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v11

    add-int/2addr v11, v10

    :goto_1
    const-string v7, "miku_dl_rv_target"

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v9, :cond_16

    const/16 v7, 0xc

    goto :goto_2

    :cond_16
    const/16 v7, 0x4a

    :goto_2
    invoke-static {v1, v7}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v6, v11, v12}, Lapp/patches/ui/DownloadsUiHelper;->syncEmptyViewportPadding(Landroid/view/View;II)V

    if-nez v0, :cond_14

    return-void

    :cond_14
    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->disableRecyclerWobble(Landroid/view/View;)V

    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_miku_rv_unclip_done

    move-object v1, v0

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v7, v5, Landroid/view/ViewGroup;

    if-eqz v7, :cond_miku_p1_done

    move-object v7, v5

    check-cast v7, Landroid/view/ViewGroup;

    invoke-virtual {v7, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v7, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-interface {v5}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v7, v5, Landroid/view/ViewGroup;

    if-eqz v7, :cond_miku_p1_done

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    :cond_miku_p1_done
    instance-of v5, v3, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v5, :cond_miku_no_ab_diag

    check-cast v3, Lcom/google/android/material/appbar/AppBarLayout;

    goto :goto_miku_ab_diag

    :cond_miku_no_ab_diag
    const/4 v3, 0x0

    :goto_miku_ab_diag
    const/4 v2, 0x1

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v5, v5}, Lapp/patches/ui/DownloadsPerfHelper;->attachFlingDiagnostics(Landroidx/recyclerview/widget/RecyclerView;ZLcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;)V

    :cond_miku_rv_unclip_done
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    if-ne v7, v11, :cond_17

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    if-eq v7, v12, :cond_18

    :cond_17
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v11, v1, v12}, Landroid/view/View;->setPadding(IIII)V

    :cond_18
    return-void
.end method

.method private static setupStickyHeaderOverlay(Landroid/view/View;Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V
    .locals 12

    if-eqz p0, :cond_ret

    if-eqz p1, :cond_ret

    if-eqz p3, :cond_ret

    if-nez p4, :cond_have_args

    :cond_ret
    return-void

    :cond_have_args
    const-string v0, "miku_dl_sticky_host"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_have_host

    return-void

    :cond_have_host
    const-string v1, "miku_dl_sticky_box"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    const-string v2, "miku_dl_sticky_downloading"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    const-string v2, "miku_dl_sticky_downloads"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v7

    const-string v2, "miku_dl_sticky_manage"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v8

    if-eqz v6, :cond_ret

    if-nez v7, :cond_have_rows

    return-void

    :cond_have_rows
    const/4 v2, 0x0

    invoke-static {v2, p1}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v1, :cond_box_pad_done

    if-eqz v2, :cond_panel_false

    const/16 v3, 0x3a

    invoke-static {p1, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    goto :goto_got_box_pad

    :cond_panel_false
    const/16 v3, 0x10

    invoke-static {p1, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    :goto_got_box_pad
    invoke-virtual {p3}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    const/16 v5, 0x10

    invoke-static {p1, v5}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v9, 0x0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v10

    if-ne v10, v3, :cond_set_box_pad

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v10

    if-ne v10, v4, :cond_set_box_pad

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v10

    if-eq v10, v9, :cond_box_pad_done

    :cond_set_box_pad
    invoke-virtual {v1, v3, v4, v5, v9}, Landroid/view/View;->setPadding(IIII)V

    :cond_box_pad_done
    if-eqz v8, :cond_manage_click_done

    const v1, 0x5f4d4c42

    invoke-virtual {v8, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_manage_click_done

    new-instance v3, Lapp/patches/ui/DownloadsUiHelper$15;

    invoke-direct {v3, p0}, Lapp/patches/ui/DownloadsUiHelper$15;-><init>(Landroid/view/View;)V

    invoke-virtual {v8, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8, v1, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_manage_click_done
    instance-of v1, p3, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v1, :cond_ret

    move-object v3, p3

    check-cast v3, Lcom/google/android/material/appbar/AppBarLayout;

    const v1, 0x5f4d4c41

    invoke-virtual {v3, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lapp/patches/ui/DownloadsUiHelper$14;

    if-nez v5, :cond_have_listener

    const/4 v4, 0x0

    const-string v5, "flDownloadingContainer"

    const-string v9, "id"

    invoke-static {p1, v5, v9}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_got_fl

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    :cond_got_fl
    const/16 v2, 0x2c

    invoke-static {p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    const/16 v2, 0x8

    invoke-static {p1, v2}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    int-to-float v10, p1

    new-instance v11, Lapp/patches/ui/DownloadsUiHelper$14;

    move-object v2, v11

    move-object/from16 v5, p4

    invoke-direct/range {v2 .. v10}, Lapp/patches/ui/DownloadsUiHelper$14;-><init>(Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;IF)V

    invoke-virtual {v3, v11}, Lcom/google/android/material/appbar/AppBarLayout;->addOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$g;)V

    invoke-virtual {v3, v1, v11}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move-object v4, v11

    :cond_have_listener
    check-cast v4, Lapp/patches/ui/DownloadsUiHelper$14;

    invoke-virtual {v4}, Lapp/patches/ui/DownloadsUiHelper$14;->sync()V

    return-void
.end method

.method public static syncStickyHeaderBg(Landroid/view/View;Landroid/content/Context;)V
    .locals 7

    if-eqz p0, :cond_ret

    if-nez p1, :cond_have_args

    :cond_ret
    return-void

    :cond_have_args
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_have_scope

    move-object v0, p0

    :cond_have_scope
    const-string v1, "miku_dl_sticky_host"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_have_host

    return-void

    :cond_have_host
    const-string v2, "24"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_use_solid_bg

    const-string v2, "miku_dl_sticky_box"

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_clear_feather

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_clear_feather
    const-string v2, "miku_dl_sticky_feather"

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_blur_bg_done

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_blur_bg_done
    return-void

    :cond_use_solid_bg
    move-object v0, v1

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->resolveCanvasBg(Landroid/content/Context;)I

    move-result p1

    const v1, 0x5f4d4c40

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_apply_bg

    return-void

    :cond_apply_bg
    const-string v2, "miku_dl_sticky_box"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_feather

    invoke-virtual {v2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_feather
    const-string v2, "miku_dl_sticky_feather"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_save_tag

    const v4, 0xffffff

    and-int/2addr v4, p1

    const/4 v5, 0x2

    new-array v5, v5, [I

    const/4 v6, 0x0

    aput p1, v5, v6

    const/4 p1, 0x1

    aput v4, v5, p1

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {p1, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_save_tag
    invoke-virtual {v0, v1, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method private static syncStickyAvailText(Landroid/view/View;Ljava/lang/CharSequence;)V
    .locals 2

    if-eqz p0, :cond_ret

    if-nez p1, :cond_have_args

    :cond_ret
    return-void

    :cond_have_args
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_have_scope

    move-object v0, p0

    :cond_have_scope
    const-string p0, "miku_dl_sticky_avail"

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_ret

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_set

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ret

    :cond_set
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static syncStickyFromInlineView(Landroid/view/View;)V
    .locals 6

    if-nez p0, :cond_have_view

    return-void

    :cond_have_view
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_have_scope

    return-void

    :cond_have_scope
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_have_ctx

    return-void

    :cond_have_ctx
    const-string v2, "miku_dl_sticky_host"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_have_host

    return-void

    :cond_have_host
    const-string v3, "miku_dl_count_badge"

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    const-string v4, "miku_dl_sticky_badge"

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    instance-of v5, v3, Landroid/widget/TextView;

    if-eqz v5, :cond_skip_badge

    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_skip_badge

    check-cast v3, Landroid/widget/TextView;

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_skip_badge
    const-string v3, "tv_available_size"

    const-string v4, "id"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_skip_avail

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_skip_avail

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_skip_avail

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_skip_avail

    invoke-static {v0, v3}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyAvailText(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_skip_avail
    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->isHindi()Z

    move-result v3

    if-eqz v3, :cond_skip_hindi

    const-string v3, "miku_dl_sticky_dls_title"

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_skip_hindi

    check-cast v3, Landroid/widget/TextView;

    const-string v4, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_skip_hindi
    const-string v3, "cl_root"

    const-string v4, "id"

    invoke-static {v1, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_done

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_done

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Lapp/patches/ui/DownloadsUiHelper;->findAppBarInGroup(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_done

    const v1, 0x5f4d4c41

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lapp/patches/ui/DownloadsUiHelper$14;

    if-eqz v1, :cond_done

    check-cast v0, Lapp/patches/ui/DownloadsUiHelper$14;

    invoke-virtual {v0}, Lapp/patches/ui/DownloadsUiHelper$14;->sync()V

    :cond_done
    return-void
.end method

.method public static getNavBarBottomPx(Landroid/view/View;Landroid/content/Context;)I
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz p0, :cond_0

    return p0

    :catchall_0
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "dimen"

    const-string v1, "android"

    const-string v2, "navigation_bar_height"

    invoke-virtual {p0, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static syncDownloadingContainerBounds(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;ZI)V
    .locals 6

    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    if-nez p2, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    if-lez v1, :cond_a

    if-gtz v2, :cond_2

    goto/16 :goto_4

    :cond_2
    sub-int/2addr v1, p4

    const/16 v3, 0x78

    invoke-static {v0, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    if-gt v1, v3, :cond_4

    return-void

    :cond_4
    const-string v3, "recycler_view"

    const-string v5, "id"

    invoke-static {v0, v3, v5}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    instance-of v5, v3, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v5, :cond_7

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-static {v3}, Lapp/patches/ui/DownloadsUiHelper;->disableRecyclerWobble(Landroid/view/View;)V

    invoke-static {v3, v4, v4, v4, v4}, Lapp/patches/ui/DownloadsPerfHelper;->attachFlingDiagnostics(Landroidx/recyclerview/widget/RecyclerView;ZLcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;)V

    const/16 p4, 0x30

    invoke-static {v0, p4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p4

    const/4 p1, 0x0

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    if-ne v5, p1, :cond_set_dl_pad

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    if-eq v5, p4, :cond_7

    :cond_set_dl_pad
    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v3, v5, p4, v4, p1}, Landroid/view/View;->setPadding(IIII)V

    :cond_7
    const/4 v1, -0x2
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_a

    iget p1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p1, v1, :cond_a

    iput v1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    :goto_4
    return-void
.end method

.method private static syncEmptyViewportPadding(Landroid/view/View;II)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "sv_empty_root"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const-string v3, "fl_empty_root"

    invoke-static {v0, v3, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v1, v0, p1, p2}, Lapp/patches/ui/DownloadsUiHelper;->applyEmptyViewportPaddingRec(Landroid/view/View;IIII)V

    return-void
.end method

.method private static applyEmptyViewportPaddingRec(Landroid/view/View;IIII)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p1, :cond_2

    instance-of v0, p0, Landroidx/core/widget/NestedScrollView;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Landroidx/core/widget/NestedScrollView;

    invoke-virtual {v0}, Landroidx/core/widget/NestedScrollView;->isFillViewport()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    invoke-virtual {v0, v2}, Landroidx/core/widget/NestedScrollView;->setFillViewport(Z)V

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    if-ne v1, p3, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    if-eq v1, p4, :cond_2

    goto :goto_0

    :cond_3
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-virtual {v0, v1, p3, v2, p4}, Landroid/view/View;->setPadding(IIII)V

    :cond_2
    if-eqz p2, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p2, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_5

    move-object v1, v0

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/4 v3, -0x1

    const/4 v4, -0x2

    if-ne v2, v3, :cond_4

    iget v2, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-ne v2, v4, :cond_4

    iget v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_5

    :cond_4
    const/4 v2, -0x1

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_6

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1, p2, p3, p4}, Lapp/patches/ui/DownloadsUiHelper;->applyEmptyViewportPaddingRec(Landroid/view/View;IIII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    return-void
.end method
