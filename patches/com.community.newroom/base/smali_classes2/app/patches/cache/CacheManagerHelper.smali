.class public final Lapp/patches/cache/CacheManagerHelper;
.super Ljava/lang/Object;
.source "CacheManagerHelper.java"


# static fields
.field private static final ACTIVE_FILE_GRACE_MS:J = 0x493e0L

.field public static final ALIPLAYER_EXPIRE_MIN:J = 0x5a0L

.field public static final ALIPLAYER_FREE_STORAGE_MB:J = 0x200L

.field public static final ALIPLAYER_MAX_CAPACITY_MB:J = 0x100L

.field private static final AUTO_PRUNE_TARGET_BYTES:J = 0x10000000L

.field private static final AUTO_PRUNE_THRESHOLD_BYTES:J = 0x19000000L

.field private static final EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final INITIALIZED:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final KEY_LAST_PRUNE_MS:Ljava/lang/String; = "last_prune_ms"

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final PREFS_NAME:Ljava/lang/String; = "miku_cache_mgr"

.field private static final PRUNE_INTERVAL_MS:J = 0x1499700L

.field private static final PRUNING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final TRIM_MEMORY_TARGET_BYTES:J = 0xc800000L


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lapp/patches/cache/CacheManagerHelper;->MAIN_HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smclearAllCachesSync(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lapp/patches/cache/CacheManagerHelper;->clearAllCachesSync(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smpruneToTarget(Landroid/content/Context;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lapp/patches/cache/CacheManagerHelper;->pruneToTarget(Landroid/content/Context;J)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 44
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lapp/patches/cache/CacheManagerHelper;->INITIALIZED:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 45
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lapp/patches/cache/CacheManagerHelper;->PRUNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/cache/CacheManagerHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 47
    new-instance v0, Lapp/patches/cache/CacheManagerHelper$1;

    invoke-direct {v0}, Lapp/patches/cache/CacheManagerHelper$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/cache/CacheManagerHelper;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    return-void
.end method

.method public static applyAliPlayerGlobalConfig()V
    .locals 5

    .line 126
    :try_start_0
    const-string v0, "com.aliyun.player.AliPlayerGlobalSettings"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 127
    const-string v1, "setCacheFileClearConfig"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 128
    const-wide/16 v1, 0x5a0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-wide/16 v2, 0x100

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-wide/16 v3, 0x200

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    goto :goto_0

    .line 129
    :catchall_0
    move-exception v0

    .line 131
    :goto_0
    return-void
.end method

.method private static clearAllCachesSync(Landroid/content/Context;)V
    .locals 6

    .line 209
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "com.aliyun.player.AliPlayerGlobalSettings"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 210
    const-string v3, "clearCaches"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 211
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    goto :goto_0

    .line 212
    :catchall_0
    move-exception v2

    .line 214
    :goto_0
    invoke-static {}, Lapp/patches/cache/CacheManagerHelper;->applyAliPlayerGlobalConfig()V

    .line 218
    :try_start_1
    const-string v2, "com.bumptech.glide.Glide"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 219
    const-string v3, "get"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 220
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 221
    if-eqz v3, :cond_0

    .line 222
    const-string v4, "clearDiskCache"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 223
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 226
    :cond_0
    goto :goto_1

    .line 225
    :catchall_1
    move-exception v1

    .line 229
    :goto_1
    invoke-static {}, Lapp/patches/cache/CacheManagerHelper;->clearMedia3SimpleCacheIfOpen()Z

    move-result v1

    .line 233
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/cache/CacheManagerHelper;->deleteChildren(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 235
    goto :goto_2

    .line 234
    :catchall_2
    move-exception v2

    .line 237
    :goto_2
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/cache/CacheManagerHelper;->deleteChildren(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 239
    goto :goto_3

    .line 238
    :catchall_3
    move-exception v2

    .line 240
    :goto_3
    if-nez v1, :cond_2

    .line 242
    :try_start_4
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 243
    if-eqz p0, :cond_1

    .line 244
    new-instance v0, Ljava/io/File;

    const-string v1, "downloads"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lapp/patches/cache/CacheManagerHelper;->deleteChildren(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 247
    :cond_1
    goto :goto_4

    .line 246
    :catchall_4
    move-exception p0

    .line 249
    :cond_2
    :goto_4
    return-void
.end method

.method private static clearGlideMemory(Landroid/content/Context;)V
    .locals 2

    .line 297
    new-instance v0, Lapp/patches/cache/CacheManagerHelper$6;

    invoke-direct {v0, p0}, Lapp/patches/cache/CacheManagerHelper$6;-><init>(Landroid/content/Context;)V

    .line 312
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_0

    .line 313
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 315
    :cond_0
    sget-object p0, Lapp/patches/cache/CacheManagerHelper;->MAIN_HANDLER:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 317
    :goto_0
    return-void
.end method

.method private static clearMedia3SimpleCacheIfOpen()Z
    .locals 8

    .line 253
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "co.a"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 254
    const-string v2, "e"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 255
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 256
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 257
    if-nez v1, :cond_0

    .line 258
    return v0

    .line 260
    :cond_0
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 261
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "c"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 262
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 263
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 264
    if-nez v3, :cond_1

    .line 265
    monitor-exit v1

    return v0

    .line 267
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "g"

    new-array v6, v0, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 268
    new-array v5, v0, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 269
    instance-of v4, v3, Ljava/util/Collection;

    if-nez v4, :cond_2

    .line 270
    monitor-exit v1

    return v0

    .line 272
    :cond_2
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 273
    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 274
    if-eqz v5, :cond_3

    .line 275
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "b"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 276
    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 277
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_3

    .line 278
    check-cast v5, Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_3
    goto :goto_0

    .line 282
    :cond_4
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "e"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v0

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 283
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 285
    :try_start_2
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 287
    goto :goto_2

    .line 286
    :catchall_0
    move-exception v5

    .line 288
    :goto_2
    goto :goto_1

    .line 289
    :cond_5
    :try_start_3
    monitor-exit v1

    return v2

    .line 290
    :catchall_1
    move-exception v2

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 291
    :catchall_2
    move-exception v1

    .line 292
    return v0
.end method

.method public static clearSettingCaches(Landroid/app/Activity;)V
    .locals 3

    .line 180
    if-nez p0, :cond_0

    .line 181
    return-void

    .line 183
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 184
    invoke-static {v0}, Lapp/patches/cache/CacheManagerHelper;->clearGlideMemory(Landroid/content/Context;)V

    .line 185
    sget-object v1, Lapp/patches/cache/CacheManagerHelper;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lapp/patches/cache/CacheManagerHelper$5;

    invoke-direct {v2, v0, p0}, Lapp/patches/cache/CacheManagerHelper$5;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 204
    return-void
.end method

.method private static collectFiles(Ljava/io/File;Ljava/util/List;)J
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)J"
        }
    .end annotation

    .line 394
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    .line 397
    :cond_0
    nop

    .line 398
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 399
    if-nez p0, :cond_1

    .line 400
    return-wide v0

    .line 402
    :cond_1
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, p0, v3

    .line 403
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 404
    invoke-static {v4, p1}, Lapp/patches/cache/CacheManagerHelper;->collectFiles(Ljava/io/File;Ljava/util/List;)J

    move-result-wide v4

    add-long/2addr v0, v4

    goto :goto_1

    .line 405
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 406
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v0, v5

    .line 407
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 402
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 410
    :cond_4
    return-wide v0

    .line 395
    :cond_5
    :goto_2
    return-wide v0
.end method

.method private static deleteChildren(Ljava/io/File;)V
    .locals 3

    .line 436
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 439
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 440
    if-nez p0, :cond_1

    .line 441
    return-void

    .line 443
    :cond_1
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 444
    invoke-static {v2}, Lapp/patches/cache/CacheManagerHelper;->deleteRecursively(Ljava/io/File;)V

    .line 443
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 446
    :cond_2
    return-void

    .line 437
    :cond_3
    :goto_1
    return-void
.end method

.method private static deleteRecursively(Ljava/io/File;)V
    .locals 4

    .line 449
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 452
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 453
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 454
    if-eqz v0, :cond_1

    .line 455
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 456
    invoke-static {v3}, Lapp/patches/cache/CacheManagerHelper;->deleteRecursively(Ljava/io/File;)V

    .line 455
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 461
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 463
    goto :goto_1

    .line 462
    :catchall_0
    move-exception p0

    .line 464
    :goto_1
    return-void

    .line 450
    :cond_2
    :goto_2
    return-void
.end method

.method private static dirSizeBytes(Ljava/io/File;)J
    .locals 6

    .line 414
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    .line 417
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 418
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 420
    :cond_1
    nop

    .line 421
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 422
    if-nez p0, :cond_2

    .line 423
    return-wide v0

    .line 425
    :cond_2
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v4, p0, v3

    .line 426
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 427
    invoke-static {v4}, Lapp/patches/cache/CacheManagerHelper;->dirSizeBytes(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    goto :goto_1

    .line 428
    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 429
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    add-long/2addr v0, v4

    .line 425
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 432
    :cond_5
    return-wide v0

    .line 415
    :cond_6
    :goto_2
    return-wide v0
.end method

.method public static getCacheSizeBytes(Landroid/content/Context;)J
    .locals 4

    .line 137
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    .line 138
    return-wide v0

    .line 140
    :cond_0
    nop

    .line 141
    invoke-static {p0}, Lapp/patches/cache/CacheManagerHelper;->getManagedCacheDirs(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 142
    invoke-static {v2}, Lapp/patches/cache/CacheManagerHelper;->dirSizeBytes(Ljava/io/File;)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 143
    goto :goto_0

    .line 144
    :cond_1
    return-wide v0
.end method

.method private static getManagedCacheDirs(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 320
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 322
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 323
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 324
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    :cond_0
    goto :goto_0

    .line 326
    :catchall_0
    move-exception v1

    .line 329
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v1

    .line 330
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 331
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 334
    :cond_1
    goto :goto_1

    .line 333
    :catchall_1
    move-exception v1

    .line 336
    :goto_1
    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 337
    if-eqz p0, :cond_2

    .line 338
    new-instance v1, Ljava/io/File;

    const-string v2, "downloads"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 340
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 344
    :cond_2
    goto :goto_2

    .line 343
    :catchall_2
    move-exception p0

    .line 345
    :goto_2
    return-object v0
.end method

.method public static initCachePolicy(Landroid/content/Context;)V
    .locals 3

    .line 63
    if-nez p0, :cond_0

    .line 64
    return-void

    .line 66
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 67
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 68
    :cond_1
    nop

    .line 70
    :goto_0
    invoke-static {}, Lapp/patches/cache/CacheManagerHelper;->applyAliPlayerGlobalConfig()V

    .line 72
    sget-object v0, Lapp/patches/cache/CacheManagerHelper;->INITIALIZED:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_2

    .line 73
    return-void

    .line 76
    :cond_2
    sget-object v0, Lapp/patches/cache/CacheManagerHelper;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/patches/cache/CacheManagerHelper$2;

    invoke-direct {v1, p0}, Lapp/patches/cache/CacheManagerHelper$2;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 95
    return-void
.end method

.method public static onTrimMemory(Landroid/content/Context;I)V
    .locals 1

    .line 101
    if-eqz p0, :cond_2

    const/16 v0, 0xf

    if-ge p1, v0, :cond_0

    goto :goto_1

    .line 104
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 105
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 106
    :cond_1
    nop

    .line 107
    :goto_0
    sget-object p1, Lapp/patches/cache/CacheManagerHelper;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lapp/patches/cache/CacheManagerHelper$3;

    invoke-direct {v0, p0}, Lapp/patches/cache/CacheManagerHelper$3;-><init>(Landroid/content/Context;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 119
    return-void

    .line 102
    :cond_2
    :goto_1
    return-void
.end method

.method private static pruneToTarget(Landroid/content/Context;J)V
    .locals 9

    .line 349
    sget-object v0, Lapp/patches/cache/CacheManagerHelper;->PRUNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 350
    return-void

    .line 353
    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 354
    nop

    .line 355
    invoke-static {p0}, Lapp/patches/cache/CacheManagerHelper;->getManagedCacheDirs(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v3, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 356
    invoke-static {v1, v0}, Lapp/patches/cache/CacheManagerHelper;->collectFiles(Ljava/io/File;Ljava/util/List;)J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-long/2addr v3, v5

    .line 357
    goto :goto_0

    .line 358
    :cond_1
    cmp-long p0, v3, p1

    if-gtz p0, :cond_2

    .line 389
    sget-object p0, Lapp/patches/cache/CacheManagerHelper;->PRUNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 359
    return-void

    .line 361
    :cond_2
    :try_start_1
    new-instance p0, Lapp/patches/cache/CacheManagerHelper$7;

    invoke-direct {p0}, Lapp/patches/cache/CacheManagerHelper$7;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 367
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0x493e0

    sub-long/2addr v5, v7

    .line 368
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 369
    cmp-long v1, v3, p1

    if-gtz v1, :cond_4

    .line 370
    goto :goto_2

    .line 372
    :cond_4
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 373
    const-string v7, "cached_content_index"

    invoke-virtual {v1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, ".uid"

    .line 374
    invoke-virtual {v1, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, ".lock"

    .line 375
    invoke-virtual {v1, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "journal"

    .line 376
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "journal.tmp"

    .line 377
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 378
    goto :goto_1

    .line 380
    :cond_5
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_6

    .line 381
    goto :goto_1

    .line 383
    :cond_6
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 384
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_7

    .line 385
    sub-long/2addr v3, v7

    .line 387
    :cond_7
    goto :goto_1

    .line 389
    :cond_8
    :goto_2
    sget-object p0, Lapp/patches/cache/CacheManagerHelper;->PRUNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 390
    nop

    .line 391
    return-void

    .line 389
    :catchall_0
    move-exception p0

    sget-object p1, Lapp/patches/cache/CacheManagerHelper;->PRUNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 390
    throw p0
.end method

.method public static refreshSettingCacheSize(Landroid/app/Activity;)V
    .locals 3

    .line 151
    if-nez p0, :cond_0

    .line 152
    return-void

    .line 154
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 155
    sget-object v1, Lapp/patches/cache/CacheManagerHelper;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lapp/patches/cache/CacheManagerHelper$4;

    invoke-direct {v2, v0, p0}, Lapp/patches/cache/CacheManagerHelper$4;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 174
    return-void
.end method
