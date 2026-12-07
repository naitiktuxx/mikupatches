.class public Lcom/transsion/player/longvideo/ui/DoubleTapHelper;
.super Ljava/lang/Object;
.source "DoubleTapHelper.java"


# static fields
.field private static final RESET_TIMEOUT_MS:J = 0x320L

.field private static final TAP_MAX_DISTANCE_DP:F = 45.0f

.field private static final TAP_MAX_DURATION_MS:J = 0x15eL

.field private static accumulatedSeconds:I

.field private static activeIsForward:Z

.field private static activePlayer:Ljava/lang/Object;

.field private static basePosition:J

.field private static cumulativeActive:Z

.field private static downIntercepted:Z

.field private static downTime:J

.field private static downX:F

.field private static downY:F

.field private static lastSkipTime:J

.field private static final mainHandler:Landroid/os/Handler;

.field private static final resetRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    .line 23
    sput-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    .line 24
    sput v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    .line 25
    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    .line 26
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->lastSkipTime:J

    .line 27
    const/4 v3, 0x0

    sput-object v3, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    .line 29
    const/4 v3, 0x0

    sput v3, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    .line 30
    sput v3, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downY:F

    .line 31
    sput-wide v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downTime:J

    .line 32
    sput-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->mainHandler:Landroid/os/Handler;

    .line 35
    new-instance v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper$1;

    invoke-direct {v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper$1;-><init>()V

    sput-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->resetRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 16
    sput-boolean p0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    return p0
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 16
    sput p0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    return p0
.end method

.method static synthetic access$202(J)J
    .locals 0

    .line 16
    sput-wide p0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    return-wide p0
.end method

.method static synthetic access$302(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 16
    sput-object p0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 16
    sput-boolean p0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    return p0
.end method

.method private static applySkip(Ljava/lang/Object;ZZI)V
    .locals 2

    .line 189
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 190
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 192
    const-string v1, "local.u0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "LocalVideoMiddleLayer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    const-string v1, "LongVodPlayerView"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 195
    invoke-static {p0, p1, p2, p3}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->applySkipOnline(Ljava/lang/Object;ZZI)V

    goto :goto_1

    .line 193
    :cond_1
    :goto_0
    invoke-static {p0, p1, p2, p3}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->applySkipOffline(Ljava/lang/Object;ZZI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    :cond_2
    :goto_1
    goto :goto_2

    .line 197
    :catchall_0
    move-exception p0

    .line 198
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 200
    :goto_2
    return-void
.end method

.method private static applySkipOffline(Ljava/lang/Object;ZZI)V
    .locals 22

    .line 204
    move-object/from16 v1, p0

    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 208
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_1
    const-string v0, "b0"

    invoke-static {v2, v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 209
    if-nez v0, :cond_0

    .line 210
    const-string v0, "k"

    invoke-static {v2, v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 212
    :cond_0
    if-eqz v0, :cond_1

    .line 213
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 215
    if-eqz v0, :cond_1

    .line 216
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "d2"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-static {v5, v6, v7}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 217
    if-eqz v5, :cond_1

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 221
    :cond_1
    goto :goto_0

    .line 220
    :catchall_0
    move-exception v0

    .line 224
    :goto_0
    const-string v5, "app.patches.ui.PlayerV2FixesHelper"

    const/4 v6, 0x0

    if-eqz p2, :cond_2

    .line 226
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v5, v4, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 227
    const-string v7, "onLocalDoubleTapSkipVisual"

    const-class v8, Ljava/lang/Object;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v8, v9, v10}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 228
    invoke-static/range {p1 .. p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v1, v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 230
    goto :goto_1

    .line 229
    :catchall_1
    move-exception v0

    .line 234
    :cond_2
    :goto_1
    nop

    .line 235
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v7, "LocalVideoMiddleLayer"

    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    const-string v7, "e0"

    if-eqz v0, :cond_3

    .line 236
    :try_start_4
    invoke-static {v2, v7}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    goto :goto_2

    .line 235
    :cond_3
    move-object v0, v6

    .line 238
    :goto_2
    if-nez v0, :cond_4

    .line 239
    const-string v0, "v0"

    invoke-static {v2, v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 241
    :cond_4
    if-nez v0, :cond_5

    .line 242
    invoke-static {v2, v7}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    move-object v7, v0

    goto :goto_3

    .line 241
    :cond_5
    move-object v7, v0

    .line 245
    :goto_3
    const-string v0, "H"

    new-array v8, v4, [Ljava/lang/Class;

    invoke-static {v2, v0, v8}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 246
    nop

    .line 247
    if-eqz v0, :cond_6

    .line 248
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 249
    new-array v8, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    move-object v8, v0

    goto :goto_4

    .line 247
    :cond_6
    move-object v8, v6

    .line 252
    :goto_4
    nop

    .line 253
    const-wide/16 v9, -0x1

    if-eqz v8, :cond_8

    .line 255
    :try_start_5
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v11, "getPosition"

    new-array v12, v4, [Ljava/lang/Class;

    invoke-static {v0, v11, v12}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 256
    if-eqz v0, :cond_7

    .line 257
    new-array v11, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v8, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 258
    instance-of v11, v0, Ljava/lang/Number;

    if-eqz v11, :cond_7

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 260
    :cond_7
    :goto_5
    goto :goto_6

    :catchall_2
    move-exception v0

    goto :goto_5

    .line 262
    :cond_8
    :goto_6
    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-gtz v0, :cond_a

    .line 263
    nop

    .line 264
    if-eqz v7, :cond_9

    .line 265
    :try_start_6
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 266
    invoke-virtual {v7, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v9

    cmp-long v0, v9, v11

    if-gtz v0, :cond_a

    move-wide v9, v11

    goto :goto_7

    .line 264
    :cond_9
    move-wide v9, v11

    .line 270
    :cond_a
    :goto_7
    sget-wide v13, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    cmp-long v0, v13, v11

    if-gez v0, :cond_b

    .line 271
    sput-wide v9, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    .line 274
    :cond_b
    nop

    .line 276
    const-wide v13, 0x7fffffffffffffffL

    :try_start_7
    const-string v0, "n1"

    new-array v15, v4, [Ljava/lang/Class;

    invoke-static {v2, v0, v15}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 277
    if-eqz v0, :cond_c

    .line 278
    new-array v15, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v15
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 279
    cmp-long v0, v15, v11

    if-lez v0, :cond_c

    goto :goto_8

    .line 282
    :cond_c
    move-wide v15, v13

    :goto_8
    goto :goto_9

    .line 281
    :catchall_3
    move-exception v0

    move-wide v15, v13

    .line 283
    :goto_9
    cmp-long v0, v15, v13

    if-nez v0, :cond_e

    if-eqz v8, :cond_e

    .line 285
    :try_start_8
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    move-wide/from16 v17, v13

    :try_start_9
    const-string v13, "getDuration"

    new-array v14, v4, [Ljava/lang/Class;

    invoke-static {v0, v13, v14}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 286
    if-eqz v0, :cond_d

    .line 287
    new-array v13, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v8, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 288
    instance-of v13, v0, Ljava/lang/Number;

    if-eqz v13, :cond_d

    move-object v13, v0

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    cmp-long v13, v13, v11

    if-lez v13, :cond_d

    .line 289
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v13
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    move-wide v15, v13

    .line 292
    :cond_d
    move-wide v13, v15

    goto :goto_b

    :catchall_4
    move-exception v0

    goto :goto_a

    :catchall_5
    move-exception v0

    move-wide/from16 v17, v13

    goto :goto_a

    .line 283
    :cond_e
    move-wide/from16 v17, v13

    .line 295
    :goto_a
    move-wide v13, v15

    :goto_b
    move/from16 v15, p3

    move-object/from16 v19, v5

    int-to-long v4, v15

    const-wide/16 v20, 0x3e8

    mul-long v4, v4, v20

    .line 297
    if-eqz p2, :cond_10

    .line 298
    if-eqz p1, :cond_f

    :try_start_a
    sget-wide v9, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    add-long/2addr v9, v4

    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    goto :goto_c

    :cond_f
    sget-wide v9, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    sub-long/2addr v9, v4

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    goto :goto_c

    .line 300
    :cond_10
    const-wide/16 v4, 0x2710

    if-eqz p1, :cond_11

    add-long/2addr v9, v4

    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    goto :goto_c

    :cond_11
    sub-long/2addr v9, v4

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 303
    :goto_c
    if-eqz v7, :cond_12

    .line 304
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 305
    invoke-virtual {v7, v1, v4, v5}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 308
    :cond_12
    if-eqz v8, :cond_13

    .line 309
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "seekTo"

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-static {v0, v3, v7}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 310
    if-eqz v0, :cond_13

    .line 311
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v8, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 315
    :cond_13
    :try_start_b
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    move-object/from16 v2, v19

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 316
    const-string v2, "syncLocalProgressAfterSeek"

    const-class v3, Ljava/lang/Object;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v7, v8}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 317
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    cmp-long v3, v13, v17

    if-nez v3, :cond_14

    goto :goto_d

    :cond_14
    move-wide v11, v13

    :goto_d
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto :goto_e

    .line 318
    :catchall_6
    move-exception v0

    :goto_e
    nop

    .line 321
    goto :goto_f

    .line 319
    :catchall_7
    move-exception v0

    .line 320
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 322
    :goto_f
    invoke-static/range {p0 .. p0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->kickAutoHideSafe(Ljava/lang/Object;)V

    return-void
.end method

.method private static applySkipOnline(Ljava/lang/Object;ZZI)V
    .locals 18

    .line 326
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p3

    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 330
    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_1
    const-string v0, "W"

    invoke-static {v4, v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 331
    if-eqz v0, :cond_0

    .line 332
    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 333
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 334
    if-eqz v0, :cond_0

    .line 335
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "q"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-static {v7, v8, v9}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 336
    if-eqz v7, :cond_0

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v7, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 340
    :cond_0
    goto :goto_0

    .line 339
    :catchall_0
    move-exception v0

    .line 343
    :goto_0
    const-string v7, "e"

    if-eqz p2, :cond_8

    .line 345
    nop

    .line 346
    nop

    .line 348
    :try_start_2
    const-string v0, "n"

    invoke-static {v4, v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 349
    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 351
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v8, "MIDDLE"

    invoke-virtual {v0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_1

    .line 352
    move v0, v5

    goto :goto_1

    .line 355
    :cond_1
    move v0, v6

    :goto_1
    goto :goto_2

    :catchall_1
    move-exception v0

    move v0, v6

    .line 357
    :goto_2
    const/4 v8, 0x0

    if-eqz v0, :cond_4

    .line 359
    :try_start_3
    const-string v0, "getLocalVideoMiddleForwardViewControl"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-static {v4, v0, v9}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 360
    if-eqz v0, :cond_2

    .line 361
    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v8, v0

    goto :goto_3

    .line 363
    :catchall_2
    move-exception v0

    :cond_2
    :goto_3
    nop

    .line 364
    if-eqz v8, :cond_6

    .line 365
    :try_start_4
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-static {v0, v7, v6}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 366
    if-eqz v0, :cond_3

    .line 367
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v8, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 369
    :cond_3
    goto :goto_5

    .line 372
    :cond_4
    :try_start_5
    const-string v0, "getLocalVideoLandForwardViewControl"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-static {v4, v0, v9}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 373
    if-eqz v0, :cond_5

    .line 374
    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move-object v8, v0

    goto :goto_4

    .line 376
    :catchall_3
    move-exception v0

    :cond_5
    :goto_4
    nop

    .line 377
    if-eqz v8, :cond_6

    .line 378
    :try_start_6
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v6, "d"

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v9}, [Ljava/lang/Class;

    move-result-object v9

    invoke-static {v0, v6, v9}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 379
    if-eqz v0, :cond_6

    .line 380
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v8, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 388
    :catchall_4
    move-exception v0

    goto :goto_6

    .line 385
    :cond_6
    :goto_5
    if-eqz v8, :cond_7

    .line 386
    invoke-static {v8, v2, v3}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->updateOverlayViews(Ljava/lang/Object;ZI)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 389
    :cond_7
    nop

    .line 393
    :cond_8
    :goto_6
    :try_start_7
    const-string v0, "t"

    invoke-static {v4, v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 394
    nop

    .line 395
    const-wide/16 v8, 0x0

    if-eqz v0, :cond_9

    .line 396
    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 397
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v10

    goto :goto_7

    .line 395
    :cond_9
    move-wide v10, v8

    .line 400
    :goto_7
    sget-wide v12, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    cmp-long v6, v12, v8

    if-gez v6, :cond_a

    .line 401
    sput-wide v10, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    .line 404
    :cond_a
    const-string v6, "r"

    invoke-static {v4, v6}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 405
    nop

    .line 406
    if-eqz v6, :cond_b

    .line 407
    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 408
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v12

    goto :goto_8

    .line 406
    :cond_b
    const-wide v12, 0x7fffffffffffffffL

    .line 411
    :goto_8
    int-to-long v14, v3

    const-wide/16 v16, 0x3e8

    mul-long v14, v14, v16

    .line 413
    if-eqz p2, :cond_d

    .line 414
    if-eqz v2, :cond_c

    sget-wide v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    add-long/2addr v2, v14

    invoke-static {v2, v3, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    goto :goto_9

    :cond_c
    sget-wide v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    sub-long/2addr v2, v14

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    goto :goto_9

    .line 416
    :cond_d
    const-wide/16 v14, 0x2710

    if-eqz v2, :cond_e

    add-long/2addr v10, v14

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    goto :goto_9

    :cond_e
    sub-long/2addr v10, v14

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 419
    :goto_9
    if-eqz v0, :cond_f

    .line 420
    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 423
    :cond_f
    invoke-static {v4, v7}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 424
    if-eqz v0, :cond_10

    .line 425
    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 426
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 427
    if-eqz v0, :cond_10

    .line 428
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "seekTo"

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-static {v1, v4, v5}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 429
    if-eqz v1, :cond_10

    .line 430
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 436
    :cond_10
    goto :goto_a

    .line 434
    :catchall_5
    move-exception v0

    .line 435
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 437
    :goto_a
    invoke-static/range {p0 .. p0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->kickAutoHideSafe(Ljava/lang/Object;)V

    return-void
.end method

.method public static cancelCumulative()V
    .locals 3

    .line 149
    const/4 v0, 0x0

    sput-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    .line 150
    sput v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    .line 151
    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    .line 152
    sput-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    .line 153
    sget-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->mainHandler:Landroid/os/Handler;

    sget-object v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->resetRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 154
    const/4 v0, 0x0

    sput-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    .line 155
    return-void
.end method

.method private static dpToPx(Landroid/content/Context;F)F
    .locals 1

    .line 553
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 554
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    goto :goto_0

    .line 555
    :cond_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 556
    :goto_0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2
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

    .line 518
    nop

    .line 519
    :goto_0
    if-eqz p0, :cond_0

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    .line 521
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 522
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 523
    return-object v0

    .line 524
    :catch_0
    move-exception v0

    .line 526
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 528
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static varargs findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 2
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

    .line 532
    nop

    .line 533
    :goto_0
    if-eqz p0, :cond_0

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    .line 535
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 536
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 537
    return-object v0

    .line 538
    :catch_0
    move-exception v0

    .line 540
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 542
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getScreenWidth(Landroid/view/View;)I
    .locals 1

    .line 546
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    .line 547
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    return p0

    .line 549
    :cond_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    return p0
.end method

.method private static isPlayerLocked(Ljava/lang/Object;)Z
    .locals 4

    .line 498
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 500
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 501
    const-string v2, "local.u0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "LocalVideoMiddleLayer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 509
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "B"

    invoke-static {v1, v2}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 510
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v2, v3, :cond_4

    .line 511
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 502
    :cond_2
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "b1"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findMethodInHierarchy(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 503
    if-eqz v1, :cond_3

    .line 504
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 505
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_3

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isSelected()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 507
    :cond_3
    return v0

    .line 513
    :catchall_0
    move-exception p0

    :cond_4
    nop

    .line 514
    return v0
.end method

.method public static onDoubleTapSkip(Ljava/lang/Object;ZZ)V
    .locals 10

    .line 161
    if-nez p0, :cond_0

    return-void

    .line 162
    :cond_0
    sput-object p0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    .line 164
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 165
    const-wide/16 v2, -0x1

    const/16 v4, 0xa

    if-eqz p2, :cond_2

    .line 166
    sget-boolean v5, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    const-wide/16 v6, 0x320

    if-eqz v5, :cond_1

    sget-wide v8, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->lastSkipTime:J

    sub-long v8, v0, v8

    cmp-long v5, v8, v6

    if-gez v5, :cond_1

    sget-boolean v5, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    if-ne v5, p1, :cond_1

    .line 167
    sget v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    add-int/2addr v2, v4

    sput v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    goto :goto_0

    .line 169
    :cond_1
    const/4 v5, 0x1

    sput-boolean v5, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    .line 170
    sput-boolean p1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    .line 171
    sput v4, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    .line 172
    sput-wide v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    .line 174
    :goto_0
    sput-wide v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->lastSkipTime:J

    .line 176
    sget-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->mainHandler:Landroid/os/Handler;

    sget-object v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->resetRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 177
    sget-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->mainHandler:Landroid/os/Handler;

    sget-object v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->resetRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 179
    :cond_2
    const/4 v0, 0x0

    sput-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    .line 180
    sput v4, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    .line 181
    sput-wide v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->basePosition:J

    .line 184
    :goto_1
    sget v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->accumulatedSeconds:I

    invoke-static {p0, p1, p2, v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->applySkip(Ljava/lang/Object;ZZI)V

    .line 185
    return-void
.end method

.method public static onInterceptTouchEvent(Ljava/lang/Object;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 18

    .line 51
    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-nez p2, :cond_0

    return v1

    .line 52
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 54
    const v3, 0x3eb851ec    # 0.36f

    const v4, 0x3f23d70a    # 0.64f

    const-wide/16 v5, 0x320

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-nez v2, :cond_7

    .line 55
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    sput v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    .line 56
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    sput v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downY:F

    .line 57
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sput-wide v9, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downTime:J

    .line 58
    sput-boolean v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    .line 60
    sget-boolean v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    if-eqz v2, :cond_6

    sget-object v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    if-eqz v2, :cond_6

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 62
    sget-wide v11, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->lastSkipTime:J

    sub-long/2addr v9, v11

    cmp-long v2, v9, v5

    if-gez v2, :cond_6

    sget-object v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    invoke-static {v2}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->isPlayerLocked(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 63
    sget v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    .line 64
    invoke-static {v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->getScreenWidth(Landroid/view/View;)I

    move-result v5

    int-to-float v5, v5

    .line 65
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_1

    .line 66
    new-array v2, v7, [I

    .line 67
    invoke-virtual {v0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 68
    sget v5, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    aget v2, v2, v1

    int-to-float v2, v2

    sub-float v2, v5, v2

    .line 69
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v5, v0

    .line 72
    :cond_1
    mul-float/2addr v4, v5

    cmpl-float v0, v2, v4

    if-lez v0, :cond_2

    move v0, v8

    goto :goto_0

    :cond_2
    move v0, v1

    .line 73
    :goto_0
    mul-float/2addr v5, v3

    cmpg-float v2, v2, v5

    if-gez v2, :cond_3

    move v2, v8

    goto :goto_1

    :cond_3
    move v2, v1

    .line 75
    :goto_1
    sget-boolean v3, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    if-eqz v3, :cond_4

    if-nez v0, :cond_5

    :cond_4
    sget-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    if-nez v0, :cond_6

    if-eqz v2, :cond_6

    .line 76
    :cond_5
    sget-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->mainHandler:Landroid/os/Handler;

    sget-object v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->resetRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 77
    sput-boolean v8, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    .line 78
    return v8

    .line 82
    :cond_6
    return v1

    .line 85
    :cond_7
    const/high16 v9, 0x42340000    # 45.0f

    const/4 v10, 0x0

    if-ne v2, v7, :cond_c

    .line 86
    sget-boolean v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    if-eqz v2, :cond_b

    sget-boolean v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    if-eqz v2, :cond_b

    sget-object v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    if-eqz v2, :cond_b

    .line 87
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    sget v3, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 88
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    sget v4, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downY:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 89
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    :cond_8
    invoke-static {v10, v9}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->dpToPx(Landroid/content/Context;F)F

    move-result v0

    .line 90
    cmpl-float v2, v2, v0

    if-gtz v2, :cond_a

    cmpl-float v0, v3, v0

    if-lez v0, :cond_9

    goto :goto_2

    .line 95
    :cond_9
    return v8

    .line 91
    :cond_a
    :goto_2
    invoke-static {}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cancelCumulative()V

    .line 92
    sput-boolean v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    .line 93
    return v1

    .line 97
    :cond_b
    return v1

    .line 100
    :cond_c
    if-ne v2, v8, :cond_16

    .line 101
    sget-boolean v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    if-nez v2, :cond_d

    .line 102
    return v1

    .line 104
    :cond_d
    sput-boolean v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    .line 106
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 107
    sget-wide v13, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downTime:J

    sub-long v13, v11, v13

    .line 108
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    sget v15, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    sub-float/2addr v2, v15

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 109
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v15

    sget v16, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downY:F

    sub-float v15, v15, v16

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    .line 110
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    :cond_e
    invoke-static {v10, v9}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->dpToPx(Landroid/content/Context;F)F

    move-result v9

    .line 112
    const-wide/16 v16, 0x15e

    cmp-long v10, v13, v16

    if-gez v10, :cond_f

    cmpg-float v2, v2, v9

    if-gez v2, :cond_f

    cmpg-float v2, v15, v9

    if-gez v2, :cond_f

    move v2, v8

    goto :goto_3

    :cond_f
    move v2, v1

    .line 114
    :goto_3
    sget-boolean v9, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    if-eqz v9, :cond_15

    sget-object v9, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    if-eqz v9, :cond_15

    if-eqz v2, :cond_15

    sget-wide v9, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->lastSkipTime:J

    sub-long/2addr v11, v9

    cmp-long v2, v11, v5

    if-gez v2, :cond_15

    .line 115
    sget v2, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    .line 116
    invoke-static {v0}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->getScreenWidth(Landroid/view/View;)I

    move-result v5

    int-to-float v5, v5

    .line 117
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_10

    .line 118
    new-array v2, v7, [I

    .line 119
    invoke-virtual {v0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 120
    sget v5, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downX:F

    aget v2, v2, v1

    int-to-float v2, v2

    sub-float v2, v5, v2

    .line 121
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v5, v0

    .line 124
    :cond_10
    mul-float/2addr v4, v5

    cmpl-float v0, v2, v4

    if-lez v0, :cond_11

    move v0, v8

    goto :goto_4

    :cond_11
    move v0, v1

    .line 125
    :goto_4
    mul-float/2addr v5, v3

    cmpg-float v2, v2, v5

    if-gez v2, :cond_12

    move v2, v8

    goto :goto_5

    :cond_12
    move v2, v1

    .line 127
    :goto_5
    sget-boolean v3, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    if-eqz v3, :cond_13

    if-nez v0, :cond_14

    :cond_13
    sget-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    if-nez v0, :cond_15

    if-eqz v2, :cond_15

    .line 128
    :cond_14
    sget-object v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activePlayer:Ljava/lang/Object;

    sget-boolean v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->activeIsForward:Z

    invoke-static {v0, v1, v8}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->onDoubleTapSkip(Ljava/lang/Object;ZZ)V

    .line 129
    return v8

    .line 133
    :cond_15
    invoke-static {}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cancelCumulative()V

    .line 134
    return v1

    .line 137
    :cond_16
    const/4 v0, 0x3

    if-ne v2, v0, :cond_18

    .line 138
    sput-boolean v1, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->downIntercepted:Z

    .line 139
    sget-boolean v0, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cumulativeActive:Z

    if-eqz v0, :cond_17

    .line 140
    invoke-static {}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->cancelCumulative()V

    .line 142
    :cond_17
    return v1

    .line 145
    :cond_18
    return v1
.end method

.method private static updateOverlayViews(Ljava/lang/Object;ZI)V
    .locals 6

    .line 440
    if-nez p0, :cond_0

    return-void

    .line 442
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-static {v0, v1}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 443
    if-nez v0, :cond_1

    return-void

    .line 444
    :cond_1
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 445
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 446
    if-nez p0, :cond_2

    return-void

    .line 448
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 449
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " seconds"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 451
    const-string v1, "playAnimation"

    const/4 v2, 0x0

    const-string v3, "setProgress"

    const/4 v4, 0x0

    if-eqz p1, :cond_5

    .line 452
    :try_start_1
    const-string p1, "e"

    invoke-static {v0, p1}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 453
    if-eqz p1, :cond_3

    .line 454
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 455
    instance-of v5, p1, Landroid/widget/TextView;

    if-eqz v5, :cond_3

    .line 456
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 459
    :cond_3
    const-string p1, "c"

    invoke-static {v0, p1}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 460
    if-eqz p1, :cond_4

    .line 461
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 462
    if-eqz p0, :cond_4

    .line 464
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object p2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, v3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 465
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 467
    new-array p2, v4, [Ljava/lang/Object;

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 468
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 471
    :cond_4
    goto :goto_2

    .line 472
    :cond_5
    :try_start_3
    const-string p1, "d"

    invoke-static {v0, p1}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 473
    if-eqz p1, :cond_6

    .line 474
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 475
    instance-of v5, p1, Landroid/widget/TextView;

    if-eqz v5, :cond_6

    .line 476
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 479
    :cond_6
    const-string p1, "b"

    invoke-static {v0, p1}, Lcom/transsion/player/longvideo/ui/DoubleTapHelper;->findFieldInHierarchy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 480
    if-eqz p1, :cond_7

    .line 481
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 482
    if-eqz p0, :cond_7

    .line 484
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object p2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, v3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 485
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 486
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 487
    new-array p2, v4, [Ljava/lang/Object;

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    .line 488
    :catchall_1
    move-exception p0

    :goto_1
    nop

    .line 494
    :cond_7
    :goto_2
    goto :goto_3

    .line 492
    :catchall_2
    move-exception p0

    .line 493
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 495
    :goto_3
    return-void
.end method

.method private static kickAutoHideSafe(Ljava/lang/Object;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "app.patches.ui.PlayerControlsSyncHelper"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "kickAutoHide"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Object;

    aput-object v4, v3, v2

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
