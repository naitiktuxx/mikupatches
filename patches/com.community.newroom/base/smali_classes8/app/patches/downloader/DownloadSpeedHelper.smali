.class public final Lapp/patches/downloader/DownloadSpeedHelper;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;,
        Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;
    }
.end annotation


# static fields
.field private static final API_TIMEOUT_SEC:I = 0x19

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

.field private static final DTO_FALLBACK_TTL_MS:J = 0x124f80L

.field private static final GROUP_FINISHED:Ljava/util/Map;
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

.field private static final TAG:Ljava/lang/String; = "DL_SPEED"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 33
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    .line 34
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_FINISHED:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildKey(Ljava/lang/String;Ljava/lang/String;IIIII)Ljava/lang/String;
    .locals 1

    .line 73
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, ""

    .line 74
    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const-string p1, "1"

    .line 75
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|se="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p4, "|r="

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "|p="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|pp="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|ep="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "-"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static clearCache()V
    .locals 1

    .line 248
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 249
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 250
    return-void
.end method

.method private static computeDtoExpiryMs(Lcom/transsnet/downloader/bean/DownloadListBean;J)J
    .locals 6

    .line 96
    const-wide/32 v0, 0x124f80

    add-long/2addr v0, p1

    .line 97
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 99
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/DownloadItem;->getUrl()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 100
    :cond_2
    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/DownloadItem;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1, p2}, Lapp/patches/downloader/DownloadSheetController;->parseUrlExpiryMs(Ljava/lang/String;J)J

    move-result-wide v2

    .line 101
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_3

    cmp-long v4, v2, v0

    if-gez v4, :cond_3

    .line 102
    move-wide v0, v2

    .line 104
    :cond_3
    goto :goto_0

    .line 105
    :cond_4
    return-wide v0

    .line 97
    :cond_5
    :goto_1
    return-wide v0
.end method

