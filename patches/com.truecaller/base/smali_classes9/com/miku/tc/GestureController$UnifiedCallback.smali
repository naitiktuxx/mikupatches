.class final Lcom/miku/tc/GestureController$UnifiedCallback;
.super Ljava/lang/Object;
.source "GestureController.java"

# interfaces
.implements Landroid/view/Window$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/GestureController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UnifiedCallback"
.end annotation


# static fields
.field private static final MODE_NONE:I = 0x0

.field private static final MODE_OVERSCROLL:I = 0x1

.field private static final MODE_VERTICAL_SCROLL:I = 0x2


# instance fields
.field private accumRawPull:F

.field private activeList:Landroid/view/ViewGroup;

.field private activePointerId:I

.field private final activity:Landroid/app/Activity;

.field private dispatchingSynthetic:Z

.field private flingGen:I

.field private flingRunnable:Ljava/lang/Runnable;

.field private flingRv:Landroid/view/ViewGroup;

.field private inListZone:Z

.field private final kPull:F

.field private lastRawY:F

.field private final maxPullPx:F

.field private mode:I

.field private final orig:Landroid/view/Window$Callback;

.field private springAnim:Landroid/animation/ValueAnimator;

.field private startRawX:F

.field private startRawY:F

.field private syntheticDownTime:J

.field private final touchSlop:I

.field private vt:Landroid/view/VelocityTracker;


