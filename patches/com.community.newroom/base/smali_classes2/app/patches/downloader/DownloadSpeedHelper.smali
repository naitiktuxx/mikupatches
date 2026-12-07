.class public final Lapp/patches/downloader/DownloadSpeedHelper;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;,
        Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;,
        Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;,
        Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;,
        Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;,
        Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;
    }
.end annotation


# static fields
.field private static final ACTIVE_FOREGROUND_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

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

.field private static final IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/CompletableFuture<",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private static final MAX_CACHE_ENTRIES:I = 0x48

.field private static final PREFETCH_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final RES_TAG_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 43
    nop

    .line 44
    const-string v0, "(?:\\(|\\b)(240|360|480|720|1080|1440|2160)[pP](?:\\)|\\b)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->RES_TAG_PATTERN:Ljava/util/regex/Pattern;

    .line 46
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 47
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    .line 50
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 51
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_LOADING_STATE:Ljava/util/Map;

    .line 53
    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;

    const-string v1, "dl-ep-prefetch-"

    invoke-direct {v0, v1}, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->PREFETCH_POOL:Ljava/util/concurrent/ExecutorService;

    .line 54
    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;

    const-string v1, "dl-ep-chunk-"

    invoke-direct {v0, v1}, Lapp/patches/downloader/DownloadSpeedHelper$PoolThreadFactory;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CHUNK_POOL:Ljava/util/concurrent/ExecutorService;

    .line 55
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->ACTIVE_FOREGROUND_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    return-void
.end method