.method public static fetchBlockBlocking(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;
    .locals 17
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

    .line 151
    const/4 v14, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object/from16 v16, v14

    goto/16 :goto_1

    .line 154
    :cond_0
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J

    move-result-wide v12

    .line 155
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    invoke-static/range {v1 .. v7}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object v15

    .line 156
    new-instance v8, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v8}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 157
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v15, v8}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/CompletableFuture;

    .line 158
    if-eqz v0, :cond_2

    .line 160
    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x19

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tn/lib/net/bean/BaseDto;

    .line 161
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v1, v1, v12

    if-eqz v1, :cond_1

    return-object v14

    .line 162
    :cond_1
    return-object v0

    .line 163
    :catchall_0
    move-exception v0

    .line 164
    return-object v14

    .line 168
    :cond_2
    const/4 v7, 0x1

    move-object/from16 v1, p1

    move/from16 v4, p7

    move/from16 v3, p8

    move/from16 v2, p9

    move/from16 v5, p10

    move/from16 v6, p11

    invoke-static/range {v1 .. v7}, Lapp/patches/downloader/DownloadDiagLog;->beginFetchBlock(Ljava/lang/String;IIIIII)V

    .line 169
    nop

    .line 171
    const/4 v1, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move-object/from16 v16, v14

    move-object v14, v8

    move/from16 v8, p8

    :try_start_1
    invoke-static/range {v0 .. v13}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIJ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move v4, v8

    move v5, v9

    .line 172
    :try_start_2
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J

    move-result-wide v6

    cmp-long v0, v6, v12

    if-eqz v0, :cond_3

    .line 173
    const-string v0, "STALE_BLOCK_DROP"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "subj="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " se="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v12, v13, v3}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 174
    move-object/from16 v2, v16

    .line 177
    :cond_3
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v15, v14}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 178
    invoke-virtual {v14, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 179
    const/4 v3, 0x0

    invoke-static {v1, v5, v4, v2, v3}, Lapp/patches/downloader/DownloadDiagLog;->endFetchBlock(Ljava/lang/String;IILcom/tn/lib/net/bean/BaseDto;Z)V

    .line 180
    nop

    .line 181
    return-object v2

    .line 177
    :catchall_1
    move-exception v0

    const/4 v3, 0x0

    goto :goto_0

    :catchall_2
    move-exception v0

    move v4, v8

    move v5, v9

    const/4 v3, 0x0

    move-object/from16 v2, v16

    :goto_0
    sget-object v6, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v15, v14}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 178
    invoke-virtual {v14, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 179
    invoke-static {v1, v5, v4, v2, v3}, Lapp/patches/downloader/DownloadDiagLog;->endFetchBlock(Ljava/lang/String;IILcom/tn/lib/net/bean/BaseDto;Z)V

    .line 180
    throw v0

    .line 151
    :cond_4
    move-object/from16 v16, v14

    .line 152
    :goto_1
    return-object v16
.end method

.method public static filterByTabResolution(Ljava/util/List;I)Ljava/util/List;
    .locals 5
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

    .line 253
    if-eqz p0, :cond_5

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    if-gtz p1, :cond_0

    goto :goto_2

    .line 256
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 257
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 258
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 259
    if-nez v2, :cond_1

    goto :goto_1

    .line 261
    :cond_1
    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v3

    .line 262
    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v4

    .line 263
    if-eq v3, p1, :cond_2

    if-lez v3, :cond_2

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 264
    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 267
    :cond_4
    return-object v0

    .line 254
    :cond_5
    :goto_2
    return-object p0
.end method

.method private static hasTrapOrEmpty(Lcom/transsnet/downloader/bean/DownloadListBean;)Z
    .locals 10

    .line 79
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 80
    :cond_0
    invoke-virtual {p0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object p0

    .line 81
    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 82
    :cond_1
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_6

    .line 83
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 84
    if-nez v3, :cond_2

    goto :goto_2

    .line 85
    :cond_2
    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/DownloadItem;->getUrl()Ljava/lang/String;

    move-result-object v4

    .line 86
    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/DownloadItem;->getDuration()Ljava/lang/Long;

    move-result-object v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_3

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/DownloadItem;->getDuration()Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_1

    :cond_3
    move-wide v8, v6

    .line 87
    :goto_1
    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/DownloadItem;->getSize()Ljava/lang/Long;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/DownloadItem;->getSize()Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 88
    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {v4, v8, v9, v6, v7}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v3

    if-nez v3, :cond_5

    .line 89
    return v1

    .line 82
    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 92
    :cond_6
    return v0

    .line 81
    :cond_7
    :goto_3
    return v0
.end method

.method static invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIJ)Lcom/tn/lib/net/bean/BaseDto;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIIIJ)",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation

    .line 188
    const-wide/16 v0, 0x0

    cmp-long v1, p12, v0

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J

    move-result-wide v3

    cmp-long v0, v3, p12

    if-eqz v0, :cond_0

    .line 189
    return-object v2

    .line 191
    :cond_0
    sget-object v0, Lvg/a;->a:Lvg/a$Companion;

    invoke-virtual {v0}, Lvg/a$Companion;->a()Ljava/lang/String;

    move-result-object v4

    .line 192
    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    move-object/from16 v6, p2

    goto :goto_0

    :cond_1
    const-string v0, "1"

    move-object v6, v0

    .line 193
    :goto_0
    if-lez p3, :cond_2

    move/from16 v7, p3

    goto :goto_1

    :cond_2
    const/16 v0, 0x32

    move v7, v0

    .line 194
    :goto_1
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->beginApiG()V

    .line 195
    nop

    .line 196
    nop

    .line 198
    :try_start_0
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 199
    nop

    .line 208
    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v3, Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;

    invoke-direct {v3, v0}, Lapp/patches/downloader/DownloadSpeedHelper$CallContinuation;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    .line 199
    move-object/from16 v5, p1

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v13, p9

    move/from16 v14, p10

    move/from16 v15, p11

    move-object/from16 v16, v3

    move-object/from16 v3, p0

    invoke-interface/range {v3 .. v16}, Lqy/a;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/Integer;IIILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .line 213
    nop

    .line 214
    if-eqz v3, :cond_3

    const-string v4, "COROUTINE_SUSPENDED"

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 215
    :cond_3
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x19

    invoke-virtual {v0, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v3

    .line 217
    :cond_4
    instance-of v0, v3, Lcom/tn/lib/net/bean/BaseDto;

    if-eqz v0, :cond_5

    .line 218
    check-cast v3, Lcom/tn/lib/net/bean/BaseDto;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 217
    :cond_5
    move-object v3, v2

    .line 223
    :goto_2
    move-object v11, v2

    move-object v10, v3

    goto :goto_3

    .line 220
    :catchall_0
    move-exception v0

    .line 221
    nop

    .line 222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invokeApiSingle err: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DL_SPEED"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v11, v0

    move-object v10, v2

    .line 224
    :goto_3
    const/4 v4, 0x0

    move/from16 v7, p7

    move/from16 v5, p8

    move/from16 v6, p9

    move/from16 v8, p10

    move/from16 v9, p11

    invoke-static/range {v4 .. v11}, Lapp/patches/downloader/DownloadDiagLog;->endApiG(IIIIIILcom/tn/lib/net/bean/BaseDto;Ljava/lang/Throwable;)V

    .line 225
    if-ltz v1, :cond_6

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J

    move-result-wide v0

    cmp-long v0, v0, p12

    if-eqz v0, :cond_6

    .line 226
    return-object v2

    .line 228
    :cond_6
    return-object v10
.end method

.method public static isGroupFinishedLoading(Ljava/lang/Object;)Z
    .locals 2

    .line 277
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 278
    :cond_0
    sget-object v1, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_FINISHED:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 279
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public static markGroupLoading(Ljava/lang/Object;Z)V
    .locals 1

    .line 271
    if-eqz p0, :cond_0

    .line 272
    sget-object v0, Lapp/patches/downloader/DownloadSpeedHelper;->GROUP_FINISHED:Ljava/util/Map;

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    :cond_0
    return-void
.end method

.method public static onDtoReceived(Lcom/tn/lib/net/bean/BaseDto;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V
    .locals 7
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

    .line 234
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object p4

    if-nez p4, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    invoke-virtual {p0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/transsnet/downloader/bean/DownloadListBean;

    .line 238
    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p8

    move/from16 v4, p9

    move/from16 v5, p10

    move/from16 v6, p11

    invoke-static/range {v0 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object p2

    .line 239
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 240
    invoke-static {p4}, Lapp/patches/downloader/DownloadSpeedHelper;->hasTrapOrEmpty(Lcom/transsnet/downloader/bean/DownloadListBean;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 241
    sget-object p3, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    invoke-static {p4, v3, v4}, Lapp/patches/downloader/DownloadSpeedHelper;->computeDtoExpiryMs(Lcom/transsnet/downloader/bean/DownloadListBean;J)J

    move-result-wide v5

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;-><init>(Lcom/tn/lib/net/bean/BaseDto;JJ)V

    invoke-virtual {p3, p2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    :cond_1
    move/from16 v4, p9

    invoke-static {p1, v4, p4}, Lapp/patches/downloader/DownloadSheetController;->harvestResourceBean(Ljava/lang/String;ILcom/transsnet/downloader/bean/DownloadListBean;)V

    .line 245
    return-void

    .line 235
    :cond_2
    :goto_0
    return-void
.end method

.method public static showLoading(Landroid/view/View;)V
    .locals 1

    .line 288
    if-eqz p0, :cond_0

    .line 289
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 291
    :cond_0
    return-void
.end method

.method public static syncLoadingView(Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 283
    if-nez p0, :cond_0

    return-void

    .line 284
    :cond_0
    invoke-static {p1}, Lapp/patches/downloader/DownloadSpeedHelper;->isGroupFinishedLoading(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 285
    return-void
.end method

.method public static tryGetCachedOrJoinBlocking(Ljava/lang/String;Ljava/lang/String;IIIIIIIII)Lcom/tn/lib/net/bean/BaseDto;
    .locals 7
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

    .line 111
    const/4 p3, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    goto/16 :goto_1

    .line 114
    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p7

    move v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    invoke-static/range {v0 .. v6}, Lapp/patches/downloader/DownloadSpeedHelper;->buildKey(Ljava/lang/String;Ljava/lang/String;IIIII)Ljava/lang/String;

    move-result-object p0

    .line 115
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 116
    sget-object p4, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p4, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    .line 117
    if-eqz p4, :cond_1

    invoke-virtual {p4, p1, p2}, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->isExpired(J)Z

    move-result p1

    if-nez p1, :cond_1

    .line 118
    const-string p1, "HIT_EXACT"

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    iget-object p0, p4, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    return-object p0

    .line 120
    :cond_1
    if-eqz p4, :cond_2

    .line 121
    sget-object p1, Lapp/patches/downloader/DownloadSpeedHelper;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0, p4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 122
    const-string p1, "EXPIRED_EVICT"

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    :cond_2
    sget-object p1, Lapp/patches/downloader/DownloadSpeedHelper;->IN_FLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/CompletableFuture;

    .line 126
    if-eqz p1, :cond_5

    .line 127
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J

    move-result-wide p4

    .line 128
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->beginJoin()V

    .line 130
    :try_start_0
    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v0, 0x19

    invoke-virtual {p1, v0, v1, p2}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tn/lib/net/bean/BaseDto;

    .line 131
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getGeneration()J

    move-result-wide v0

    cmp-long p2, v0, p4

    if-eqz p2, :cond_3

    .line 132
    const-string p1, "JOIN_STALE_DROP"

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    return-object p3

    .line 135
    :cond_3
    if-eqz p1, :cond_4

    const-string p2, "JOIN_OK"

    goto :goto_0

    :cond_4
    const-string p2, "JOIN_NULL"

    :goto_0
    invoke-static {p2, p0, p1}, Lapp/patches/downloader/DownloadDiagLog;->endJoinKey(Ljava/lang/String;Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    return-object p1

    .line 137
    :catchall_0
    move-exception v0

    .line 138
    const-string p1, "JOIN_ERR"

    invoke-static {p1, p0, p3}, Lapp/patches/downloader/DownloadDiagLog;->endJoinKey(Ljava/lang/String;Ljava/lang/String;Lcom/tn/lib/net/bean/BaseDto;)V

    .line 139
    return-object p3

    .line 143
    :cond_5
    const-string p1, "MISS"

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logKeyEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    return-object p3

    .line 112
    :cond_6
    :goto_1
    return-object p3
.end method
