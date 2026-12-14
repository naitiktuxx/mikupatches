.class public final Lapp/patches/ui/PlayerGestureGuardHelper;
.super Ljava/lang/Object;
.source "PlayerGestureGuardHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;
    }
.end annotation


# static fields
.field private static final BOTTOM_BAR_EXTRA_PAD_DP:F = 14.0f

.field private static final BOTTOM_BAR_VIEW_NAMES:[Ljava/lang/String;

.field private static final MIN_BOTTOM_SYSTEM_DP:F = 32.0f

.field private static final MIN_SIDE_EDGE_DP:F = 30.0f

.field private static final MIN_TOP_SYSTEM_DP:F = 52.0f

.field public static final RESULT_BLOCK:I = 0x0

.field public static final RESULT_SEEK:I = 0x1

.field public static final RESULT_VERTICAL:I = 0x2

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;",
            ">;"
        }
    .end annotation
.end field

.field private static final TOP_BAR_EXTRA_PAD_DP:F = 12.0f

.field private static final TOP_BAR_VIEW_NAMES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 30
    const-string v6, "tvRotate"

    const-string v7, "iv_lock"

    const-string v0, "layout_top_tool_bar"

    const-string v1, "iv_back"

    const-string v2, "vd_land_iv_back"

    const-string v3, "vd_title"

    const-string v4, "tvSubtitleSetting"

    const-string v5, "tvFeedback"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerGestureGuardHelper;->TOP_BAR_VIEW_NAMES:[Ljava/lang/String;

    .line 41
    const-string v9, "tvPlaySpeed"

    const-string v10, "ll_play_scale"

    const-string v1, "cl_bottom_control"

    const-string v2, "vd_land_bottom_controller"

    const-string v3, "seek_bar_land"

    const-string v4, "vd_seekbar"

    const-string v5, "ll_middle_bottom_controller"

    const-string v6, "tvPlayNext"

    const-string v7, "tv_language"

    const-string v8, "tv_play_speed"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/PlayerGestureGuardHelper;->BOTTOM_BAR_VIEW_NAMES:[Ljava/lang/String;

    .line 54
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    return-void
.end method

.method private static dp(Landroid/content/Context;F)F
    .locals 1

    .line 433
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 434
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1

    .line 436
    :cond_0
    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    return p1
.end method

.method public static evaluateScroll(Ljava/lang/Object;Landroid/view/MotionEvent;Landroid/view/MotionEvent;FFZZZ)I
    .locals 8

    .line 123
    const/4 p3, 0x0

    if-eqz p0, :cond_e

    if-eqz p1, :cond_e

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 126
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PlayerV2FixesHelper;->isVerticalGestureHostLandscape(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_1

    .line 127
    return p3

    .line 131
    :cond_1
    sget-object p4, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    monitor-enter p4

    .line 132
    :try_start_0
    sget-object v0, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;

    .line 133
    monitor-exit p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 134
    const/4 p4, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_4

    .line 135
    invoke-static {p0}, Lapp/patches/ui/PlayerGestureGuardHelper;->resolveHostView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 136
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    .line 137
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    .line 138
    if-eqz v0, :cond_2

    cmpl-float v5, v3, v1

    if-nez v5, :cond_2

    cmpl-float v5, v4, v1

    if-nez v5, :cond_2

    .line 139
    new-array v3, p4, [I

    .line 140
    invoke-virtual {v0, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 141
    aget v4, v3, p3

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    add-float/2addr v4, v5

    .line 142
    aget v3, v3, v2

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    add-float/2addr v3, v5

    move v7, v4

    move v4, v3

    move v3, v7

    .line 144
    :cond_2
    new-instance v5, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;-><init>(Lapp/patches/ui/PlayerGestureGuardHelper$1;)V

    .line 145
    if-eqz v0, :cond_3

    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_3
    iput-object v6, v5, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->hostViewRef:Ljava/lang/ref/WeakReference;

    .line 146
    iput v3, v5, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->downRawX:F

    .line 147
    iput v4, v5, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->downRawY:F

    .line 148
    invoke-static {v0, v3, v4}, Lapp/patches/ui/PlayerGestureGuardHelper;->isDownInDeadZone(Landroid/view/View;FF)Z

    move-result v0

    iput-boolean v0, v5, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->blocked:Z

    .line 149
    iput-boolean p3, v5, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->slopPassed:Z

    .line 150
    sget-object v3, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v3

    .line 151
    :try_start_1
    sget-object v0, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, v5}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    monitor-exit v3

    .line 153
    move-object v0, v5

    goto :goto_0

    .line 152
    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 156
    :cond_4
    :goto_0
    iget-boolean v3, v0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->blocked:Z

    if-eqz v3, :cond_5

    .line 157
    return p3

    .line 159
    :cond_5
    if-eqz p5, :cond_6

    .line 160
    return v2

    .line 162
    :cond_6
    if-nez p6, :cond_d

    if-eqz p7, :cond_7

    goto :goto_2

    .line 168
    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p5

    .line 169
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p6

    .line 170
    cmpl-float p7, p5, v1

    if-nez p7, :cond_8

    cmpl-float p7, p6, v1

    if-nez p7, :cond_8

    .line 171
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p6

    sub-float/2addr p5, p6

    .line 172
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr p2, p1

    goto :goto_1

    .line 174
    :cond_8
    iget p1, v0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->downRawX:F

    sub-float/2addr p5, p1

    .line 175
    iget p1, v0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->downRawY:F

    sub-float p2, p6, p1

    .line 178
    :goto_1
    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 179
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 180
    invoke-static {p0, v0}, Lapp/patches/ui/PlayerGestureGuardHelper;->getScaledTouchSlop(Ljava/lang/Object;Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;)I

    move-result p0

    .line 182
    int-to-float p0, p0

    cmpg-float p5, p1, p0

    if-gez p5, :cond_9

    cmpg-float p6, p2, p0

    if-gez p6, :cond_9

    .line 183
    return p3

    .line 185
    :cond_9
    cmpl-float p1, p1, p2

    if-lez p1, :cond_b

    .line 186
    if-gez p5, :cond_a

    .line 187
    return p3

    .line 189
    :cond_a
    iput-boolean v2, v0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->slopPassed:Z

    .line 190
    return v2

    .line 192
    :cond_b
    cmpg-float p0, p2, p0

    if-gez p0, :cond_c

    .line 193
    return p3

    .line 195
    :cond_c
    iput-boolean v2, v0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->slopPassed:Z

    .line 196
    return p4

    .line 163
    :cond_d
    :goto_2
    return p4

    .line 133
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit p4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 124
    :cond_e
    :goto_3
    return p3
.end method

.method private static findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 386
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    .line 389
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 390
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 393
    :cond_1
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, p1, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 394
    if-nez p1, :cond_2

    .line 395
    return-object v0

    .line 397
    :cond_2
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 391
    :cond_3
    :goto_0
    return-object v0

    .line 387
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static findPlayerContainer(Landroid/view/View;Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 359
    nop

    .line 360
    const/4 v0, 0x0

    move-object v1, p0

    :goto_0
    const/4 v2, 0x4

    if-ge v0, v2, :cond_3

    if-eqz v1, :cond_3

    .line 362
    :try_start_0
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v2

    .line 363
    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 364
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v2

    .line 365
    const-string v3, "clPlayer"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "land_root"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "middle_root"

    .line 366
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 367
    :cond_0
    return-object v1

    .line 371
    :cond_1
    goto :goto_1

    .line 370
    :catchall_0
    move-exception v2

    .line 372
    :goto_1
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 373
    instance-of v2, v1, Landroid/view/View;

    if-nez v2, :cond_2

    .line 374
    goto :goto_2

    .line 376
    :cond_2
    check-cast v1, Landroid/view/View;

    .line 360
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 378
    :cond_3
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 379
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_4

    .line 380
    check-cast p0, Landroid/view/View;

    return-object p0

    .line 382
    :cond_4
    return-object p1
.end method

.method private static getScaledTouchSlop(Ljava/lang/Object;Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;)I
    .locals 1

    .line 200
    nop

    .line 201
    if-eqz p1, :cond_0

    iget-object v0, p1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->hostViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 202
    iget-object p1, p1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->hostViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 203
    if-eqz p1, :cond_0

    .line 204
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    .line 207
    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    .line 208
    invoke-static {p0}, Lapp/patches/ui/PlayerGestureGuardHelper;->resolveHostView(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 209
    if-eqz v0, :cond_1

    .line 210
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 213
    :cond_1
    if-nez p1, :cond_2

    .line 214
    invoke-static {p0}, Lapp/patches/ui/PlayerGestureGuardHelper;->resolveHostContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p1

    .line 216
    :cond_2
    if-eqz p1, :cond_4

    .line 218
    :try_start_0
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 219
    if-lez p0, :cond_3

    .line 220
    return p0

    .line 223
    :cond_3
    goto :goto_1

    .line 222
    :catchall_0
    move-exception p0

    .line 225
    :cond_4
    :goto_1
    const/16 p0, 0x18

    return p0
.end method

.method public static isBlocked(Ljava/lang/Object;)Z
    .locals 3

    .line 105
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 106
    return v0

    .line 108
    :cond_0
    sget-object v1, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v1

    .line 109
    :try_start_0
    sget-object v2, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;

    .line 110
    if-eqz p0, :cond_1

    iget-boolean p0, p0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->blocked:Z

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    monitor-exit v1

    return v0

    .line 111
    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static isDownInDeadZone(Landroid/view/View;FF)Z
    .locals 17

    .line 229
    move-object/from16 v1, p0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 230
    return v2

    .line 232
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 233
    if-nez v3, :cond_1

    .line 234
    return v2

    .line 237
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 238
    if-nez v0, :cond_2

    .line 239
    move-object v4, v1

    goto :goto_0

    .line 238
    :cond_2
    move-object v4, v0

    .line 242
    :goto_0
    const/4 v5, 0x2

    new-array v6, v5, [I

    .line 243
    invoke-virtual {v4, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 244
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 245
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v7

    .line 246
    const/4 v8, 0x1

    if-lez v0, :cond_3

    if-gtz v7, :cond_4

    .line 247
    :cond_3
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    .line 248
    if-eqz v9, :cond_4

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    if-eqz v10, :cond_4

    .line 249
    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 250
    iget v7, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 251
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 252
    aput v2, v6, v2

    .line 253
    aput v2, v6, v8

    move v9, v0

    goto :goto_1

    .line 256
    :cond_4
    move v9, v7

    move v7, v0

    :goto_1
    if-lez v7, :cond_12

    if-gtz v9, :cond_5

    move/from16 v16, v2

    goto/16 :goto_d

    .line 260
    :cond_5
    aget v0, v6, v2

    int-to-float v0, v0

    sub-float v10, p1, v0

    .line 261
    aget v0, v6, v8

    int-to-float v0, v0

    sub-float v11, p2, v0

    .line 263
    nop

    .line 264
    nop

    .line 265
    nop

    .line 266
    nop

    .line 269
    nop

    .line 270
    :try_start_0
    invoke-virtual {v1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 271
    if-nez v0, :cond_6

    if-eq v4, v1, :cond_6

    .line 272
    :try_start_1
    invoke-virtual {v4}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 300
    :catchall_0
    move-exception v0

    move v14, v2

    move v15, v14

    move/from16 v16, v15

    goto/16 :goto_8

    .line 274
    :cond_6
    :goto_2
    if-eqz v0, :cond_9

    .line 275
    :try_start_2
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x1e

    if-lt v12, v13, :cond_7

    .line 276
    nop

    .line 277
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v12

    .line 278
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v13

    or-int/2addr v12, v13

    .line 279
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v13

    or-int/2addr v12, v13

    .line 276
    invoke-virtual {v0, v12}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v12

    .line 280
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemGestures()I

    move-result v13

    invoke-virtual {v0, v13}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v13

    .line 281
    invoke-static {}, Landroid/view/WindowInsets$Type;->mandatorySystemGestures()I

    move-result v14

    invoke-virtual {v0, v14}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 282
    iget v14, v12, Landroid/graphics/Insets;->top:I

    iget v15, v13, Landroid/graphics/Insets;->top:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    move/from16 v16, v2

    :try_start_3
    iget v2, v0, Landroid/graphics/Insets;->top:I

    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(II)I

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    .line 283
    :try_start_4
    iget v14, v12, Landroid/graphics/Insets;->bottom:I

    iget v15, v13, Landroid/graphics/Insets;->bottom:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-static {v15, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    .line 284
    :try_start_5
    iget v0, v12, Landroid/graphics/Insets;->left:I

    iget v15, v13, Landroid/graphics/Insets;->left:I

    invoke-static {v0, v15}, Ljava/lang/Math;->max(II)I

    move-result v15
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 285
    :try_start_6
    iget v0, v12, Landroid/graphics/Insets;->right:I

    iget v12, v13, Landroid/graphics/Insets;->right:I

    invoke-static {v0, v12}, Ljava/lang/Math;->max(II)I

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 286
    goto/16 :goto_5

    :cond_7
    move/from16 v16, v2

    :try_start_7
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1d

    if-lt v2, v12, :cond_8

    .line 287
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v2

    .line 288
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v12

    iget v13, v2, Landroid/graphics/Insets;->top:I

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 289
    :try_start_8
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v13

    iget v14, v2, Landroid/graphics/Insets;->bottom:I

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 290
    :try_start_9
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v13

    iget v15, v2, Landroid/graphics/Insets;->left:I

    invoke-static {v13, v15}, Ljava/lang/Math;->max(II)I

    move-result v15
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 291
    :try_start_a
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v0

    iget v2, v2, Landroid/graphics/Insets;->right:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 292
    move v2, v12

    goto :goto_5

    .line 300
    :catchall_1
    move-exception v0

    move v2, v12

    goto :goto_8

    :catchall_2
    move-exception v0

    move v2, v12

    goto :goto_3

    :catchall_3
    move-exception v0

    move v2, v12

    goto :goto_4

    .line 293
    :cond_8
    :try_start_b
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 294
    :try_start_c
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v14
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 295
    :try_start_d
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v15
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 296
    :try_start_e
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    goto :goto_5

    .line 300
    :catchall_4
    move-exception v0

    goto :goto_8

    :catchall_5
    move-exception v0

    :goto_3
    move/from16 v15, v16

    goto :goto_8

    :catchall_6
    move-exception v0

    :goto_4
    move/from16 v14, v16

    goto :goto_7

    :catchall_7
    move-exception v0

    move/from16 v2, v16

    goto :goto_6

    .line 274
    :cond_9
    move/from16 v16, v2

    .line 301
    move/from16 v0, v16

    move v2, v0

    move v14, v2

    move v15, v14

    :goto_5
    goto :goto_9

    .line 300
    :catchall_8
    move-exception v0

    move/from16 v16, v2

    :goto_6
    move v14, v2

    :goto_7
    move v15, v14

    :goto_8
    move/from16 v0, v16

    .line 303
    :goto_9
    int-to-float v2, v2

    const/high16 v12, 0x42500000    # 52.0f

    invoke-static {v3, v12}, Lapp/patches/ui/PlayerGestureGuardHelper;->dp(Landroid/content/Context;F)F

    move-result v12

    invoke-static {v2, v12}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 304
    int-to-float v12, v14

    const/high16 v13, 0x42000000    # 32.0f

    invoke-static {v3, v13}, Lapp/patches/ui/PlayerGestureGuardHelper;->dp(Landroid/content/Context;F)F

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 305
    int-to-float v13, v15

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-static {v3, v14}, Lapp/patches/ui/PlayerGestureGuardHelper;->dp(Landroid/content/Context;F)F

    move-result v15

    invoke-static {v13, v15}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 306
    int-to-float v0, v0

    invoke-static {v3, v14}, Lapp/patches/ui/PlayerGestureGuardHelper;->dp(Landroid/content/Context;F)F

    move-result v14

    invoke-static {v0, v14}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 308
    cmpg-float v2, v11, v2

    if-ltz v2, :cond_11

    int-to-float v2, v9

    sub-float v9, v2, v12

    cmpl-float v9, v11, v9

    if-gtz v9, :cond_11

    cmpg-float v9, v10, v13

    if-ltz v9, :cond_11

    int-to-float v7, v7

    sub-float/2addr v7, v0

    cmpl-float v0, v10, v7

    if-lez v0, :cond_a

    goto/16 :goto_c

    .line 313
    :cond_a
    invoke-static {v1, v4}, Lapp/patches/ui/PlayerGestureGuardHelper;->findPlayerContainer(Landroid/view/View;Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 314
    new-array v1, v5, [I

    .line 316
    nop

    .line 317
    aget v4, v6, v8

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v2

    float-to-int v5, v5

    add-int/2addr v4, v5

    .line 318
    const/high16 v5, -0x80000000

    move v9, v5

    move/from16 v7, v16

    :goto_a
    sget-object v10, Lapp/patches/ui/PlayerGestureGuardHelper;->TOP_BAR_VIEW_NAMES:[Ljava/lang/String;

    array-length v10, v10

    const v11, 0x3d4ccccd    # 0.05f

    if-ge v7, v10, :cond_c

    .line 319
    sget-object v10, Lapp/patches/ui/PlayerGestureGuardHelper;->TOP_BAR_VIEW_NAMES:[Ljava/lang/String;

    aget-object v10, v10, v7

    invoke-static {v0, v10}, Lapp/patches/ui/PlayerGestureGuardHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    .line 320
    if-eqz v10, :cond_b

    invoke-virtual {v10}, Landroid/view/View;->isShown()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-virtual {v10}, Landroid/view/View;->getAlpha()F

    move-result v12

    cmpl-float v11, v12, v11

    if-lez v11, :cond_b

    .line 321
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v11

    if-lez v11, :cond_b

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v11

    if-lez v11, :cond_b

    .line 322
    invoke-virtual {v10, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 323
    aget v11, v1, v8

    if-ge v11, v4, :cond_b

    .line 324
    aget v11, v1, v8

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v10

    add-int/2addr v11, v10

    .line 325
    if-le v11, v9, :cond_b

    .line 326
    move v9, v11

    .line 318
    :cond_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    .line 331
    :cond_c
    if-eq v9, v5, :cond_d

    .line 332
    int-to-float v4, v9

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v3, v5}, Lapp/patches/ui/PlayerGestureGuardHelper;->dp(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v4, v5

    cmpg-float v4, p2, v4

    if-gtz v4, :cond_d

    .line 333
    return v8

    .line 337
    :cond_d
    nop

    .line 338
    aget v4, v6, v8

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v5

    float-to-int v2, v2

    add-int/2addr v4, v2

    .line 339
    const v2, 0x7fffffff

    move v6, v2

    move/from16 v5, v16

    :goto_b
    sget-object v7, Lapp/patches/ui/PlayerGestureGuardHelper;->BOTTOM_BAR_VIEW_NAMES:[Ljava/lang/String;

    array-length v7, v7

    if-ge v5, v7, :cond_f

    .line 340
    sget-object v7, Lapp/patches/ui/PlayerGestureGuardHelper;->BOTTOM_BAR_VIEW_NAMES:[Ljava/lang/String;

    aget-object v7, v7, v5

    invoke-static {v0, v7}, Lapp/patches/ui/PlayerGestureGuardHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 341
    if-eqz v7, :cond_e

    invoke-virtual {v7}, Landroid/view/View;->isShown()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-virtual {v7}, Landroid/view/View;->getAlpha()F

    move-result v9

    cmpl-float v9, v9, v11

    if-lez v9, :cond_e

    .line 342
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v9

    if-lez v9, :cond_e

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v9

    if-lez v9, :cond_e

    .line 343
    invoke-virtual {v7, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 344
    aget v7, v1, v8

    if-lt v7, v4, :cond_e

    aget v7, v1, v8

    if-ge v7, v6, :cond_e

    .line 345
    aget v6, v1, v8

    .line 339
    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 349
    :cond_f
    if-eq v6, v2, :cond_10

    .line 350
    int-to-float v0, v6

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v3, v1}, Lapp/patches/ui/PlayerGestureGuardHelper;->dp(Landroid/content/Context;F)F

    move-result v1

    sub-float/2addr v0, v1

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_10

    .line 351
    return v8

    .line 355
    :cond_10
    return v16

    .line 310
    :cond_11
    :goto_c
    return v8

    .line 256
    :cond_12
    move/from16 v16, v2

    .line 257
    :goto_d
    return v16
.end method

.method public static onTouch(Ljava/lang/Object;Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 7

    .line 68
    if-eqz p0, :cond_8

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 71
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 72
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_4

    .line 73
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    .line 74
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    .line 75
    if-eqz p1, :cond_1

    const/4 v4, 0x0

    cmpl-float v5, v0, v4

    if-nez v5, :cond_1

    cmpl-float v4, v3, v4

    if-nez v4, :cond_1

    .line 76
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 77
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 78
    aget v3, v0, v2

    int-to-float v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    add-float/2addr v3, v4

    .line 79
    aget v0, v0, v1

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    add-float/2addr p2, v0

    move v0, v3

    move v3, p2

    .line 81
    :cond_1
    invoke-static {p1, v0, v3}, Lapp/patches/ui/PlayerGestureGuardHelper;->isDownInDeadZone(Landroid/view/View;FF)Z

    move-result p2

    .line 82
    sget-object v4, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v4

    .line 83
    :try_start_0
    sget-object v1, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;

    .line 84
    const/4 v5, 0x0

    if-nez v1, :cond_2

    .line 85
    new-instance v1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;

    invoke-direct {v1, v5}, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;-><init>(Lapp/patches/ui/PlayerGestureGuardHelper$1;)V

    .line 86
    sget-object v6, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v6, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    :cond_2
    if-eqz p1, :cond_3

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_3
    iput-object v5, v1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->hostViewRef:Ljava/lang/ref/WeakReference;

    .line 89
    iput v0, v1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->downRawX:F

    .line 90
    iput v3, v1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->downRawY:F

    .line 91
    iput-boolean p2, v1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->blocked:Z

    .line 92
    iput-boolean v2, v1, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->slopPassed:Z

    .line 93
    monitor-exit v4

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 94
    :cond_4
    if-eq v0, v1, :cond_6

    const/4 p1, 0x3

    if-ne v0, p1, :cond_5

    goto :goto_1

    :cond_5
    :goto_0
    goto :goto_2

    .line 95
    :cond_6
    :goto_1
    sget-object p1, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    monitor-enter p1

    .line 96
    :try_start_1
    sget-object p2, Lapp/patches/ui/PlayerGestureGuardHelper;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {p2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;

    .line 97
    if-eqz p0, :cond_7

    .line 98
    iput-boolean v2, p0, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;->slopPassed:Z

    .line 100
    :cond_7
    monitor-exit p1

    .line 102
    :goto_2
    return-void

    .line 100
    :catchall_1
    move-exception p0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    .line 69
    :cond_8
    :goto_3
    return-void
.end method

.method private static resolveHostContext(Ljava/lang/Object;)Landroid/content/Context;
    .locals 4

    .line 417
    const-string v0, "a"

    const-string v1, "b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 418
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    .line 420
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    aget-object v3, v0, v1

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 421
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 422
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 423
    instance-of v3, v2, Landroid/content/Context;

    if-eqz v3, :cond_0

    .line 424
    check-cast v2, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 427
    :cond_0
    goto :goto_1

    .line 426
    :catchall_0
    move-exception v2

    .line 418
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 429
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static resolveHostView(Ljava/lang/Object;)Landroid/view/View;
    .locals 4

    .line 401
    const-string v0, "j"

    const-string v1, "k"

    const-string v2, "b"

    const-string v3, "c"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 402
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    .line 404
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    aget-object v3, v0, v1

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 405
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 406
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 407
    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_0

    .line 408
    check-cast v2, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 411
    :cond_0
    goto :goto_1

    .line 410
    :catchall_0
    move-exception v2

    .line 402
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 413
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