# direct methods
.method static bridge synthetic -$$Nest$fgetactivity(Lcom/miku/tc/GestureController$UnifiedCallback;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetflingGen(Lcom/miku/tc/GestureController$UnifiedCallback;)I
    .locals 0

    iget p0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingGen:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspringAnim(Lcom/miku/tc/GestureController$UnifiedCallback;)Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->springAnim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputspringAnim(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->springAnim:Landroid/animation/ValueAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartMomentumOvershoot(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;FF)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/miku/tc/GestureController$UnifiedCallback;->startMomentumOvershoot(Landroid/view/ViewGroup;FF)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopFlingWatch(Lcom/miku/tc/GestureController$UnifiedCallback;)V
    .locals 0

    invoke-direct {p0}, Lcom/miku/tc/GestureController$UnifiedCallback;->stopFlingWatch()V

    return-void
.end method

.method constructor <init>(Landroid/view/Window$Callback;Landroid/app/Activity;)V
    .locals 1

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    const/4 v0, 0x0

    iput v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    .line 97
    const/4 v0, -0x1

    iput v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    .line 111
    iput-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    .line 112
    iput-object p2, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    .line 113
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->touchSlop:I

    .line 114
    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 115
    const/16 v0, 0x12c

    invoke-static {p2, v0}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result p2

    int-to-float p2, p2

    int-to-float p1, p1

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr p1, v0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->maxPullPx:F

    .line 116
    iget p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->maxPullPx:F

    const p2, 0x3fa3d70a    # 1.28f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->kPull:F

    .line 117
    return-void
.end method

.method private cancelSpring()V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->springAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->springAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->springAnim:Landroid/animation/ValueAnimator;

    .line 144
    :cond_0
    return-void
.end method

.method private currentList(I)Landroid/view/ViewGroup;
    .locals 1

    .line 320
    if-nez p1, :cond_0

    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getHistoryList()Landroid/view/ViewGroup;

    move-result-object p1

    return-object p1

    .line 321
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getContactsList()Landroid/view/ViewGroup;

    move-result-object p1

    return-object p1

    .line 322
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private easePull(F)F
    .locals 6

    .line 128
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 129
    iget v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->maxPullPx:F

    neg-float v0, v0

    iget v2, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->kPull:F

    div-float/2addr v0, v2

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v2

    double-to-float v0, v4

    mul-float/2addr v1, v0

    .line 130
    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    neg-float v1, v1

    :goto_0
    return v1
.end method

.method private inverseEasePull(F)F
    .locals 7

    .line 134
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->maxPullPx:F

    const v2, 0x3f7d70a4    # 0.99f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 135
    iget v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->kPull:F

    neg-float v1, v1

    float-to-double v1, v1

    iget v3, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->maxPullPx:F

    div-float/2addr v0, v3

    float-to-double v3, v0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v3

    mul-double/2addr v1, v3

    double-to-float v0, v1

    .line 136
    const/4 v1, 0x0

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    neg-float v0, v0

    :goto_0
    return v0
.end method

.method private rawX(Landroid/view/MotionEvent;I)F
    .locals 2

    .line 120
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    add-float/2addr v0, p1

    return v0
.end method

.method private rawY(Landroid/view/MotionEvent;I)F
    .locals 2

    .line 124
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v0, p1

    return v0
.end method

.method private recycleVt()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 158
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    .line 160
    :cond_0
    return-void
.end method

.method private resetGesture()V
    .locals 2

    .line 163
    const/4 v0, 0x0

    iput v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    .line 164
    iput-boolean v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->inListZone:Z

    .line 165
    const/4 v0, -0x1

    iput v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    .line 166
    const/4 v0, 0x0

    iput v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    .line 167
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->syntheticDownTime:J

    .line 168
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    .line 169
    invoke-direct {p0}, Lcom/miku/tc/GestureController$UnifiedCallback;->recycleVt()V

    .line 170
    return-void
.end method

.method private sendSynthetic(Landroid/view/MotionEvent;IJFF)V
    .locals 11

    .line 173
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->dispatchingSynthetic:Z

    .line 174
    nop

    .line 176
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 177
    const-wide/16 v3, 0x0

    cmp-long v0, p3, v3

    if-lez v0, :cond_0

    move-wide v3, p3

    goto :goto_0

    :cond_0
    move-wide v3, v5

    .line 178
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v10

    move v7, p2

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-static/range {v3 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v2

    .line 179
    iget-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {p1, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    if-eqz v2, :cond_1

    goto :goto_1

    .line 180
    :catchall_0
    move-exception v0

    .line 182
    if-eqz v2, :cond_1

    :goto_1
    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    .line 183
    :cond_1
    iput-boolean v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->dispatchingSynthetic:Z

    .line 184
    nop

    .line 185
    return-void
.end method

.method private startFlingWatch(Landroid/view/ViewGroup;F)V
    .locals 14

    .line 260
    if-eqz p1, :cond_2

    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x43d20000    # 420.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_1

    .line 261
    :cond_0
    invoke-direct {p0}, Lcom/miku/tc/GestureController$UnifiedCallback;->stopFlingWatch()V

    .line 262
    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v0, :cond_1

    move v12, v2

    goto :goto_0

    :cond_1
    move v12, v3

    .line 263
    :goto_0
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/miku/tc/GestureController;->readLiveTab(Landroid/app/Activity;)I

    move-result v0

    .line 264
    iget v5, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingGen:I

    add-int/2addr v5, v2

    iput v5, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingGen:I

    .line 265
    move v7, v5

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 266
    move v8, v7

    new-array v7, v2, [J

    aput-wide v5, v7, v3

    .line 267
    invoke-static {p1}, Lcom/miku/tc/ModernUiHelper;->computeVerticalScrollOffset(Landroid/view/ViewGroup;)F

    move-result v9

    move v10, v8

    new-array v8, v2, [F

    aput v9, v8, v3

    .line 268
    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->abs(F)F

    move-result v9

    new-array v11, v2, [F

    aput v9, v11, v3

    .line 269
    move v9, v10

    filled-new-array {v3}, [I

    move-result-object v10

    .line 270
    new-array v2, v2, [Z

    aput-boolean v3, v2, v3

    .line 272
    iput-object p1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRv:Landroid/view/ViewGroup;

    .line 273
    move v3, v0

    new-instance v0, Lcom/miku/tc/GestureController$UnifiedCallback$5;

    move v1, v9

    move-object v9, v2

    move v2, v1

    move-object v1, p0

    move-object v4, p1

    move/from16 v13, p2

    invoke-direct/range {v0 .. v13}, Lcom/miku/tc/GestureController$UnifiedCallback$5;-><init>(Lcom/miku/tc/GestureController$UnifiedCallback;IILandroid/view/ViewGroup;J[J[F[Z[I[FZF)V

    iput-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRunnable:Ljava/lang/Runnable;

    .line 316
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 317
    return-void

    .line 260
    :cond_2
    :goto_1
    return-void
.end method

.method private startMomentumOvershoot(Landroid/view/ViewGroup;FF)V
    .locals 4

    .line 226
    if-nez p1, :cond_0

    return-void

    .line 227
    :cond_0
    invoke-direct {p0}, Lcom/miku/tc/GestureController$UnifiedCallback;->cancelSpring()V

    .line 228
    const v0, 0x46147000    # 9500.0f

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/high16 v0, 0x43af0000    # 350.0f

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 229
    iget v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->maxPullPx:F

    const v1, 0x3f2e147b    # 0.68f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    const/16 v2, 0x14

    invoke-static {v1, v2}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d343958    # 0.044f

    mul-float/2addr p3, v2

    invoke-static {v1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 230
    const v0, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, p3

    const/high16 v1, 0x43e60000    # 460.0f

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x2a8

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x1e0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 231
    const/4 v2, 0x1

    sput-boolean v2, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 232
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    .line 233
    invoke-virtual {v2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 234
    new-instance v0, Lcom/miku/tc/GestureController$UnifiedCallback$3;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/miku/tc/GestureController$UnifiedCallback$3;-><init>(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;FF)V

    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 242
    new-instance p2, Lcom/miku/tc/GestureController$UnifiedCallback$4;

    invoke-direct {p2, p0, p1, v2}, Lcom/miku/tc/GestureController$UnifiedCallback$4;-><init>(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v2, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 255
    iput-object v2, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->springAnim:Landroid/animation/ValueAnimator;

    .line 256
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 257
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private startSpringBack(Landroid/view/ViewGroup;)V
    .locals 4

    .line 188
    if-nez p1, :cond_0

    return-void

    .line 189
    :cond_0
    invoke-direct {p0}, Lcom/miku/tc/GestureController$UnifiedCallback;->cancelSpring()V

    .line 190
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v0

    .line 191
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 192
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 193
    const/4 p1, 0x0

    sput-boolean p1, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 194
    return-void

    .line 196
    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 197
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 198
    const-wide/16 v2, 0x208

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 199
    new-instance v2, Lcom/miku/tc/GestureController$UnifiedCallback$1;

    invoke-direct {v2, p0, p1, v0}, Lcom/miku/tc/GestureController$UnifiedCallback$1;-><init>(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;F)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 208
    new-instance v0, Lcom/miku/tc/GestureController$UnifiedCallback$2;

    invoke-direct {v0, p0, p1, v1}, Lcom/miku/tc/GestureController$UnifiedCallback$2;-><init>(Lcom/miku/tc/GestureController$UnifiedCallback;Landroid/view/ViewGroup;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 221
    iput-object v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->springAnim:Landroid/animation/ValueAnimator;

    .line 222
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 223
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private stopFlingWatch()V
    .locals 2

    .line 147
    iget v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingGen:I

    .line 148
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRv:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRv:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 151
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRv:Landroid/view/ViewGroup;

    .line 152
    iput-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->flingRunnable:Ljava/lang/Runnable;

    .line 153
    return-void
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 531
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 523
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 524
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->dismissIfShowing()Z

    .line 525
    :cond_0
    return v0

    .line 527
    :cond_1
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 529
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    .line 532
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 17

    .line 327
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-boolean v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->dispatchingSynthetic:Z

    if-nez v0, :cond_2b

    if-nez v2, :cond_0

    goto/16 :goto_c

    .line 330
    :cond_0
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 331
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 333
    :cond_1
    invoke-static {}, Lcom/miku/tc/BlurEngine;->noteUserTouch()V

    .line 334
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    .line 336
    const/4 v0, 0x6

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x1

    if-nez v3, :cond_7

    .line 337
    invoke-direct {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->stopFlingWatch()V

    .line 338
    invoke-direct {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->resetGesture()V

    .line 339
    iget-object v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/miku/tc/GestureController;->readLiveTab(Landroid/app/Activity;)I

    move-result v3

    .line 340
    invoke-direct {v1, v3}, Lcom/miku/tc/GestureController$UnifiedCallback;->currentList(I)Landroid/view/ViewGroup;

    move-result-object v7

    .line 341
    if-eqz v7, :cond_2

    invoke-virtual {v7}, Landroid/view/ViewGroup;->isShown()Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    :goto_0
    iput-object v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    .line 343
    invoke-virtual {v2, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v7

    iput v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    .line 344
    invoke-direct {v1, v2, v6}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawX(Landroid/view/MotionEvent;I)F

    move-result v7

    iput v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawX:F

    .line 345
    invoke-direct {v1, v2, v6}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawY(Landroid/view/MotionEvent;I)F

    move-result v7

    iput v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    .line 346
    iget v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    iput v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->lastRawY:F

    .line 348
    iget-object v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 349
    iget-object v9, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 350
    iget-object v10, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-static {v10}, Lcom/miku/tc/UiTheme;->headerBtnTop(Landroid/content/Context;)I

    move-result v10

    iget-object v11, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    const/high16 v12, 0x42c80000    # 100.0f

    invoke-static {v11, v12}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v11

    add-int/2addr v10, v11

    int-to-float v10, v10

    .line 351
    iget-object v11, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-static {v11}, Lcom/miku/tc/UiTheme;->dockHeight(Landroid/content/Context;)I

    move-result v11

    sub-int/2addr v9, v11

    iget-object v11, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-static {v11}, Lcom/miku/tc/UiTheme;->dockBottomMargin(Landroid/content/Context;)I

    move-result v11

    sub-int/2addr v9, v11

    iget-object v11, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    invoke-static {v11, v0}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v0

    sub-int/2addr v9, v0

    int-to-float v0, v9

    .line 352
    if-ne v3, v4, :cond_3

    iget-object v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activity:Landroid/app/Activity;

    const/high16 v4, 0x428c0000    # 70.0f

    invoke-static {v3, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v7, v3

    :cond_3
    int-to-float v3, v7

    .line 354
    iget v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    cmpl-float v4, v4, v10

    if-lez v4, :cond_4

    iget v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    cmpg-float v4, v4, v0

    if-gez v4, :cond_4

    iget-object v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    if-eqz v4, :cond_4

    iget v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawX:F

    cmpg-float v3, v4, v3

    if-gez v3, :cond_4

    .line 355
    iput-boolean v8, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->inListZone:Z

    .line 356
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v3

    iput-object v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    .line 357
    iget-object v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v3, v2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 361
    :cond_4
    iget-object v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    if-eqz v3, :cond_6

    iget v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    cmpg-float v0, v3, v0

    if-gez v0, :cond_6

    .line 362
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v0

    .line 363
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 364
    const/high16 v4, 0x41c00000    # 24.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_5

    .line 365
    invoke-direct {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->cancelSpring()V

    .line 366
    iput-boolean v8, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->inListZone:Z

    .line 367
    invoke-direct {v1, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->inverseEasePull(F)F

    move-result v0

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    .line 368
    iput v8, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    .line 369
    sput-boolean v8, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 370
    return v8

    .line 371
    :cond_5
    cmpl-float v0, v3, v5

    if-lez v0, :cond_6

    .line 372
    invoke-direct {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->cancelSpring()V

    .line 373
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 374
    sput-boolean v6, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 377
    :cond_6
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 380
    :cond_7
    const/4 v7, 0x5

    if-ne v3, v7, :cond_9

    .line 382
    iget-boolean v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->inListZone:Z

    if-eqz v0, :cond_8

    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    if-eqz v0, :cond_8

    .line 383
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 384
    invoke-virtual {v2, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    .line 385
    invoke-direct {v1, v2, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawX(Landroid/view/MotionEvent;I)F

    move-result v3

    iput v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawX:F

    .line 386
    invoke-direct {v1, v2, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawY(Landroid/view/MotionEvent;I)F

    move-result v0

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    .line 387
    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->lastRawY:F

    .line 388
    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    if-ne v0, v8, :cond_8

    return v8

    .line 390
    :cond_8
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 393
    :cond_9
    if-ne v3, v0, :cond_d

    .line 394
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 395
    invoke-virtual {v2, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iget v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    if-ne v3, v4, :cond_b

    .line 396
    if-nez v0, :cond_a

    move v6, v8

    .line 397
    :cond_a
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v6, v0, :cond_b

    .line 398
    invoke-virtual {v2, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    .line 399
    invoke-direct {v1, v2, v6}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawX(Landroid/view/MotionEvent;I)F

    move-result v0

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawX:F

    .line 400
    invoke-direct {v1, v2, v6}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawY(Landroid/view/MotionEvent;I)F

    move-result v0

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    .line 401
    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->lastRawY:F

    .line 404
    :cond_b
    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    if-ne v0, v8, :cond_c

    return v8

    .line 405
    :cond_c
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 408
    :cond_d
    const-wide/16 v9, 0x0

    if-ne v3, v4, :cond_22

    .line 409
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_e

    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 410
    :cond_e
    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    invoke-virtual {v2, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 411
    if-gez v0, :cond_f

    .line 412
    nop

    .line 413
    invoke-virtual {v2, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    .line 414
    invoke-direct {v1, v2, v6}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawY(Landroid/view/MotionEvent;I)F

    move-result v0

    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->lastRawY:F

    move v0, v6

    .line 416
    :cond_f
    move v11, v6

    invoke-direct {v1, v2, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawX(Landroid/view/MotionEvent;I)F

    move-result v6

    .line 417
    invoke-direct {v1, v2, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->rawY(Landroid/view/MotionEvent;I)F

    move-result v0

    .line 418
    iget v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawX:F

    sub-float v3, v6, v3

    .line 419
    iget v12, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    sub-float v12, v0, v12

    .line 420
    iget v13, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->lastRawY:F

    sub-float v13, v0, v13

    .line 421
    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->lastRawY:F

    .line 424
    iget v14, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    const/high16 v15, 0x3fc00000    # 1.5f

    const/high16 v16, 0x3f000000    # 0.5f

    const/4 v7, -0x1

    if-ne v14, v8, :cond_18

    iget-object v14, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    if-eqz v14, :cond_18

    .line 426
    const/high16 v3, 0x438c0000    # 280.0f

    invoke-static {v3, v13}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v9, -0x3c740000    # -280.0f

    invoke-static {v9, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 427
    iget v9, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    add-float/2addr v9, v3

    .line 428
    iget v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_10

    cmpg-float v3, v9, v5

    if-lez v3, :cond_11

    :cond_10
    iget v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    cmpg-float v3, v3, v5

    if-gez v3, :cond_12

    cmpl-float v3, v9, v5

    if-ltz v3, :cond_12

    :cond_11
    move v3, v8

    goto :goto_1

    :cond_12
    move v3, v11

    .line 429
    :goto_1
    cmpg-float v10, v9, v5

    if-gez v10, :cond_13

    iget-object v10, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    invoke-virtual {v10, v8}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v10

    if-nez v10, :cond_14

    :cond_13
    cmpl-float v10, v9, v5

    if-lez v10, :cond_15

    iget-object v10, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    .line 430
    invoke-virtual {v10, v7}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v7

    if-eqz v7, :cond_15

    iget-object v7, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    .line 431
    invoke-static {v7}, Lcom/miku/tc/ModernUiHelper;->computeVerticalScrollOffset(Landroid/view/ViewGroup;)F

    move-result v7

    cmpl-float v7, v7, v15

    if-lez v7, :cond_15

    :cond_14
    move v7, v8

    goto :goto_2

    :cond_15
    move v7, v11

    .line 432
    :goto_2
    if-nez v3, :cond_17

    if-eqz v7, :cond_16

    goto :goto_3

    .line 444
    :cond_16
    iput v9, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    .line 445
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    iget v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    invoke-direct {v1, v2}, Lcom/miku/tc/GestureController$UnifiedCallback;->easePull(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 446
    return v8

    .line 434
    :cond_17
    :goto_3
    iput v5, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    .line 435
    iget-object v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 436
    sput-boolean v11, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 437
    iput v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    .line 438
    iput v6, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawX:F

    .line 439
    iput v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->startRawY:F

    .line 440
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->syntheticDownTime:J

    .line 441
    const/4 v3, 0x0

    iget-wide v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->syntheticDownTime:J

    move v7, v0

    invoke-direct/range {v1 .. v7}, Lcom/miku/tc/GestureController$UnifiedCallback;->sendSynthetic(Landroid/view/MotionEvent;IJFF)V

    .line 442
    return v8

    .line 450
    :cond_18
    iget v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    if-nez v2, :cond_19

    .line 451
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 452
    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 453
    iget-boolean v12, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->inListZone:Z

    if-eqz v12, :cond_19

    iget v12, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->touchSlop:I

    int-to-float v12, v12

    cmpl-float v12, v3, v12

    if-lez v12, :cond_19

    cmpl-float v2, v3, v2

    if-ltz v2, :cond_19

    .line 454
    iput v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    .line 459
    :cond_19
    iget v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    if-ne v2, v4, :cond_21

    iget-boolean v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->inListZone:Z

    if-eqz v2, :cond_21

    iget-object v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    if-eqz v2, :cond_21

    .line 460
    iget-object v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    iget-object v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    .line 461
    invoke-static {v2}, Lcom/miku/tc/ModernUiHelper;->computeVerticalScrollOffset(Landroid/view/ViewGroup;)F

    move-result v2

    cmpl-float v2, v2, v15

    if-lez v2, :cond_1a

    move v2, v8

    goto :goto_4

    :cond_1a
    move v2, v11

    .line 462
    :goto_4
    iget-object v3, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v3

    .line 463
    cmpl-float v4, v13, v16

    if-lez v4, :cond_1b

    if-nez v2, :cond_1b

    move v2, v8

    goto :goto_5

    :cond_1b
    move v2, v11

    .line 464
    :goto_5
    const/high16 v4, -0x41000000    # -0.5f

    cmpg-float v4, v13, v4

    if-gez v4, :cond_1c

    if-nez v3, :cond_1c

    move v11, v8

    .line 465
    :cond_1c
    if-nez v2, :cond_1f

    if-eqz v11, :cond_1d

    move v7, v0

    goto :goto_6

    .line 476
    :cond_1d
    iget-wide v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->syntheticDownTime:J

    cmp-long v2, v2, v9

    if-lez v2, :cond_1e

    .line 477
    const/4 v3, 0x2

    iget-wide v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->syntheticDownTime:J

    move-object/from16 v2, p1

    move v7, v0

    invoke-direct/range {v1 .. v7}, Lcom/miku/tc/GestureController$UnifiedCallback;->sendSynthetic(Landroid/view/MotionEvent;IJFF)V

    .line 478
    return v8

    .line 476
    :cond_1e
    move-object/from16 v2, p1

    goto :goto_7

    .line 465
    :cond_1f
    move v7, v0

    .line 466
    :goto_6
    invoke-direct {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->cancelSpring()V

    .line 467
    iput v8, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    .line 468
    sput-boolean v8, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    .line 469
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v0

    .line 470
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v16

    if-lez v2, :cond_20

    invoke-direct {v1, v0}, Lcom/miku/tc/GestureController$UnifiedCallback;->inverseEasePull(F)F

    move-result v5

    :cond_20
    add-float/2addr v5, v13

    iput v5, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    .line 471
    iput-wide v9, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->syntheticDownTime:J

    .line 472
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    iget v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->accumRawPull:F

    invoke-direct {v1, v2}, Lcom/miku/tc/GestureController$UnifiedCallback;->easePull(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setTranslationY(F)V

    .line 473
    const/4 v3, 0x3

    const-wide/16 v4, 0x0

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/miku/tc/GestureController$UnifiedCallback;->sendSynthetic(Landroid/view/MotionEvent;IJFF)V

    .line 474
    return v8

    .line 459
    :cond_21
    move-object/from16 v2, p1

    .line 481
    :goto_7
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 484
    :cond_22
    move v11, v6

    const/high16 v16, 0x3f000000    # 0.5f

    if-eq v3, v8, :cond_24

    const/4 v0, 0x3

    if-ne v3, v0, :cond_23

    goto :goto_8

    .line 518
    :cond_23
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 485
    :cond_24
    :goto_8
    nop

    .line 486
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_26

    .line 487
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 488
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    const v5, 0x463b8000    # 12000.0f

    invoke-virtual {v0, v4, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 489
    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    if-ltz v0, :cond_25

    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activePointerId:I

    goto :goto_9

    :cond_25
    invoke-virtual {v2, v11}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 491
    :goto_9
    :try_start_0
    iget-object v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v4, v0}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 494
    goto :goto_a

    .line 492
    :catchall_0
    move-exception v0

    .line 493
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v5

    .line 497
    :cond_26
    :goto_a
    iget v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->mode:I

    .line 498
    iget-object v4, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->activeList:Landroid/view/ViewGroup;

    .line 499
    iget-boolean v6, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->inListZone:Z

    .line 500
    iget-wide v11, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->syntheticDownTime:J

    .line 501
    invoke-direct {v1}, Lcom/miku/tc/GestureController$UnifiedCallback;->resetGesture()V

    .line 503
    if-eq v0, v8, :cond_2a

    if-eqz v4, :cond_27

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v16

    if-lez v0, :cond_27

    goto :goto_b

    .line 508
    :cond_27
    if-eqz v4, :cond_28

    if-eqz v6, :cond_28

    if-ne v3, v8, :cond_28

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v6, 0x43d20000    # 420.0f

    cmpl-float v0, v0, v6

    if-ltz v0, :cond_28

    .line 509
    invoke-direct {v1, v4, v5}, Lcom/miku/tc/GestureController$UnifiedCallback;->startFlingWatch(Landroid/view/ViewGroup;F)V

    .line 511
    :cond_28
    cmp-long v0, v11, v9

    if-lez v0, :cond_29

    .line 512
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    move-wide v4, v11

    invoke-direct/range {v1 .. v7}, Lcom/miku/tc/GestureController$UnifiedCallback;->sendSynthetic(Landroid/view/MotionEvent;IJFF)V

    .line 513
    return v8

    .line 515
    :cond_29
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 504
    :cond_2a
    :goto_b
    invoke-direct {v1, v4}, Lcom/miku/tc/GestureController$UnifiedCallback;->startSpringBack(Landroid/view/ViewGroup;)V

    .line 505
    return v8

    .line 328
    :cond_2b
    :goto_c
    iget-object v0, v1, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 530
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onActionModeFinished(Landroid/view/ActionMode;)V
    .locals 1

    .line 553
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onActionModeFinished(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onActionModeStarted(Landroid/view/ActionMode;)V
    .locals 1

    .line 552
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onActionModeStarted(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 545
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onAttachedToWindow()V

    return-void
.end method

.method public onContentChanged()V
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onContentChanged()V

    return-void
.end method

.method public onCreatePanelMenu(ILandroid/view/Menu;)Z
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onCreatePanelView(I)Landroid/view/View;
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 546
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onDetachedFromWindow()V

    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 1

    .line 537
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onMenuOpened(ILandroid/view/Menu;)Z
    .locals 1

    .line 536
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onPanelClosed(ILandroid/view/Menu;)V
    .locals 1

    .line 547
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    return-void
.end method

.method public onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .locals 1

    .line 535
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2, p3}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onSearchRequested()Z
    .locals 1

    .line 548
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onSearchRequested()Z

    move-result v0

    return v0
.end method

.method public onSearchRequested(Landroid/view/SearchEvent;)Z
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onSearchRequested(Landroid/view/SearchEvent;)Z

    move-result p1

    return p1
.end method

.method public onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 538
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 542
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowFocusChanged(Z)V

    .line 543
    if-eqz p1, :cond_0

    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->requestBlurRebuild()V

    .line 544
    :cond_0
    return-void
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 1

    .line 550
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .locals 1

    .line 551
    iget-object v0, p0, Lcom/miku/tc/GestureController$UnifiedCallback;->orig:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method