.method static synthetic access$000(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;)Ljava/util/List;
    .locals 0

    .line 39
    invoke-static/range {p0 .. p8}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRange(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 39
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->ACTIVE_FOREGROUND_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$200(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;
    .locals 0

    .line 39
    invoke-static/range {p0 .. p12}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchBlockInternal(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V
    .locals 0

    .line 39
    invoke-static/range {p0 .. p12}, Lapp/patches/downloader/DownloadSpeedHelper;->storeBean(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V

    return-void
.end method

.method static synthetic access$400()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 39
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method private static buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 313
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

    .line 322
    if-nez p9, :cond_1

    move-object p9, v1

    :cond_1
    invoke-virtual {p0, p9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 313
    return-object p0
.end method

.method private static buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;
    .locals 2

    .line 332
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

.method private static dp(Landroid/view/View;F)I
    .locals 1

    .line 150
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 153
    :cond_0
    nop

    .line 154
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 153
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 151
    :cond_1
    :goto_0
    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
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

    .line 795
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

    move-result-object v0

    return-object v0
.end method

.method private static fetchBlockInternal(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;
    .locals 21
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

    .line 813
    move/from16 v0, p5

    move/from16 v10, p7

    move/from16 v11, p10

    const/4 v12, 0x0

    if-nez p0, :cond_0

    .line 814
    return-object v12

    .line 816
    :cond_0
    if-eqz p12, :cond_1

    .line 817
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->ACTIVE_FOREGROUND_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 819
    :cond_1
    const-string v1, "1"

    if-eqz p2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    move-object/from16 v3, p2

    goto :goto_1

    :cond_3
    :goto_0
    move-object v3, v1

    .line 820
    :goto_1
    const/4 v2, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-ne v10, v2, :cond_4

    if-lez v11, :cond_4

    move/from16 v15, p11

    if-lt v15, v11, :cond_5

    move/from16 v16, v14

    goto :goto_2

    :cond_4
    move/from16 v15, p11

    :cond_5
    move/from16 v16, v13

    .line 821
    :goto_2
    if-ne v10, v14, :cond_6

    if-lez v0, :cond_6

    move/from16 v7, p6

    if-le v7, v0, :cond_7

    move v2, v14

    goto :goto_3

    :cond_6
    move/from16 v7, p6

    :cond_7
    move v2, v13

    .line 822
    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    if-nez v16, :cond_8

    if-nez v2, :cond_8

    goto/16 :goto_14

    .line 826
    :cond_8
    if-eqz v16, :cond_9

    goto :goto_4

    :cond_9
    move v11, v0

    .line 827
    :goto_4
    if-eqz v16, :cond_a

    move v7, v15

    .line 828
    :cond_a
    new-instance v15, Ljava/util/ArrayList;

    const/4 v0, 0x6

    invoke-direct {v15, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 829
    nop

    :goto_5
    if-gt v11, v7, :cond_c

    .line 830
    add-int/lit8 v0, v11, 0x9

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 831
    filled-new-array {v11, v0}, [I

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 832
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_b

    .line 833
    goto :goto_6

    .line 829
    :cond_b
    add-int/lit8 v11, v11, 0xa

    goto :goto_5

    .line 837
    :cond_c
    :goto_6
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v11, "0"

    if-eq v0, v14, :cond_1b

    if-nez p12, :cond_d

    goto/16 :goto_f

    .line 881
    :cond_d
    new-instance v9, Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v9, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 882
    new-instance v8, Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 883
    move v7, v13

    :goto_7
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v7, v0, :cond_e

    .line 884
    invoke-virtual {v15, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 885
    new-array v6, v14, [Lcom/tn/lib/net/bean/BaseDto;

    .line 886
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 887
    sget-object v5, Lapp/patches/downloader/DownloadSpeedHelper;->CHUNK_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;

    aget v17, v0, v13

    aget v18, v0, v14

    move-object v0, v4

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p4

    move-object v14, v4

    move/from16 v4, p7

    move-object v12, v5

    move/from16 v5, p8

    move-object/from16 v19, v6

    move/from16 v6, p9

    move/from16 v20, v7

    move/from16 v7, v17

    move-object v13, v8

    move/from16 v8, v18

    move-object v10, v9

    move-object/from16 v9, v19

    invoke-direct/range {v0 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;-><init>(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;)V

    invoke-interface {v12, v14}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 883
    add-int/lit8 v7, v20, 0x1

    move-object v9, v10

    move-object v8, v13

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    move/from16 v10, p7

    goto :goto_7

    .line 890
    :cond_e
    move-object v13, v8

    move-object v10, v9

    .line 891
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 892
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 893
    nop

    .line 894
    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_14

    .line 896
    :try_start_0
    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/concurrent/Future;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0x2d

    invoke-interface {v5, v7, v8, v6}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 897
    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Lcom/tn/lib/net/bean/BaseDto;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    .line 898
    if-eqz v6, :cond_10

    invoke-virtual {v6}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-virtual {v6}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_f

    goto :goto_9

    .line 900
    :cond_f
    if-nez v4, :cond_11

    .line 901
    move-object v4, v6

    goto :goto_a

    .line 899
    :cond_10
    :goto_9
    const/4 v0, 0x1

    .line 903
    :cond_11
    :goto_a
    if-eqz v5, :cond_13

    .line 904
    const/4 v6, 0x0

    :goto_b
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_13

    .line 905
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 906
    if-eqz v7, :cond_12

    invoke-static {v7}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    .line 907
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 904
    :cond_12
    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    .line 914
    :cond_13
    goto :goto_c

    .line 911
    :catchall_0
    move-exception v0

    .line 912
    nop

    .line 913
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "chunk future failed i="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "DL_SPEED"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 894
    :goto_c
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8

    .line 916
    :cond_14
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    if-eqz v0, :cond_15

    .line 917
    const/4 v1, 0x0

    return-object v1

    .line 919
    :cond_15
    if-nez v4, :cond_18

    .line 920
    const/4 v0, 0x0

    :goto_d
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 921
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/tn/lib/net/bean/BaseDto;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    if-eqz v1, :cond_16

    .line 922
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tn/lib/net/bean/BaseDto;

    aget-object v4, v0, v2

    .line 923
    goto :goto_e

    .line 920
    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 926
    :cond_17
    :goto_e
    return-object v4

    .line 928
    :cond_18
    if-eqz v16, :cond_19

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_19

    .line 929
    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;

    invoke-direct {v0}, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 931
    :cond_19
    invoke-virtual {v4}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0, v1}, Lcom/transsnet/downloader/bean/DownloadListBean;->setItems(Ljava/util/List;)V

    .line 932
    invoke-virtual {v4}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getPager()Lcom/transsion/moviedetailapi/bean/Pager;

    move-result-object v0

    .line 933
    if-eqz v0, :cond_1a

    .line 934
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/transsion/moviedetailapi/bean/Pager;->setHasMore(Ljava/lang/Boolean;)V

    .line 936
    :cond_1a
    return-object v4

    .line 838
    :cond_1b
    :goto_f
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 839
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 840
    nop

    .line 841
    nop

    .line 842
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->ACTIVE_FOREGROUND_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12

    .line 843
    const/4 v8, 0x0

    const/4 v14, 0x0

    const/16 v18, 0x0

    :goto_10
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v8, v0, :cond_22

    .line 844
    if-nez p12, :cond_1c

    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->ACTIVE_FOREGROUND_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, v12

    if-eqz v0, :cond_1c

    .line 845
    const/4 v1, 0x0

    return-object v1

    .line 847
    :cond_1c
    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 848
    const/4 v1, 0x1

    new-array v7, v1, [Lcom/tn/lib/net/bean/BaseDto;

    .line 849
    const/4 v2, 0x0

    aget v6, v0, v2

    aget v19, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p9

    move-object/from16 v20, v7

    move/from16 v7, v19

    move/from16 v19, v8

    move-object/from16 v8, v20

    invoke-static/range {v0 .. v8}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRange(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;)Ljava/util/List;

    move-result-object v0

    .line 850
    const/4 v7, 0x0

    aget-object v1, v20, v7

    .line 851
    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-virtual {v1}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1d

    goto :goto_11

    .line 853
    :cond_1d
    if-nez v14, :cond_1f

    .line 854
    move-object v14, v1

    goto :goto_12

    .line 852
    :cond_1e
    :goto_11
    const/16 v18, 0x1

    .line 856
    :cond_1f
    :goto_12
    if-eqz v0, :cond_21

    .line 857
    move v1, v7

    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 858
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 859
    if-eqz v2, :cond_20

    invoke-static {v2}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 860
    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 857
    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 843
    :cond_21
    add-int/lit8 v8, v19, 0x1

    goto :goto_10

    .line 865
    :cond_22
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    if-eqz v18, :cond_23

    .line 866
    const/4 v1, 0x0

    return-object v1

    .line 868
    :cond_23
    if-eqz v14, :cond_25

    .line 869
    if-eqz v16, :cond_24

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_24

    .line 870
    new-instance v0, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;

    invoke-direct {v0}, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;-><init>()V

    invoke-static {v9, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 872
    :cond_24
    invoke-virtual {v14}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0, v9}, Lcom/transsnet/downloader/bean/DownloadListBean;->setItems(Ljava/util/List;)V

    .line 873
    invoke-virtual {v14}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getPager()Lcom/transsion/moviedetailapi/bean/Pager;

    move-result-object v0

    .line 874
    if-eqz v0, :cond_25

    .line 875
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/transsion/moviedetailapi/bean/Pager;->setHasMore(Ljava/lang/Boolean;)V

    .line 878
    :cond_25
    return-object v14

    .line 823
    :cond_26
    :goto_14
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    invoke-static/range {v1 .. v12}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v0

    return-object v0
.end method

.method private static fetchSubRange(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "IIIIII[",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/transsion/moviedetailapi/DownloadItem;",
            ">;"
        }
    .end annotation

    .line 604
    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;I)Ljava/util/List;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "IIIIII[",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/transsion/moviedetailapi/DownloadItem;",
            ">;"
        }
    .end annotation

    .line 618
    move/from16 v12, p3

    move/from16 v13, p6

    move/from16 v14, p7

    move/from16 v15, p9

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 619
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 620
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 621
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 622
    nop

    .line 623
    nop

    .line 624
    const-string v7, "1"

    invoke-virtual {v9, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 625
    const/16 v16, 0x0

    move-object v5, v7

    move v6, v13

    move/from16 v0, v16

    .line 627
    :goto_0
    if-gt v6, v14, :cond_1e

    const/16 v1, 0xc

    if-ge v0, v1, :cond_1e

    .line 628
    add-int/lit8 v17, v0, 0x1

    .line 629
    const/4 v4, 0x2

    if-ne v12, v4, :cond_0

    move/from16 v18, v6

    goto :goto_1

    :cond_0
    move/from16 v18, v16

    .line 630
    :goto_1
    if-ne v12, v4, :cond_1

    move/from16 v19, v14

    goto :goto_2

    :cond_1
    move/from16 v19, v16

    .line 631
    :goto_2
    const/4 v3, 0x1

    if-ne v12, v3, :cond_2

    move/from16 v20, v6

    goto :goto_3

    :cond_2
    move/from16 v20, v16

    .line 632
    :goto_3
    if-ne v12, v3, :cond_3

    move/from16 v21, v14

    goto :goto_4

    :cond_3
    move/from16 v21, v16

    .line 633
    :goto_4
    const/16 v22, 0xa

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v5

    move v15, v3

    move/from16 v3, v22

    move v15, v4

    move/from16 v4, p2

    move-object/from16 v23, v5

    move/from16 v5, v20

    move/from16 v24, v6

    move/from16 v6, v21

    move-object/from16 v25, v7

    move/from16 v7, p3

    move-object v15, v8

    move/from16 v8, p4

    move-object/from16 v26, v9

    move/from16 v9, p5

    move-object/from16 v27, v10

    move/from16 v10, v18

    move-object/from16 v28, v11

    move/from16 v11, v19

    invoke-static/range {v0 .. v11}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v0

    .line 646
    if-eqz v0, :cond_18

    const-string v1, "0"

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    move/from16 v8, v24

    move-object/from16 v10, v27

    move-object/from16 v11, v28

    const/4 v2, 0x1

    goto/16 :goto_b

    .line 676
    :cond_4
    aget-object v1, p8, v16

    if-nez v1, :cond_5

    .line 677
    aput-object v0, p8, v16

    .line 679
    :cond_5
    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    .line 680
    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v1

    .line 681
    if-nez v1, :cond_6

    move/from16 v2, v16

    goto :goto_5

    :cond_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 682
    :goto_5
    nop

    .line 683
    nop

    .line 684
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 686
    const/4 v4, -0x1

    if-eqz v1, :cond_e

    .line 687
    move/from16 v5, v16

    move v6, v5

    :goto_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_d

    .line 688
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 689
    if-nez v7, :cond_7

    .line 690
    move-object/from16 v10, v27

    move-object/from16 v11, v28

    goto :goto_7

    .line 692
    :cond_7
    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v8

    .line 693
    if-le v8, v4, :cond_8

    .line 694
    move v4, v8

    .line 696
    :cond_8
    if-lez v8, :cond_9

    .line 697
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 698
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 700
    :cond_9
    const/4 v9, 0x2

    if-ne v12, v9, :cond_b

    if-lez v8, :cond_b

    if-lt v8, v13, :cond_a

    if-le v8, v14, :cond_b

    .line 701
    move-object/from16 v10, v27

    move-object/from16 v11, v28

    goto :goto_7

    .line 700
    :cond_a
    move-object/from16 v10, v27

    move-object/from16 v11, v28

    goto :goto_7

    .line 703
    :cond_b
    invoke-static {v7}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v10, v27

    invoke-virtual {v10, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 704
    move-object/from16 v11, v28

    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 705
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 703
    :cond_c
    move-object/from16 v11, v28

    .line 687
    :goto_7
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    goto :goto_6

    :cond_d
    move-object/from16 v10, v27

    move-object/from16 v11, v28

    goto :goto_8

    .line 686
    :cond_e
    move-object/from16 v10, v27

    move-object/from16 v11, v28

    move/from16 v6, v16

    .line 710
    :goto_8
    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getPager()Lcom/transsion/moviedetailapi/bean/Pager;

    move-result-object v0

    .line 711
    if-eqz v0, :cond_f

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Pager;->getHasMore()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_9

    :cond_f
    move/from16 v1, v16

    .line 712
    :goto_9
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Pager;->getNextPage()Ljava/lang/String;

    move-result-object v5

    goto :goto_a

    :cond_10
    const/4 v5, 0x0

    .line 713
    :goto_a
    if-eqz v1, :cond_11

    if-eqz v5, :cond_11

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_11

    move-object/from16 v7, v23

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_11

    .line 714
    move-object/from16 v7, v26

    invoke-virtual {v7, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    if-lez v6, :cond_12

    .line 715
    nop

    .line 716
    move-object v9, v7

    move-object v8, v15

    move/from16 v0, v17

    move/from16 v6, v24

    move-object/from16 v7, v25

    move/from16 v15, p9

    goto/16 :goto_0

    .line 713
    :cond_11
    move-object/from16 v7, v26

    .line 718
    :cond_12
    if-eqz v0, :cond_13

    if-nez v1, :cond_13

    .line 719
    goto/16 :goto_e

    .line 721
    :cond_13
    const/4 v0, 0x2

    if-ne v12, v0, :cond_14

    if-lez v6, :cond_14

    move/from16 v8, v24

    if-lt v4, v8, :cond_15

    if-ge v4, v14, :cond_15

    .line 722
    add-int/lit8 v6, v4, 0x1

    .line 723
    nop

    .line 724
    invoke-virtual {v7}, Ljava/util/HashSet;->clear()V

    .line 725
    move-object/from16 v0, v25

    invoke-virtual {v7, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 726
    move-object v5, v0

    move-object v9, v7

    move-object v8, v15

    move/from16 v15, p9

    move-object v7, v5

    move/from16 v0, v17

    goto/16 :goto_0

    .line 721
    :cond_14
    move/from16 v8, v24

    :cond_15
    move-object/from16 v0, v25

    .line 728
    const/4 v1, 0x1

    if-ne v12, v1, :cond_1e

    if-lez v2, :cond_1e

    if-lez v6, :cond_1e

    .line 729
    invoke-virtual {v3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v6

    .line 730
    :cond_16
    sub-int v1, v14, v13

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 731
    if-lez v6, :cond_17

    add-int/2addr v6, v8

    if-gt v6, v14, :cond_17

    invoke-virtual {v15}, Ljava/util/HashSet;->size()I

    move-result v2

    if-ge v2, v1, :cond_17

    invoke-virtual {v10}, Ljava/util/HashSet;->size()I

    move-result v2

    if-ge v2, v1, :cond_17

    .line 732
    nop

    .line 733
    nop

    .line 734
    invoke-virtual {v7}, Ljava/util/HashSet;->clear()V

    .line 735
    invoke-virtual {v7, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 736
    move-object v5, v0

    move-object v9, v7

    move-object v8, v15

    move/from16 v15, p9

    move-object v7, v5

    move/from16 v0, v17

    goto/16 :goto_0

    .line 738
    :cond_17
    goto/16 :goto_e

    .line 646
    :cond_18
    move/from16 v8, v24

    move-object/from16 v10, v27

    move-object/from16 v11, v28

    const/4 v2, 0x1

    .line 647
    :goto_b
    move/from16 v1, p9

    move v13, v2

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1d

    if-le v14, v8, :cond_1d

    .line 648
    sub-int v0, v14, v8

    div-int/2addr v0, v2

    add-int v15, v8, v0

    .line 649
    add-int/lit8 v17, v1, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move v6, v8

    move v7, v15

    move-object/from16 v8, p8

    move/from16 v9, v17

    invoke-static/range {v0 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;I)Ljava/util/List;

    move-result-object v9

    .line 651
    add-int/lit8 v6, v15, 0x1

    move/from16 v7, p7

    move-object v12, v9

    move/from16 v9, v17

    invoke-static/range {v0 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper;->fetchSubRangeDepth(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;I)Ljava/util/List;

    move-result-object v0

    .line 653
    if-eqz v12, :cond_1a

    .line 654
    move/from16 v1, v16

    :goto_c
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1a

    .line 655
    invoke-interface {v12, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 656
    if-eqz v2, :cond_19

    invoke-static {v2}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 657
    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 654
    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 661
    :cond_1a
    if-eqz v0, :cond_1c

    .line 662
    move/from16 v1, v16

    :goto_d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 663
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 664
    if-eqz v2, :cond_1b

    invoke-static {v2}, Lapp/patches/downloader/DownloadSpeedHelper;->itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 665
    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 662
    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 669
    :cond_1c
    return-object v11

    .line 671
    :cond_1d
    aget-object v1, p8, v16

    if-nez v1, :cond_1e

    .line 672
    aput-object v0, p8, v16

    .line 741
    :cond_1e
    :goto_e
    return-object v11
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

    .line 263
    if-eqz p0, :cond_c

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_c

    if-gtz p1, :cond_0

    goto/16 :goto_7

    .line 266
    :cond_0
    nop

    .line 267
    nop

    .line 268
    const/4 v0, 0x0

    move v2, v0

    move v3, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_4

    .line 269
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 270
    if-nez v4, :cond_1

    .line 271
    goto :goto_1

    .line 273
    :cond_1
    invoke-virtual {v4}, Lcom/transsion/baselib/db/download/DownloadBean;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/downloader/DownloadSpeedHelper;->parseResolutionFromName(Ljava/lang/String;)I

    move-result v4

    .line 274
    if-lez v4, :cond_3

    .line 275
    if-nez v3, :cond_2

    .line 276
    move v3, v4

    goto :goto_1

    .line 277
    :cond_2
    if-eq v4, v3, :cond_3

    .line 278
    nop

    .line 279
    goto :goto_2

    .line 268
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    move v1, v0

    .line 283
    :goto_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 284
    nop

    :goto_3
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_a

    .line 285
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 286
    if-nez v3, :cond_5

    .line 287
    goto :goto_6

    .line 289
    :cond_5
    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v4

    .line 290
    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/patches/downloader/DownloadSpeedHelper;->parseResolutionFromName(Ljava/lang/String;)I

    move-result v5

    .line 291
    if-eqz v1, :cond_6

    if-lez v5, :cond_7

    goto :goto_4

    :cond_6
    if-lez v4, :cond_8

    :cond_7
    goto :goto_5

    .line 292
    :cond_8
    :goto_4
    move v4, v5

    :goto_5
    if-ne v4, p1, :cond_9

    .line 293
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 284
    :cond_9
    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 296
    :cond_a
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_b

    .line 297
    return-object v2

    .line 299
    :cond_b
    return-object p0

    .line 264
    :cond_c
    :goto_7
    return-object p0
.end method

.method private static getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;
    .locals 5

    .line 337
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 338
    return-object v0

    .line 340
    :cond_0
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    .line 341
    if-nez v2, :cond_1

    .line 342
    return-object v0

    .line 344
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->isExpired(J)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 345
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    return-object v0

    .line 348
    :cond_2
    return-object v2
.end method

.method private static invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;
    .locals 16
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

    .line 552
    const-string v1, "DL_SPEED"

    :try_start_0
    sget-object v0, Lvg/a;->a:Lvg/a$a;

    invoke-virtual {v0}, Lvg/a$a;->a()Ljava/lang/String;

    move-result-object v3

    .line 553
    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v5, p2

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "1"

    move-object v5, v0

    .line 554
    :goto_1
    if-lez p3, :cond_2

    move/from16 v6, p3

    goto :goto_2

    :cond_2
    const/16 v0, 0x14

    move v6, v0

    .line 555
    :goto_2
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 556
    nop

    .line 565
    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v15, Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;

    invoke-direct {v15, v0}, Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    .line 556
    move-object/from16 v2, p0

    move-object/from16 v4, p1

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v14, p11

    invoke-interface/range {v2 .. v15}, Lqy/a;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/Integer;IIILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    .line 570
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CoroutineSingletons"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 571
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x16

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    .line 573
    :cond_3
    instance-of v0, v2, Lcom/tn/lib/net/bean/BaseDto;

    if-eqz v0, :cond_4

    .line 574
    check-cast v2, Lcom/tn/lib/net/bean/BaseDto;

    return-object v2

    .line 576
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "api.g non-BaseDto raw="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v2, :cond_5

    const-string v2, "null"

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 579
    goto :goto_4

    .line 577
    :catchall_0
    move-exception v0

    .line 578
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "api.g failed res="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p8

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " se="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p9

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ep="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p10

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p11

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    :goto_4
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isGroupFinishedLoading(Ljava/lang/Object;)Z
    .locals 1

    .line 131
    if-nez p0, :cond_0

    .line 132
    const/4 p0, 0x0

    return p0

    .line 134
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_LOADING_STATE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 135
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static itemDedupKey(Lcom/transsion/moviedetailapi/DownloadItem;)Ljava/lang/String;
    .locals 3

    .line 584
    if-nez p0, :cond_0

    .line 585
    const-string p0, ""

    return-object p0

    .line 587
    :cond_0
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/DownloadItem;->getResourceId()Ljava/lang/String;

    move-result-object v0

    .line 588
    const-string v1, "|"

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 589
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

    .line 591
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

    .line 124
    if-nez p0, :cond_0

    .line 125
    return-void

    .line 127
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_LOADING_STATE:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    return-void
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

    .line 410
    if-eqz p0, :cond_2

    const-string v0, "0"

    invoke-virtual {p0}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 413
    :cond_0
    invoke-virtual {p0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/transsnet/downloader/bean/DownloadListBean;

    .line 414
    if-nez v13, :cond_1

    .line 415
    return-void

    .line 417
    :cond_1
    move-object v0, p0

    move-object v1, v13

    move-object v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    invoke-static/range {v0 .. v12}, Lapp/patches/downloader/DownloadSpeedHelper;->storeBean(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V

    .line 418
    invoke-static/range {v1 .. v12}, Lapp/patches/downloader/DownloadSpeedHelper;->prefetchResolutions(Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V

    .line 419
    return-void

    .line 411
    :cond_2
    :goto_0
    return-void
.end method

.method private static parseResolutionFromName(Ljava/lang/String;)I
    .locals 2

    .line 248
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 251
    :cond_0
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->RES_TAG_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 252
    nop

    .line 253
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 255
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 256
    :catchall_0
    move-exception v1

    .line 257
    :goto_1
    goto :goto_0

    .line 259
    :cond_1
    return v0

    .line 249
    :cond_2
    :goto_2
    return v0
.end method

.method private static prefetchResolutions(Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V
    .locals 26

    .line 475
    move/from16 v15, p7

    if-eqz p1, :cond_11

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_9

    .line 478
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getResolutionList()Ljava/util/List;

    move-result-object v14

    .line 479
    if-eqz v14, :cond_10

    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_8

    .line 482
    :cond_1
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->ACTIVE_FOREGROUND_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v18

    .line 483
    if-eqz p2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move-object/from16 v20, p2

    goto :goto_1

    :cond_3
    :goto_0
    const-string v0, "1"

    move-object/from16 v20, v0

    .line 484
    :goto_1
    if-lez p3, :cond_4

    move/from16 v21, p3

    goto :goto_2

    :cond_4
    const/16 v0, 0x32

    move/from16 v21, v0

    .line 485
    :goto_2
    nop

    .line 486
    const/4 v0, 0x0

    move v12, v0

    move v13, v12

    :goto_3
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v0

    if-ge v13, v0, :cond_f

    const/4 v0, 0x3

    if-ge v12, v0, :cond_f

    .line 487
    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    .line 488
    if-nez v0, :cond_5

    .line 489
    move/from16 v23, v12

    move/from16 v24, v13

    move-object/from16 v25, v14

    goto/16 :goto_6

    .line 491
    :cond_5
    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;->getResolution()I

    move-result v11

    .line 492
    if-lez v11, :cond_e

    move/from16 v10, p8

    if-ne v11, v10, :cond_6

    .line 493
    move/from16 v23, v12

    move/from16 v24, v13

    move-object/from16 v25, v14

    goto/16 :goto_6

    .line 495
    :cond_6
    move-object/from16 v1, p1

    move/from16 v2, p9

    move v3, v11

    move/from16 v4, p10

    move/from16 v5, p11

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, v21

    move-object/from16 v10, v20

    invoke-static/range {v1 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 496
    const/4 v0, 0x2

    const/4 v9, 0x0

    if-ne v15, v0, :cond_7

    .line 497
    const/4 v4, 0x2

    move-object/from16 v1, p1

    move/from16 v2, p9

    move v3, v11

    move/from16 v5, p10

    move/from16 v6, p11

    invoke-static/range {v1 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_4

    .line 498
    :cond_7
    const/4 v0, 0x1

    if-ne v15, v0, :cond_8

    const/4 v4, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p9

    move v3, v11

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-static/range {v1 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_4

    :cond_8
    move-object v8, v9

    .line 499
    :goto_4
    invoke-static {v10}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object v0

    if-nez v0, :cond_d

    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 500
    move/from16 v23, v12

    move/from16 v24, v13

    move-object/from16 v25, v14

    goto/16 :goto_6

    .line 502
    :cond_9
    new-instance v7, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v7}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 503
    invoke-virtual {v0, v10, v7}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 504
    move/from16 v23, v12

    move/from16 v24, v13

    move-object/from16 v25, v14

    goto/16 :goto_6

    .line 506
    :cond_a
    if-eqz v8, :cond_b

    .line 507
    invoke-virtual {v0, v8, v7}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    :cond_b
    :try_start_0
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->PREFETCH_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v1, v6

    move-wide/from16 v2, v18

    move-object/from16 v4, p1

    move-object/from16 v5, v20

    move-object/from16 v22, v6

    move/from16 v6, v21

    move-object/from16 p0, v7

    move/from16 v7, p4

    move-object/from16 p2, v8

    move/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 p3, v10

    move/from16 v10, p7

    move/from16 v23, v12

    move/from16 v12, p9

    move/from16 v24, v13

    move/from16 v13, p10

    move-object/from16 v25, v14

    move/from16 v14, p11

    move-object/from16 v15, p3

    move-object/from16 v16, p2

    move-object/from16 v17, p0

    :try_start_1
    invoke-direct/range {v1 .. v17}, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;-><init>(JLjava/lang/String;Ljava/lang/String;IIIIIIIIILjava/lang/String;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)V

    move-object/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 526
    add-int/lit8 v12, v23, 0x1

    .line 533
    goto :goto_7

    .line 527
    :catchall_0
    move-exception v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object/from16 p0, v7

    move-object/from16 p2, v8

    move-object/from16 p3, v10

    move/from16 v23, v12

    move/from16 v24, v13

    move-object/from16 v25, v14

    .line 528
    :goto_5
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v2, p0

    move-object/from16 v1, p3

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 529
    move-object/from16 v9, p2

    if-eqz v9, :cond_c

    .line 530
    invoke-virtual {v0, v9, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 532
    :cond_c
    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    goto :goto_6

    .line 499
    :cond_d
    move/from16 v23, v12

    move/from16 v24, v13

    move-object/from16 v25, v14

    goto :goto_6

    .line 492
    :cond_e
    move/from16 v23, v12

    move/from16 v24, v13

    move-object/from16 v25, v14

    .line 486
    :goto_6
    move/from16 v12, v23

    :goto_7
    add-int/lit8 v13, v24, 0x1

    move/from16 v15, p7

    move-object/from16 v14, v25

    goto/16 :goto_3

    .line 535
    :cond_f
    return-void

    .line 480
    :cond_10
    :goto_8
    return-void

    .line 476
    :cond_11
    :goto_9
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

    .line 448
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x48

    if-lt v1, v2, :cond_2

    .line 449
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 450
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 451
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    invoke-virtual {v5, v3, v4}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->isExpired(J)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 452
    sget-object v5, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    :cond_0
    goto :goto_0

    .line 455
    :cond_1
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    if-lt v1, v2, :cond_2

    .line 456
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 459
    :cond_2
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, p1, v2, v3}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;-><init>(Lcom/tn/lib/net/bean/BaseDto;J)V

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    return-void
.end method

.method public static showLoading(Landroid/view/View;)V
    .locals 1

    .line 242
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 245
    :cond_0
    return-void
.end method

.method private static storeBean(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V
    .locals 12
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

    .line 435
    move-object v0, p0

    move/from16 v11, p8

    if-lez p9, :cond_3

    invoke-virtual {p1}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 438
    :cond_0
    move-object v1, p2

    move/from16 v2, p10

    move/from16 v3, p9

    move/from16 v4, p11

    move/from16 v5, p12

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p4

    move-object v10, p3

    invoke-static/range {v1 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 439
    invoke-static {v1, p0}, Lapp/patches/downloader/DownloadSpeedHelper;->putCache(Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V

    .line 440
    const/4 v1, 0x2

    if-ne v11, v1, :cond_1

    .line 441
    const/4 v1, 0x2

    move-object p1, p2

    move/from16 p2, p10

    move/from16 p3, p9

    move/from16 p4, v1

    move/from16 p5, p11

    move/from16 p6, p12

    invoke-static/range {p1 .. p6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Lapp/patches/downloader/DownloadSpeedHelper;->putCache(Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V

    goto :goto_0

    .line 442
    :cond_1
    const/4 v1, 0x1

    if-ne v11, v1, :cond_2

    .line 443
    const/4 v4, 0x1

    move-object v1, p2

    move/from16 v2, p10

    move/from16 v3, p9

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-static/range {v1 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Lapp/patches/downloader/DownloadSpeedHelper;->putCache(Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V

    .line 445
    :cond_2
    :goto_0
    return-void

    .line 436
    :cond_3
    :goto_1
    return-void
.end method

.method public static styleGridTabItem(Landroid/view/View;Landroid/view/View;Landroid/view/View;Z)V
    .locals 5

    .line 174
    if-nez p0, :cond_0

    .line 175
    return-void

    .line 178
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 179
    const/high16 v0, 0x42200000    # 40.0f

    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSpeedHelper;->dp(Landroid/view/View;F)I

    move-result v0

    sub-int/2addr p3, v0

    const/4 v0, 0x4

    div-int/2addr p3, v0

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lapp/patches/downloader/DownloadSpeedHelper;->dp(Landroid/view/View;F)I

    move-result v1

    sub-int/2addr p3, v1

    .line 180
    const/high16 v1, 0x42900000    # 72.0f

    invoke-static {p0, v1}, Lapp/patches/downloader/DownloadSpeedHelper;->dp(Landroid/view/View;F)I

    move-result v1

    .line 181
    if-ge p3, v1, :cond_1

    .line 182
    move p3, v1

    .line 184
    :cond_1
    const/high16 v1, 0x42080000    # 34.0f

    invoke-static {p0, v1}, Lapp/patches/downloader/DownloadSpeedHelper;->dp(Landroid/view/View;F)I

    move-result v1

    .line 185
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lapp/patches/downloader/DownloadSpeedHelper;->dp(Landroid/view/View;F)I

    move-result v2

    .line 187
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 188
    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 189
    iput p3, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 190
    iput v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 191
    instance-of p3, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p3, :cond_2

    .line 192
    move-object p3, v3

    check-cast p3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 193
    iput v2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 194
    iput v2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 195
    iput v4, p3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 196
    iput v4, p3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 198
    :cond_2
    invoke-virtual {p0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    :cond_3
    invoke-virtual {p0, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 201
    instance-of p3, p0, Landroidx/appcompat/widget/LinearLayoutCompat;

    const/16 v1, 0x11

    if-eqz p3, :cond_4

    .line 202
    move-object p3, p0

    check-cast p3, Landroidx/appcompat/widget/LinearLayoutCompat;

    .line 203
    invoke-virtual {p3, v4}, Landroidx/appcompat/widget/LinearLayoutCompat;->setOrientation(I)V

    .line 204
    invoke-virtual {p3, v1}, Landroidx/appcompat/widget/LinearLayoutCompat;->setGravity(I)V

    .line 207
    :cond_4
    filled-new-array {p1, p2}, [Landroid/view/View;

    move-result-object p1

    .line 208
    move p2, v4

    :goto_0
    const/4 p3, 0x2

    if-ge p2, p3, :cond_9

    .line 209
    aget-object p3, p1, p2

    .line 210
    if-nez p3, :cond_5

    .line 211
    goto :goto_1

    .line 213
    :cond_5
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 214
    if-eqz v2, :cond_7

    .line 215
    const/4 v3, -0x1

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 216
    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 217
    instance-of v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_6

    .line 218
    move-object v3, v2

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 219
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 220
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 221
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 222
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 224
    :cond_6
    invoke-virtual {p3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    :cond_7
    invoke-virtual {p3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 227
    invoke-virtual {p3, v0}, Landroid/view/View;->setTextAlignment(I)V

    .line 228
    instance-of v2, p3, Landroid/widget/TextView;

    if-eqz v2, :cond_8

    .line 229
    move-object v2, p3

    check-cast v2, Landroid/widget/TextView;

    .line 230
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 231
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 232
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 234
    :cond_8
    invoke-virtual {p3}, Landroid/view/View;->requestLayout()V

    .line 208
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 236
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    goto :goto_2

    .line 237
    :catchall_0
    move-exception p0

    .line 239
    :goto_2
    return-void
.end method

.method public static styleGridTabRecycler(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 3

    .line 158
    if-nez p0, :cond_0

    .line 159
    return-void

    .line 162
    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 163
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_0

    .line 165
    :cond_1
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lapp/patches/downloader/DownloadSpeedHelper;->dp(Landroid/view/View;F)I

    move-result v0

    .line 166
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lapp/patches/downloader/DownloadSpeedHelper;->dp(Landroid/view/View;F)I

    move-result v2

    .line 167
    invoke-virtual {p0, v0, v2, v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setPadding(IIII)V

    .line 168
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    goto :goto_1

    .line 169
    :catchall_0
    move-exception p0

    .line 171
    :goto_1
    return-void
.end method

.method public static syncLoadingView(Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 139
    if-nez p0, :cond_0

    .line 140
    return-void

    .line 142
    :cond_0
    invoke-static {p1}, Lapp/patches/downloader/DownloadSpeedHelper;->isGroupFinishedLoading(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 143
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 145
    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 147
    :goto_0
    return-void
.end method

.method public static tryGetCachedOrJoinBlocking(Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;
    .locals 11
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

    .line 363
    move/from16 v0, p6

    move-object v1, p0

    move/from16 v2, p8

    move/from16 v3, p7

    move/from16 v4, p9

    move/from16 v5, p10

    move v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move v9, p2

    move-object v10, p1

    invoke-static/range {v1 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;IIIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 364
    invoke-static {v1}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object v2

    .line 365
    if-eqz v2, :cond_0

    .line 366
    iget-object v0, v2, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    return-object v0

    .line 368
    :cond_0
    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    .line 369
    const/4 v7, 0x2

    move-object v4, p0

    move/from16 v5, p8

    move/from16 v6, p7

    move/from16 v8, p9

    move/from16 v9, p10

    invoke-static/range {v4 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object v4

    .line 370
    if-eqz v4, :cond_2

    .line 371
    iget-object v0, v4, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    return-object v0

    .line 373
    :cond_1
    if-ne v0, v2, :cond_2

    .line 374
    const/4 v7, 0x1

    move-object v4, p0

    move/from16 v5, p8

    move/from16 v6, p7

    move v8, p4

    move/from16 v9, p5

    invoke-static/range {v4 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/downloader/DownloadSpeedHelper;->getValidEntry(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object v4

    .line 375
    if-eqz v4, :cond_3

    .line 376
    iget-object v0, v4, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    return-object v0

    .line 373
    :cond_2
    nop

    .line 379
    :cond_3
    sget-object v4, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/CompletableFuture;

    .line 380
    if-nez v1, :cond_4

    if-ne v0, v3, :cond_4

    .line 381
    const/4 v0, 0x2

    move/from16 p1, p8

    move/from16 p2, p7

    move p3, v0

    move/from16 p4, p9

    move/from16 p5, p10

    invoke-static/range {p0 .. p5}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/concurrent/CompletableFuture;

    goto :goto_0

    .line 382
    :cond_4
    if-nez v1, :cond_5

    if-ne v0, v2, :cond_5

    .line 383
    const/4 v8, 0x1

    move-object v5, p0

    move/from16 v6, p8

    move/from16 v7, p7

    move v9, p4

    move/from16 v10, p5

    invoke-static/range {v5 .. v10}, Lapp/patches/downloader/DownloadSpeedHelper;->buildLooseKey(Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/concurrent/CompletableFuture;

    .line 385
    :cond_5
    :goto_0
    if-eqz v1, :cond_7

    .line 387
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x6

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tn/lib/net/bean/BaseDto;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 388
    if-eqz v0, :cond_6

    .line 389
    return-object v0

    .line 392
    :cond_6
    goto :goto_1

    .line 391
    :catchall_0
    move-exception v0

    .line 394
    :cond_7
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method
