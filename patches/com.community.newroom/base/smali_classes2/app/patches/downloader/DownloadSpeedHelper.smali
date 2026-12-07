.class public final Lapp/patches/downloader/DownloadSpeedHelper;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;,
        Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;,
        Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;,
        Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;,
        Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;,
        Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;,
        Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final CACHE_TTL_MS:J = 0x493e0L

.field private static final CHUNK_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final GROUP_LOADING_STATE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "*>;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_CACHE_ENTRIES:I = 0x48

.field private static final PREFETCH_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final RES_TAG_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 38
    nop

    .line 39
    const-string v0, "(?:\\(|\\b)(240|360|480|720|1080|1440|2160)[pP](?:\\)|\\b)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->RES_TAG_PATTERN:Ljava/util/regex/Pattern;

    .line 41
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 42
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    .line 44
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;

    .line 47
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 48
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_LOADING_STATE:Ljava/util/Map;

    .line 50
    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;

    const-string v1, "dl-ep-prefetch-"

    invoke-direct {v0, v1}, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->PREFETCH_POOL:Ljava/util/concurrent/ExecutorService;

    .line 51
    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;

    const-string v1, "dl-ep-chunk-"

    invoke-direct {v0, v1}, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CHUNK_POOL:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    return-void
.end method

.method static synthetic access$000(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[Z)Ljava/util/List;
    .locals 0

    .line 34
    invoke-static/range {p0 .. p9}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRange(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;
    .locals 0

    .line 34
    invoke-static {p0}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;
    .locals 0

    .line 34
    invoke-static/range {p0 .. p12}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchBlockInternal(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/tn/lib/net/bean/BaseDto;)Z
    .locals 0

    .line 34
    invoke-static {p0}, Lapp/patches/downloader/DownloadSpeedHelper;->isIncomplete(Lcom/tn/lib/net/bean/BaseDto;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V
    .locals 0

    .line 34
    invoke-static/range {p0 .. p12}, Lapp/patches/downloader/DownloadSpeedHelper;->storeBean(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V

    return-void
.end method

.method static synthetic access$600()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 34
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method private static buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    if-nez p0, :cond_0

    move-object p0, v1

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 234
    if-nez p9, :cond_1

    move-object p9, v1

    :cond_1
    invoke-virtual {p0, p9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 225
    return-object p0
.end method

.method private static buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;
    .locals 2

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loose|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static cancelStalePrefetches(Ljava/lang/String;I)V
    .locals 5

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 480
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "loose|"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 481
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 482
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 483
    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 484
    goto :goto_0

    .line 486
    :cond_2
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    .line 487
    if-eqz v1, :cond_4

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_4

    .line 488
    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->scheduled:Ljava/util/concurrent/Future;

    .line 489
    if-eqz v3, :cond_3

    .line 490
    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 492
    :cond_3
    sget-object v3, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 493
    iget-object v1, v1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 495
    :cond_4
    goto :goto_0

    .line 496
    :cond_5
    return-void
.end method

.method public static fetchBlockBlocking(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIII)",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation

    .line 789
    const/4 v12, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-static/range {v0 .. v12}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchBlockInternal(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object p0

    return-object p0
.end method

.method private static fetchBlockInternal(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIIIZ)",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation

    .line 807
    move/from16 v5, p5

    move/from16 v3, p7

    move/from16 v10, p10

    const/4 v11, 0x0

    if-nez p0, :cond_0

    .line 808
    return-object v11

    .line 810
    :cond_0
    if-eqz p12, :cond_1

    .line 811
    move-object/from16 v1, p1

    move/from16 v6, p9

    invoke-static {v1, v6}, Lapp/patches/downloader/DownloadSpeedHelper;->cancelStalePrefetches(Ljava/lang/String;I)V

    goto :goto_0

    .line 810
    :cond_1
    move-object/from16 v1, p1

    move/from16 v6, p9

    .line 813
    :goto_0
    const-string v0, "1"

    if-eqz p2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object/from16 v2, p2

    goto :goto_2

    :cond_3
    :goto_1
    move-object v2, v0

    .line 814
    :goto_2
    const/4 v4, 0x2

    const/4 v13, 0x1

    if-ne v3, v4, :cond_4

    if-lez v10, :cond_4

    move/from16 v4, p11

    if-lt v4, v10, :cond_5

    move v14, v13

    goto :goto_3

    :cond_4
    move/from16 v4, p11

    :cond_5
    const/4 v14, 0x0

    .line 815
    :goto_3
    if-ne v3, v13, :cond_6

    if-lez v5, :cond_6

    move/from16 v7, p6

    if-le v7, v5, :cond_7

    move v8, v13

    goto :goto_4

    :cond_6
    move/from16 v7, p6

    :cond_7
    const/4 v8, 0x0

    .line 816
    :goto_4
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    if-nez v14, :cond_8

    if-nez v8, :cond_8

    goto/16 :goto_11

    .line 820
    :cond_8
    if-eqz v14, :cond_9

    move v5, v10

    .line 821
    :cond_9
    if-eqz v14, :cond_a

    goto :goto_5

    :cond_a
    move v4, v7

    .line 822
    :goto_5
    new-instance v15, Ljava/util/ArrayList;

    const/4 v0, 0x3

    invoke-direct {v15, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 823
    nop

    :goto_6
    if-gt v5, v4, :cond_c

    .line 824
    add-int/lit8 v0, v5, 0x13

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 825
    filled-new-array {v5, v0}, [I

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 826
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x4

    if-lt v0, v2, :cond_b

    .line 827
    goto :goto_7

    .line 823
    :cond_b
    add-int/lit8 v5, v5, 0x14

    goto :goto_6

    .line 831
    :cond_c
    :goto_7
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v2, "0"

    if-eq v0, v13, :cond_1a

    if-nez p12, :cond_d

    move/from16 v17, v14

    move-object/from16 p3, v15

    const/16 p2, 0x0

    move-object v15, v2

    goto/16 :goto_e

    .line 873
    :cond_d
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 874
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 875
    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 876
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v0, v8, :cond_e

    .line 877
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    .line 878
    new-array v9, v13, [Lcom/tn/lib/net/bean/BaseDto;

    .line 879
    new-array v10, v13, [Z

    .line 880
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 881
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 882
    const/16 p2, 0x0

    sget-object v12, Lapp/patches/downloader/DownloadSpeedHelper;->CHUNK_POOL:Ljava/util/concurrent/ExecutorService;

    move/from16 v16, v0

    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;

    move-object/from16 v17, v7

    aget v7, v8, p2

    aget v8, v8, v13

    move-object/from16 p3, v17

    move/from16 v17, v14

    move-object/from16 v14, p3

    move-object v11, v4

    move-object v13, v5

    move-object/from16 p3, v15

    move/from16 v18, v16

    move/from16 v5, p8

    move-object v15, v2

    move v4, v3

    move/from16 v3, p4

    move-object v2, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;-><init>(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[Z)V

    invoke-interface {v12, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 876
    add-int/lit8 v0, v18, 0x1

    move-object/from16 v1, p1

    move/from16 v3, p7

    move/from16 v6, p9

    move-object v4, v11

    move-object v5, v13

    move-object v7, v14

    move-object v2, v15

    move/from16 v14, v17

    const/4 v11, 0x0

    const/4 v13, 0x1

    move-object/from16 v15, p3

    goto :goto_8

    .line 885
    :cond_e
    move-object v15, v2

    move-object v11, v4

    move-object v13, v5

    move/from16 v17, v14

    const/16 p2, 0x0

    move-object v14, v7

    .line 886
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 887
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 888
    nop

    .line 889
    move/from16 v0, p2

    move v4, v0

    const/4 v3, 0x0

    :goto_9
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_13

    .line 891
    :try_start_0
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/concurrent/Future;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0x23

    invoke-interface {v5, v7, v8, v6}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 892
    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Z

    aget-boolean v6, v6, p2

    if-eqz v6, :cond_f

    .line 893
    const/4 v0, 0x1

    .line 895
    :cond_f
    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Lcom/tn/lib/net/bean/BaseDto;

    aget-object v6, v6, p2

    .line 896
    if-nez v3, :cond_10

    if-eqz v6, :cond_10

    invoke-virtual {v6}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-virtual {v6}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_10

    .line 897
    move-object v3, v6

    .line 899
    :cond_10
    if-eqz v5, :cond_12

    .line 900
    move/from16 v6, p2

    :goto_a
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_12

    .line 901
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 902
    if-eqz v7, :cond_11

    invoke-static {v7}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    .line 903
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 900
    :cond_11
    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    .line 910
    :cond_12
    goto :goto_b

    .line 907
    :catchall_0
    move-exception v0

    .line 908
    nop

    .line 909
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "chunk future failed i="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "DL_SPEED"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 889
    :goto_b
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_9

    .line 912
    :cond_13
    if-nez v3, :cond_16

    .line 913
    move/from16 v0, p2

    :goto_c
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 914
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/tn/lib/net/bean/BaseDto;

    aget-object v1, v1, p2

    if-eqz v1, :cond_14

    .line 915
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tn/lib/net/bean/BaseDto;

    aget-object v3, v0, p2

    .line 916
    goto :goto_d

    .line 913
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 919
    :cond_15
    :goto_d
    return-object v3

    .line 921
    :cond_16
    if-eqz v17, :cond_17

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x1

    if-le v2, v4, :cond_17

    .line 922
    new-instance v2, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;-><init>(Lapp/patches/downloader/DownloadSpeedHelper$1;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 924
    :cond_17
    invoke-virtual {v3}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v2, v1}, Lcom/transsnet/downloader/bean/DownloadListBean;->setItems(Ljava/util/List;)V

    .line 925
    invoke-virtual {v3}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v1}, Lcom/transsnet/downloader/bean/DownloadListBean;->getPager()Lcom/transsion/moviedetailapi/bean/Pager;

    move-result-object v1

    .line 926
    if-eqz v1, :cond_18

    .line 927
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Lcom/transsion/moviedetailapi/bean/Pager;->setHasMore(Ljava/lang/Boolean;)V

    .line 929
    :cond_18
    if-eqz v0, :cond_19

    .line 930
    invoke-static {v3}, Lapp/patches/downloader/DownloadSpeedHelper;->markIncomplete(Lcom/tn/lib/net/bean/BaseDto;)V

    .line 932
    :cond_19
    return-object v3

    .line 831
    :cond_1a
    move/from16 v17, v14

    move-object/from16 p3, v15

    const/16 p2, 0x0

    move-object v15, v2

    .line 832
    :goto_e
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 833
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 834
    nop

    .line 835
    nop

    .line 836
    move/from16 v13, p2

    move v14, v13

    const/4 v12, 0x0

    :goto_f
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v14, v0, :cond_1f

    .line 837
    move-object/from16 v0, p3

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 838
    const/4 v4, 0x1

    new-array v8, v4, [Lcom/tn/lib/net/bean/BaseDto;

    .line 839
    new-array v9, v4, [Z

    .line 840
    aget v6, v1, p2

    aget v7, v1, v4

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p9

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRange(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[Z)Ljava/util/List;

    move-result-object v6

    .line 841
    aget-boolean v0, v9, p2

    if-eqz v0, :cond_1b

    .line 842
    const/4 v13, 0x1

    .line 844
    :cond_1b
    aget-object v0, v8, p2

    .line 845
    if-nez v12, :cond_1c

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 846
    move-object v12, v0

    .line 848
    :cond_1c
    if-eqz v6, :cond_1e

    .line 849
    move/from16 v0, p2

    :goto_10
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1e

    .line 850
    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 851
    if-eqz v1, :cond_1d

    invoke-static {v1}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 852
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 849
    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 836
    :cond_1e
    add-int/lit8 v14, v14, 0x1

    move-object/from16 p3, v18

    goto :goto_f

    .line 857
    :cond_1f
    if-eqz v12, :cond_22

    .line 858
    if-eqz v17, :cond_20

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x1

    if-le v0, v4, :cond_20

    .line 859
    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;

    const/4 v4, 0x0

    invoke-direct {v0, v4}, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;-><init>(Lapp/patches/downloader/DownloadSpeedHelper$1;)V

    invoke-static {v10, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 861
    :cond_20
    invoke-virtual {v12}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0, v10}, Lcom/transsnet/downloader/bean/DownloadListBean;->setItems(Ljava/util/List;)V

    .line 862
    invoke-virtual {v12}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getPager()Lcom/transsion/moviedetailapi/bean/Pager;

    move-result-object v0

    .line 863
    if-eqz v0, :cond_21

    .line 864
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/transsion/moviedetailapi/bean/Pager;->setHasMore(Ljava/lang/Boolean;)V

    .line 866
    :cond_21
    if-eqz v13, :cond_22

    .line 867
    invoke-static {v12}, Lapp/patches/downloader/DownloadSpeedHelper;->markIncomplete(Lcom/tn/lib/net/bean/BaseDto;)V

    .line 870
    :cond_22
    return-object v12

    .line 817
    :cond_23
    :goto_11
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    move/from16 v8, p8

    move/from16 v9, p9

    move v11, v4

    move v6, v7

    move/from16 v4, p4

    move/from16 v7, p7

    invoke-static/range {v0 .. v11}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v0

    return-object v0
.end method

.method private static fetchSubRange(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[Z)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "IIIIII[",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;[Z)",
            "Ljava/util/List<",
            "Lcom/transsion/moviedetailapi/DownloadItem;",
            ">;"
        }
    .end annotation

    .line 596
    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-static/range {v0 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[ZI)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[ZI)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "IIIIII[",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;[ZI)",
            "Ljava/util/List<",
            "Lcom/transsion/moviedetailapi/DownloadItem;",
            ">;"
        }
    .end annotation

    .line 611
    move/from16 v3, p3

    move/from16 v12, p6

    move/from16 v13, p7

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 612
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 613
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 614
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 615
    nop

    .line 616
    nop

    .line 617
    const-string v4, "1"

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 618
    const/16 v16, 0x0

    move-object v7, v2

    move-object v2, v4

    move v5, v12

    move/from16 v6, v16

    .line 620
    :goto_0
    if-gt v5, v13, :cond_1e

    const/16 v8, 0xc

    if-ge v6, v8, :cond_1e

    .line 621
    add-int/lit8 v17, v6, 0x1

    .line 622
    const/4 v6, 0x2

    if-ne v3, v6, :cond_0

    move v10, v5

    goto :goto_1

    :cond_0
    move/from16 v10, v16

    .line 623
    :goto_1
    if-ne v3, v6, :cond_1

    move v11, v13

    goto :goto_2

    :cond_1
    move/from16 v11, v16

    .line 624
    :goto_2
    const/4 v8, 0x1

    move v9, v5

    if-ne v3, v8, :cond_2

    goto :goto_3

    :cond_2
    move/from16 v5, v16

    .line 625
    :goto_3
    move/from16 v18, v6

    if-ne v3, v8, :cond_3

    move v6, v13

    goto :goto_4

    :cond_3
    move/from16 v6, v16

    .line 626
    :goto_4
    const/16 v3, 0x14

    move/from16 v8, p4

    move-object/from16 v23, v0

    move-object/from16 v21, v1

    move/from16 v20, v9

    move-object/from16 v22, v15

    move/from16 v14, v18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p5

    move-object/from16 v18, v4

    move-object v15, v7

    move/from16 v4, p2

    move/from16 v7, p3

    invoke-static/range {v0 .. v11}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v3

    .line 639
    if-eqz v3, :cond_18

    const-string v0, "0"

    invoke-virtual {v3}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {v3}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4

    move/from16 v6, v20

    move-object/from16 v10, v22

    move-object/from16 v11, v23

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 670
    :cond_4
    aget-object v0, p8, v16

    if-nez v0, :cond_5

    .line 671
    aput-object v3, p8, v16

    .line 673
    :cond_5
    invoke-virtual {v3}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    .line 674
    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v1

    .line 675
    if-nez v1, :cond_6

    move/from16 v3, v16

    goto :goto_5

    :cond_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    .line 676
    :goto_5
    nop

    .line 677
    nop

    .line 678
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 680
    const/4 v5, -0x1

    if-eqz v1, :cond_e

    .line 681
    move/from16 v6, v16

    move v8, v6

    :goto_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v6, v9, :cond_d

    .line 682
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 683
    if-nez v9, :cond_7

    .line 684
    move-object/from16 v10, v22

    move-object/from16 v11, v23

    goto :goto_7

    .line 686
    :cond_7
    invoke-virtual {v9}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v10

    .line 687
    if-le v10, v5, :cond_8

    .line 688
    move v5, v10

    .line 690
    :cond_8
    if-lez v10, :cond_9

    .line 691
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 692
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v15, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 694
    :cond_9
    if-ne v7, v14, :cond_b

    if-lez v10, :cond_b

    if-lt v10, v12, :cond_a

    if-le v10, v13, :cond_b

    .line 695
    move-object/from16 v10, v22

    move-object/from16 v11, v23

    goto :goto_7

    .line 694
    :cond_a
    move-object/from16 v10, v22

    move-object/from16 v11, v23

    goto :goto_7

    .line 697
    :cond_b
    invoke-static {v9}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v11, v23

    invoke-virtual {v11, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    .line 698
    move-object/from16 v10, v22

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 699
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 697
    :cond_c
    move-object/from16 v10, v22

    .line 681
    :goto_7
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    goto :goto_6

    :cond_d
    move-object/from16 v10, v22

    move-object/from16 v11, v23

    goto :goto_8

    .line 680
    :cond_e
    move-object/from16 v10, v22

    move-object/from16 v11, v23

    move/from16 v8, v16

    .line 704
    :goto_8
    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getPager()Lcom/transsion/moviedetailapi/bean/Pager;

    move-result-object v0

    .line 705
    if-eqz v0, :cond_f

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Pager;->getHasMore()Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_9

    :cond_f
    move/from16 v1, v16

    .line 706
    :goto_9
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Pager;->getNextPage()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_10
    const/4 v0, 0x0

    .line 707
    :goto_a
    if-eqz v1, :cond_11

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 708
    move-object/from16 v1, v21

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    if-lez v3, :cond_12

    .line 709
    nop

    .line 710
    move-object v2, v0

    move v3, v7

    move-object v0, v11

    move-object v7, v15

    move/from16 v6, v17

    move-object/from16 v4, v18

    move/from16 v5, v20

    move-object v15, v10

    goto/16 :goto_0

    .line 707
    :cond_11
    move-object/from16 v1, v21

    .line 712
    :cond_12
    if-ne v7, v14, :cond_14

    if-lez v8, :cond_14

    move/from16 v6, v20

    if-lt v5, v6, :cond_13

    if-ge v5, v13, :cond_13

    .line 713
    add-int/lit8 v5, v5, 0x1

    .line 714
    nop

    .line 715
    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 716
    move-object/from16 v0, v18

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 717
    move-object v2, v0

    move-object v4, v2

    move v3, v7

    move-object v0, v11

    move-object v7, v15

    move/from16 v6, v17

    move-object v15, v10

    goto/16 :goto_0

    .line 712
    :cond_13
    move-object/from16 v0, v18

    goto :goto_b

    :cond_14
    move-object/from16 v0, v18

    move/from16 v6, v20

    .line 719
    :goto_b
    const/4 v2, 0x1

    if-ne v7, v2, :cond_17

    if-lez v3, :cond_17

    if-lez v8, :cond_17

    .line 720
    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v8

    .line 721
    :cond_15
    sub-int v3, v13, v12

    add-int/2addr v3, v2

    .line 722
    if-lez v8, :cond_16

    add-int v5, v6, v8

    if-gt v5, v13, :cond_16

    invoke-virtual {v15}, Ljava/util/HashSet;->size()I

    move-result v2

    if-ge v2, v3, :cond_16

    invoke-virtual {v11}, Ljava/util/HashSet;->size()I

    move-result v2

    if-ge v2, v3, :cond_16

    .line 723
    nop

    .line 724
    nop

    .line 725
    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 726
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 727
    move-object v2, v0

    move-object v4, v2

    move v3, v7

    move-object v0, v11

    move-object v7, v15

    move/from16 v6, v17

    move-object v15, v10

    goto/16 :goto_0

    .line 729
    :cond_16
    move-object v12, v10

    goto/16 :goto_f

    .line 719
    :cond_17
    move-object v12, v10

    goto/16 :goto_f

    .line 639
    :cond_18
    move/from16 v6, v20

    move-object/from16 v10, v22

    move-object/from16 v11, v23

    const/4 v2, 0x1

    .line 640
    :goto_c
    move/from16 v0, p10

    if-ge v0, v14, :cond_1c

    if-le v13, v6, :cond_1c

    .line 641
    sub-int v1, v13, v6

    div-int/2addr v1, v14

    add-int v5, v6, v1

    .line 642
    add-int/2addr v0, v2

    move-object/from16 v1, p1

    move/from16 v4, p4

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move/from16 v19, v2

    move v3, v7

    move-object v12, v10

    move/from16 v2, p2

    move v10, v0

    move v7, v5

    move-object/from16 v0, p0

    move/from16 v5, p5

    invoke-static/range {v0 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[ZI)Ljava/util/List;

    move-result-object v14

    .line 643
    add-int/lit8 v6, v7, 0x1

    move/from16 v3, p3

    move v7, v13

    invoke-static/range {v0 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[ZI)Ljava/util/List;

    move-result-object v0

    .line 644
    if-eqz v14, :cond_1a

    .line 645
    move/from16 v1, v16

    :goto_d
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1a

    .line 646
    invoke-interface {v14, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 647
    if-eqz v2, :cond_19

    invoke-static {v2}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 648
    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 645
    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 652
    :cond_1a
    if-eqz v0, :cond_1f

    .line 653
    move/from16 v1, v16

    :goto_e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 654
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 655
    if-eqz v2, :cond_1b

    invoke-static {v2}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 656
    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 653
    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 640
    :cond_1c
    move-object/from16 v9, p9

    move/from16 v19, v2

    move-object v12, v10

    .line 662
    if-eqz v9, :cond_1d

    array-length v0, v9

    if-lez v0, :cond_1d

    .line 663
    aput-boolean v19, v9, v16

    .line 665
    :cond_1d
    aget-object v0, p8, v16

    if-nez v0, :cond_1f

    .line 666
    aput-object v3, p8, v16

    goto :goto_f

    .line 620
    :cond_1e
    move-object v12, v15

    .line 732
    :cond_1f
    :goto_f
    return-object v12
.end method

.method public static filterByTabResolution(Ljava/util/List;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;"
        }
    .end annotation

    .line 175
    if-eqz p0, :cond_c

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_c

    if-gtz p1, :cond_0

    goto/16 :goto_7

    .line 178
    :cond_0
    nop

    .line 179
    nop

    .line 180
    const/4 v0, 0x0

    move v2, v0

    move v3, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_4

    .line 181
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 182
    if-nez v4, :cond_1

    .line 183
    goto :goto_1

    .line 185
    :cond_1
    invoke-virtual {v4}, Lcom/transsion/baselib/db/download/DownloadBean;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/downloader/DownloadSpeedHelper;->parseResolutionFromName(Ljava/lang/String;)I

    move-result v4

    .line 186
    if-lez v4, :cond_3

    .line 187
    if-nez v3, :cond_2

    .line 188
    move v3, v4

    goto :goto_1

    .line 189
    :cond_2
    if-eq v4, v3, :cond_3

    .line 190
    nop

    .line 191
    goto :goto_2

    .line 180
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    move v1, v0

    .line 195
    :goto_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 196
    nop

    :goto_3
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_a

    .line 197
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 198
    if-nez v3, :cond_5

    .line 199
    goto :goto_6

    .line 201
    :cond_5
    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v4

    .line 202
    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/patches/downloader/DownloadSpeedHelper;->parseResolutionFromName(Ljava/lang/String;)I

    move-result v5

    .line 203
    if-eqz v1, :cond_6

    if-lez v5, :cond_7

    goto :goto_4

    :cond_6
    if-lez v4, :cond_8

    :cond_7
    goto :goto_5

    .line 204
    :cond_8
    :goto_4
    move v4, v5

    :goto_5
    if-ne v4, p1, :cond_9

    .line 205
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 196
    :cond_9
    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 208
    :cond_a
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_b

    .line 209
    return-object v2

    .line 211
    :cond_b
    return-object p0

    .line 176
    :cond_c
    :goto_7
    return-object p0
.end method

.method private static getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;
    .locals 4

    .line 249
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 250
    return-object v0

    .line 252
    :cond_0
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    .line 253
    if-nez v1, :cond_1

    .line 254
    return-object v0

    .line 256
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 257
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    return-object v0

    .line 260
    :cond_2
    return-object v1
.end method

.method private static invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIII)",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation

    .line 512
    const-string v2, " ep="

    const-string v3, " se="

    const-string v4, "api.g attempt="

    const-string v5, ".."

    const-string v6, "DL_SPEED"

    sget-object v0, Lvg/a;->a:Lvg/a$a;

    invoke-virtual {v0}, Lvg/a$a;->a()Ljava/lang/String;

    move-result-object v7

    .line 513
    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v8, p2

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "1"

    move-object v8, v0

    .line 514
    :goto_1
    if-lez p3, :cond_2

    move/from16 v9, p3

    goto :goto_2

    :cond_2
    const/16 v0, 0x14

    move v9, v0

    .line 515
    :goto_2
    nop

    .line 516
    const/4 v10, 0x0

    const/16 v16, 0x0

    move v11, v10

    move-object/from16 v17, v16

    :goto_3
    const/4 v0, 0x2

    if-ge v11, v0, :cond_d

    .line 518
    :try_start_0
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_13

    .line 519
    nop

    .line 528
    move v12, v11

    :try_start_1
    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v15, Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;

    invoke-direct {v15, v0}, Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;-><init>(Ljava/util/concurrent/CompletableFuture;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_12

    .line 519
    move/from16 v13, p10

    move/from16 v14, p11

    move-object/from16 v22, v2

    move-object/from16 v21, v3

    move-object/from16 v20, v4

    move-object/from16 v19, v5

    move-object/from16 v18, v6

    move-object v3, v7

    move-object v5, v8

    move v6, v9

    move v1, v10

    move/from16 p2, v12

    move-object/from16 v2, p0

    move-object/from16 v4, p1

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v12, p9

    :try_start_2
    invoke-interface/range {v2 .. v15}, Lqy/a;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/Integer;IIILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_11

    .line 533
    if-eqz v11, :cond_3

    :try_start_3
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "CoroutineSingletons"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 534
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0xa

    invoke-virtual {v0, v7, v8, v2}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v11

    .line 536
    :cond_3
    instance-of v0, v11, Lcom/tn/lib/net/bean/BaseDto;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_10

    const-string v2, "null"

    if-eqz v0, :cond_a

    .line 537
    :try_start_4
    check-cast v11, Lcom/tn/lib/net/bean/BaseDto;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    .line 538
    nop

    .line 539
    :try_start_5
    invoke-virtual {v11}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    .line 540
    if-eqz v0, :cond_4

    :try_start_6
    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v0

    goto :goto_4

    .line 558
    :catchall_0
    move-exception v0

    move/from16 v10, p2

    move/from16 v15, p5

    move/from16 v9, p7

    move/from16 v1, p8

    move-object/from16 p2, v3

    move-object/from16 v17, v11

    goto/16 :goto_11

    .line 540
    :cond_4
    move-object/from16 v0, v16

    .line 541
    :goto_4
    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_5

    :cond_5
    const/4 v4, -0x1

    .line 542
    :goto_5
    :try_start_7
    const-string v7, ""
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_b

    .line 543
    if-eqz v0, :cond_8

    :try_start_8
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_8

    .line 544
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 545
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 546
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    const-string v9, ":"

    const-string v10, "ep="

    if-eqz v7, :cond_6

    :try_start_9
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v1

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_6
    move-object v1, v2

    :goto_6
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " .. "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 547
    if-eqz v0, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/DownloadItem;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_7
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 549
    :cond_8
    :try_start_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "api.g a="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_b

    move/from16 v10, p2

    :try_start_b
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " res="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    move/from16 v1, p8

    :try_start_c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    move-object/from16 v8, v21

    :try_start_d
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    move/from16 v9, p7

    :try_start_e
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " p="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pos="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    move/from16 v15, p5

    :try_start_f
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    move-object/from16 v2, v19

    :try_start_10
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    move-object/from16 p2, v3

    move/from16 v3, p6

    :try_start_11
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    move-object/from16 v3, v22

    :try_start_12
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    move-object/from16 v19, v2

    :try_start_13
    const-string v2, " -> code="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 551
    invoke-virtual {v11}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " cnt="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    .line 549
    move-object/from16 v4, v18

    :try_start_14
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 552
    const-string v0, "0"

    invoke-virtual {v11}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v11}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    if-eqz v0, :cond_9

    .line 553
    return-object v11

    .line 555
    :cond_9
    move-object/from16 v17, v11

    move-object/from16 v7, v19

    move-object/from16 v2, v20

    move-object/from16 v19, v5

    goto/16 :goto_10

    .line 558
    :catchall_1
    move-exception v0

    goto :goto_d

    :catchall_2
    move-exception v0

    goto :goto_7

    :catchall_3
    move-exception v0

    move-object/from16 v19, v2

    :goto_7
    move-object/from16 v4, v18

    goto :goto_d

    :catchall_4
    move-exception v0

    move-object/from16 v19, v2

    goto :goto_9

    :catchall_5
    move-exception v0

    move-object/from16 v19, v2

    goto :goto_8

    :catchall_6
    move-exception v0

    goto :goto_8

    :catchall_7
    move-exception v0

    move/from16 v15, p5

    goto :goto_8

    :catchall_8
    move-exception v0

    move/from16 v15, p5

    move/from16 v9, p7

    :goto_8
    move-object/from16 p2, v3

    :goto_9
    move-object/from16 v4, v18

    goto :goto_c

    :catchall_9
    move-exception v0

    move/from16 v15, p5

    move/from16 v9, p7

    goto :goto_b

    :catchall_a
    move-exception v0

    goto :goto_a

    :catchall_b
    move-exception v0

    move/from16 v10, p2

    :goto_a
    move/from16 v15, p5

    move/from16 v9, p7

    move/from16 v1, p8

    :goto_b
    move-object/from16 p2, v3

    move-object/from16 v4, v18

    move-object/from16 v8, v21

    :goto_c
    move-object/from16 v3, v22

    :goto_d
    move-object/from16 v17, v11

    goto :goto_e

    :catchall_c
    move-exception v0

    move/from16 v10, p2

    move/from16 v15, p5

    move/from16 v9, p7

    move/from16 v1, p8

    move-object/from16 p2, v3

    move-object/from16 v4, v18

    move-object/from16 v8, v21

    move-object/from16 v3, v22

    :goto_e
    move-object/from16 v7, v19

    move-object/from16 v2, v20

    goto/16 :goto_12

    .line 556
    :cond_a
    move/from16 v10, p2

    move/from16 v15, p5

    move/from16 v9, p7

    move/from16 v1, p8

    move-object/from16 p2, v3

    move-object/from16 v4, v18

    move-object/from16 v7, v19

    move-object/from16 v8, v21

    move-object/from16 v3, v22

    :try_start_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_f

    move-object/from16 v18, v2

    move-object/from16 v2, v20

    :try_start_16
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_e

    move-object/from16 v19, v5

    :try_start_17
    const-string v5, " non-BaseDto raw="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v11, :cond_b

    move-object/from16 v5, v18

    goto :goto_f

    :cond_b
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    :goto_f
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_d

    .line 561
    :goto_10
    goto/16 :goto_15

    .line 558
    :catchall_d
    move-exception v0

    goto/16 :goto_14

    :catchall_e
    move-exception v0

    goto :goto_12

    :catchall_f
    move-exception v0

    move-object/from16 v19, v5

    move-object/from16 v2, v20

    goto/16 :goto_14

    :catchall_10
    move-exception v0

    move/from16 v10, p2

    move/from16 v15, p5

    move/from16 v9, p7

    move/from16 v1, p8

    move-object/from16 p2, v3

    :goto_11
    move-object/from16 v4, v18

    move-object/from16 v7, v19

    move-object/from16 v2, v20

    move-object/from16 v8, v21

    move-object/from16 v3, v22

    :goto_12
    move-object/from16 v19, v5

    goto :goto_14

    :catchall_11
    move-exception v0

    move/from16 v1, p8

    move v15, v8

    move v9, v10

    move-object/from16 v4, v18

    move-object/from16 v7, v19

    move-object/from16 v2, v20

    move-object/from16 v8, v21

    move/from16 v10, p2

    move-object/from16 p2, v3

    move-object/from16 v19, v5

    move-object/from16 v3, v22

    goto :goto_14

    :catchall_12
    move-exception v0

    move/from16 v15, p5

    move/from16 v1, p8

    move/from16 v13, p10

    move/from16 v14, p11

    move-object/from16 p2, v7

    move-object/from16 v19, v8

    move v10, v12

    move/from16 v12, p9

    goto :goto_13

    :catchall_13
    move-exception v0

    move/from16 v15, p5

    move/from16 v1, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v14, p11

    move-object/from16 p2, v7

    move-object/from16 v19, v8

    move v10, v11

    :goto_13
    move-object v8, v3

    move-object v7, v5

    move-object v3, v2

    move-object v2, v4

    move-object v4, v6

    move v6, v9

    move/from16 v9, p7

    .line 559
    :goto_14
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, " failed res="

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, ": "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    :goto_15
    if-nez v10, :cond_c

    .line 564
    const-wide/16 v20, 0xfa

    :try_start_18
    invoke-static/range {v20 .. v21}, Ljava/lang/Thread;->sleep(J)V
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_18 .. :try_end_18} :catch_0

    .line 568
    goto :goto_16

    .line 565
    :catch_0
    move-exception v0

    .line 566
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 567
    goto :goto_17

    .line 516
    :cond_c
    :goto_16
    add-int/lit8 v11, v10, 0x1

    move v9, v6

    move-object v5, v7

    const/4 v10, 0x0

    move-object/from16 v7, p2

    move-object v6, v4

    move-object v4, v2

    move-object v2, v3

    move-object v3, v8

    move-object/from16 v8, v19

    goto/16 :goto_3

    .line 571
    :cond_d
    :goto_17
    return-object v17
.end method

.method public static isGroupFinishedLoading(Ljava/lang/Object;)Z
    .locals 1

    .line 135
    if-nez p0, :cond_0

    .line 136
    const/4 p0, 0x0

    return p0

    .line 138
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_LOADING_STATE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 139
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isIncomplete(Lcom/tn/lib/net/bean/BaseDto;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "*>;)Z"
        }
    .end annotation

    .line 276
    if-nez p0, :cond_0

    .line 277
    const/4 p0, 0x1

    return p0

    .line 279
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;

    monitor-enter v0

    .line 280
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lapp/patches/downloader/DownloadSpeedHelper;->INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 281
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;
    .locals 3

    .line 575
    if-nez p0, :cond_0

    .line 576
    const-string p0, ""

    return-object p0

    .line 578
    :cond_0
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/DownloadItem;->getResourceId()Ljava/lang/String;

    move-result-object v0

    .line 579
    const-string v1, "|"

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 580
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 582
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/DownloadItem;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static markGroupLoading(Ljava/lang/Object;Z)V
    .locals 1

    .line 128
    if-nez p0, :cond_0

    .line 129
    return-void

    .line 131
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_LOADING_STATE:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    return-void
.end method

.method private static markIncomplete(Lcom/tn/lib/net/bean/BaseDto;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "*>;)V"
        }
    .end annotation

    .line 264
    if-nez p0, :cond_0

    .line 265
    return-void

    .line 267
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;

    monitor-enter v0

    .line 268
    :try_start_0
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->size()I

    move-result v1

    const/16 v2, 0x40

    if-lt v1, v2, :cond_1

    .line 269
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->clear()V

    .line 271
    :cond_1
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->INCOMPLETE_DTOS:Ljava/util/IdentityHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    monitor-exit v0

    .line 273
    return-void

    .line 272
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static onDtoReceived(Lcom/tn/lib/net/bean/BaseDto;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIII)V"
        }
    .end annotation

    .line 356
    if-eqz p0, :cond_2

    const-string v0, "0"

    invoke-virtual {p0}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 359
    :cond_0
    invoke-virtual {p0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/transsnet/downloader/bean/DownloadListBean;

    .line 360
    if-nez v1, :cond_1

    .line 361
    return-void

    .line 363
    :cond_1
    move-object v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move-object v2, v1

    move-object v1, p0

    invoke-static/range {v1 .. v13}, Lapp/patches/downloader/DownloadSpeedHelper;->storeBean(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V

    .line 364
    move-object v1, v2

    move-object v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-static/range {v1 .. v11}, Lapp/patches/downloader/DownloadSpeedHelper;->prefetchResolutions(Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIII)V

    .line 365
    return-void

    .line 357
    :cond_2
    :goto_0
    return-void
.end method

.method private static parseResolutionFromName(Ljava/lang/String;)I
    .locals 2

    .line 160
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 163
    :cond_0
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->RES_TAG_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 164
    nop

    .line 165
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 167
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 168
    :catchall_0
    move-exception v1

    .line 169
    :goto_1
    goto :goto_0

    .line 171
    :cond_1
    return v0

    .line 161
    :cond_2
    :goto_2
    return v0
.end method

.method private static prefetchResolutions(Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIII)V
    .locals 17

    .line 420
    if-eqz p1, :cond_10

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_8

    .line 423
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getResolutionList()Ljava/util/List;

    move-result-object v15

    .line 424
    if-eqz v15, :cond_f

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_7

    .line 427
    :cond_1
    if-eqz p2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move-object/from16 v10, p2

    goto :goto_1

    :cond_3
    :goto_0
    const-string v0, "1"

    move-object v10, v0

    .line 428
    :goto_1
    if-lez p3, :cond_4

    move/from16 v9, p3

    goto :goto_2

    :cond_4
    const/16 v0, 0x32

    move v9, v0

    .line 429
    :goto_2
    const/4 v0, 0x0

    move v11, v0

    :goto_3
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    if-ge v11, v0, :cond_e

    .line 430
    invoke-interface {v15, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    .line 431
    if-nez v0, :cond_5

    .line 432
    move/from16 v16, v11

    move-object/from16 p0, v15

    goto/16 :goto_6

    .line 434
    :cond_5
    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;->getResolution()I

    move-result v3

    .line 435
    if-gtz v3, :cond_6

    .line 436
    move/from16 v16, v11

    move-object/from16 p0, v15

    goto/16 :goto_6

    .line 438
    :cond_6
    move-object/from16 v1, p1

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v2, p8

    move/from16 v4, p9

    move/from16 v5, p10

    invoke-static/range {v1 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 439
    move v7, v8

    const/4 v0, 0x2

    const/4 v8, 0x0

    if-ne v7, v0, :cond_7

    .line 440
    const/4 v4, 0x2

    move-object/from16 v1, p1

    move/from16 v2, p8

    move/from16 v5, p9

    move/from16 v6, p10

    invoke-static/range {v1 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    goto :goto_4

    .line 441
    :cond_7
    const/4 v0, 0x1

    if-ne v7, v0, :cond_8

    const/4 v4, 0x1

    move-object/from16 v1, p1

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v2, p8

    invoke-static/range {v1 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    goto :goto_4

    :cond_8
    move-object/from16 v1, p1

    move-object v13, v8

    .line 442
    :goto_4
    invoke-static {v12}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object v0

    if-nez v0, :cond_d

    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v12}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 443
    move/from16 v16, v11

    move-object/from16 p0, v15

    goto/16 :goto_6

    .line 445
    :cond_9
    new-instance v14, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    move/from16 v2, p8

    invoke-direct {v14, v1, v2}, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;-><init>(Ljava/lang/String;I)V

    .line 446
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v12, v14}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 447
    move/from16 v16, v11

    move-object/from16 p0, v15

    goto :goto_6

    .line 449
    :cond_a
    if-eqz v13, :cond_b

    .line 450
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v13, v14}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    :cond_b
    :try_start_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->PREFETCH_POOL:Ljava/util/concurrent/ExecutorService;

    move-object v4, v0

    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move/from16 v5, p5

    move/from16 v6, p6

    move v8, v3

    move v3, v9

    move/from16 v16, v11

    move-object/from16 p0, v15

    move/from16 v11, p10

    move v9, v2

    move-object v15, v4

    move-object v2, v10

    move/from16 v4, p4

    move/from16 v10, p9

    :try_start_1
    invoke-direct/range {v0 .. v14}, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIILjava/lang/String;Ljava/lang/String;Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v10, v2

    move v9, v3

    :try_start_2
    invoke-interface {v15, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, v14, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->scheduled:Ljava/util/concurrent/Future;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 474
    goto :goto_6

    .line 468
    :catchall_0
    move-exception v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v10, v2

    move v9, v3

    goto :goto_5

    :catchall_2
    move-exception v0

    move/from16 v16, v11

    move-object/from16 p0, v15

    .line 469
    :goto_5
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v12, v14}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 470
    if-eqz v13, :cond_c

    .line 471
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v13, v14}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 473
    :cond_c
    iget-object v0, v14, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    goto :goto_6

    .line 442
    :cond_d
    move/from16 v16, v11

    move-object/from16 p0, v15

    .line 429
    :goto_6
    add-int/lit8 v11, v16, 0x1

    move-object/from16 v15, p0

    goto/16 :goto_3

    .line 476
    :cond_e
    return-void

    .line 425
    :cond_f
    :goto_7
    return-void

    .line 421
    :cond_10
    :goto_8
    return-void
.end method

.method private static putCache(Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;)V"
        }
    .end annotation

    .line 394
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    const/16 v1, 0x48

    if-lt v0, v1, :cond_2

    .line 395
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 396
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 397
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    invoke-virtual {v5, v2, v3}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->isExpired(J)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 398
    sget-object v5, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    :cond_0
    goto :goto_0

    .line 401
    :cond_1
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    if-lt v0, v1, :cond_2

    .line 402
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 405
    :cond_2
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, p1, v2, v3}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;-><init>(Lcom/tn/lib/net/bean/BaseDto;J)V

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    return-void
.end method

.method public static showLoading(Landroid/view/View;)V
    .locals 1

    .line 154
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 157
    :cond_0
    return-void
.end method

.method private static storeBean(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIII)V"
        }
    .end annotation

    .line 381
    if-lez p9, :cond_3

    invoke-static {p0}, Lapp/patches/downloader/DownloadSpeedHelper;->isIncomplete(Lcom/tn/lib/net/bean/BaseDto;)Z

    move-result p5

    if-nez p5, :cond_3

    invoke-virtual {p1}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object p5

    if-eqz p5, :cond_3

    invoke-virtual {p1}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 384
    :cond_0
    move p5, p11

    move-object p11, p3

    move p3, p10

    move p10, p4

    move p4, p9

    move p9, p8

    move p8, p7

    move p7, p6

    move p6, p12

    invoke-static/range {p2 .. p11}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 385
    move v0, p8

    move p8, p6

    move p6, p7

    move p7, v0

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadSpeedHelper;->putCache(Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V

    .line 386
    const/4 p1, 0x2

    if-ne p9, p1, :cond_1

    .line 387
    move p6, p5

    const/4 p5, 0x2

    move p7, p8

    invoke-static/range {p2 .. p7}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadSpeedHelper;->putCache(Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V

    goto :goto_0

    .line 388
    :cond_1
    const/4 p1, 0x1

    if-ne p9, p1, :cond_2

    .line 389
    const/4 p5, 0x1

    invoke-static/range {p2 .. p7}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadSpeedHelper;->putCache(Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V

    .line 391
    :cond_2
    :goto_0
    return-void

    .line 382
    :cond_3
    :goto_1
    return-void
.end method

.method public static syncLoadingView(Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 143
    if-nez p0, :cond_0

    .line 144
    return-void

    .line 146
    :cond_0
    invoke-static {p1}, Lapp/patches/downloader/DownloadSpeedHelper;->isGroupFinishedLoading(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 147
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 149
    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 151
    :goto_0
    return-void
.end method

.method public static tryGetCachedOrJoinBlocking(Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIII)",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation

    .line 296
    move p3, p9

    move-object p9, p1

    move p1, p8

    move p8, p2

    move p2, p7

    move p7, p6

    move p6, p5

    move p5, p4

    move p4, p10

    invoke-static/range {p0 .. p9}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object p8

    .line 297
    move v1, p6

    move p6, p4

    move p4, p5

    move p5, v1

    invoke-static {p8}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object p9

    .line 298
    if-eqz p9, :cond_0

    .line 299
    iget-object p0, p9, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    return-object p0

    .line 301
    :cond_0
    nop

    .line 302
    const/4 p9, 0x2

    const/4 p10, 0x0

    if-ne p7, p9, :cond_1

    .line 303
    move p4, p3

    const/4 p3, 0x2

    move p5, p6

    invoke-static/range {p0 .. p5}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 304
    :cond_1
    const/4 p3, 0x1

    if-ne p7, p3, :cond_2

    .line 305
    const/4 p3, 0x1

    invoke-static/range {p0 .. p5}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 304
    :cond_2
    move-object p0, p10

    .line 307
    :goto_0
    if-eqz p0, :cond_3

    .line 308
    invoke-static {p0}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object p1

    .line 309
    if-eqz p1, :cond_3

    .line 310
    iget-object p0, p1, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    return-object p0

    .line 313
    :cond_3
    sget-object p1, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    .line 314
    if-nez p1, :cond_4

    if-eqz p0, :cond_4

    .line 315
    sget-object p1, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    .line 317
    :cond_4
    if-eqz p1, :cond_9

    .line 319
    iget-object p2, p1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_7

    .line 320
    iget-object p2, p1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->scheduled:Ljava/util/concurrent/Future;

    .line 321
    if-eqz p2, :cond_5

    .line 322
    const/4 p3, 0x0

    invoke-interface {p2, p3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 324
    :cond_5
    sget-object p2, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p8, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 325
    if-eqz p0, :cond_6

    .line 326
    sget-object p2, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 328
    :cond_6
    iget-object p0, p1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {p0, p10}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 329
    return-object p10

    .line 332
    :cond_7
    :try_start_0
    iget-object p0, p1, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p2, 0x14

    invoke-virtual {p0, p2, p3, p1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/tn/lib/net/bean/BaseDto;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    if-eqz p0, :cond_8

    .line 334
    return-object p0

    .line 338
    :cond_8
    goto :goto_1

    .line 336
    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 337
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "join future failed key="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DL_SPEED"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    :cond_9
    :goto_1
    return-object p10
.end method
