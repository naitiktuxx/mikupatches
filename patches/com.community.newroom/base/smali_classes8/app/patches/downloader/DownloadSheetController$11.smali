.class Lapp/patches/downloader/DownloadSheetController$11;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->resolveCheckedAndDownload(Landroid/content/Context;Lpy/a0;Ljava/util/concurrent/CopyOnWriteArrayList;Lcom/transsnet/downloader/manager/g;Lcom/transsnet/downloader/manager/StartDownloadHelper;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$downloadMgr:Lcom/transsnet/downloader/manager/g;

.field final synthetic val$gen:J

.field final synthetic val$mainBinding:Lpy/a0;

.field final synthetic val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

.field final synthetic val$snapshot:Ljava/util/List;

.field final synthetic val$startHelper:Lcom/transsnet/downloader/manager/StartDownloadHelper;

.field final synthetic val$targetRes:I

.field final synthetic val$trackAndFinishCallback:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Ljava/util/List;IJLcom/transsnet/downloader/manager/g;Lcom/transsnet/downloader/manager/StartDownloadHelper;Lpy/a0;Ljava/lang/Runnable;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2166
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-object p2, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$snapshot:Ljava/util/List;

    iput p3, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$targetRes:I

    iput-wide p4, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$gen:J

    iput-object p6, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$downloadMgr:Lcom/transsnet/downloader/manager/g;

    iput-object p7, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$startHelper:Lcom/transsnet/downloader/manager/StartDownloadHelper;

    iput-object p8, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$mainBinding:Lpy/a0;

    iput-object p9, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$trackAndFinishCallback:Ljava/lang/Runnable;

    iput-object p10, p0, Lapp/patches/downloader/DownloadSheetController$11;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method private static findBestFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;IJ)Lapp/patches/downloader/DownloadSheetController$VariantData;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object v1, v0

    const/4 v2, -0x1

    const v3, 0x7fffffff

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v4, :cond_1

    invoke-virtual {v4, p2, p3}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v5

    if-nez v5, :cond_1

    iget v5, v4, Lapp/patches/downloader/DownloadSheetController$VariantData;->resolution:I

    if-gt v5, p1, :cond_2

    if-le v5, v2, :cond_1

    move v2, v5

    move-object v0, v4

    goto :goto_0

    :cond_2
    if-ge v5, v3, :cond_1

    move v3, v5

    move-object v1, v4

    goto :goto_0

    :cond_4
    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    return-object v1
.end method

.method private runInner()V
    .locals 20

    .line 2169
    move-object/from16 v1, p0

    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v2

    .line 2170
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 2171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2172
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2174
    iget-object v7, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    if-eqz v7, :cond_7

    .line 2175
    iget-object v7, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$snapshot:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 2176
    if-eqz v8, :cond_0

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v9

    if-eqz v9, :cond_1

    goto :goto_0

    .line 2177
    :cond_1
    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v9

    if-lez v9, :cond_2

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v9

    goto :goto_1

    :cond_2
    iget v9, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$targetRes:I

    .line 2178
    :goto_1
    iget-object v10, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v10, v10, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 2179
    if-eqz v10, :cond_6

    .line 2180
    iget-object v11, v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 2181
    if-eqz v9, :cond_3

    invoke-virtual {v9, v4, v5}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 2182
    :cond_3
    iget-boolean v11, v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v11, :cond_4

    if-eqz v9, :cond_6

    .line 2183
    :cond_4
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2184
    new-instance v11, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v11}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 2185
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2186
    const/4 v12, 0x0

    iput v12, v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 2187
    move v10, v12

    iget-wide v12, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$gen:J

    iget-object v14, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v15

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v17

    if-eqz v9, :cond_5

    const/4 v8, 0x1

    move/from16 v18, v8

    goto :goto_2

    :cond_5
    move/from16 v18, v10

    :goto_2
    const/16 v16, 0x0

    move-object/from16 v19, v11

    invoke-static/range {v12 .. v19}, Lapp/patches/downloader/DownloadSheetController;->access$1500(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V

    .line 2191
    :cond_6
    goto :goto_0

    .line 2194
    :cond_7
    iget-wide v4, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$gen:J

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "total="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$snapshot:Ljava/util/List;

    .line 2195
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " missingOrExpired="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2194
    const-string v7, "DL_TAP_RESOLVE_START"

    invoke-static {v7, v4, v5, v6}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 2197
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/CompletableFuture;

    .line 2198
    iget-wide v5, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-eqz v5, :cond_8

    return-void

    .line 2200
    :cond_8
    :try_start_0
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x2d

    invoke-virtual {v0, v6, v7, v5}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 2201
    :catchall_0
    move-exception v0

    :goto_4
    nop

    .line 2202
    goto :goto_3

    .line 2204
    :cond_9
    iget-wide v4, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-eqz v0, :cond_a

    return-void

    .line 2206
    :cond_a
    move-wide v3, v2

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2207
    move-wide v4, v3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2208
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 2210
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$snapshot:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 2211
    if-nez v8, :cond_b

    goto :goto_5

    .line 2212
    :cond_b
    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v9

    if-lez v9, :cond_c

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v9

    goto :goto_6

    :cond_c
    iget v9, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$targetRes:I

    .line 2213
    :goto_6
    iget-object v10, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    const-string v11, "EP "

    if-eqz v10, :cond_11

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getSe()I

    move-result v10

    iget-object v12, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget v12, v12, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    if-ne v10, v12, :cond_11

    .line 2214
    iget-object v10, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v10, v10, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 2215
    if-eqz v10, :cond_d

    iget-object v12, v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lapp/patches/downloader/DownloadSheetController$VariantData;

    goto :goto_7

    :cond_d
    const/4 v12, 0x0

    .line 2216
    :goto_7
    if-eqz v12, :cond_try_fallback_var

    invoke-virtual {v12, v6, v7}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v13

    if-nez v13, :cond_try_fallback_var

    goto :cond_use_var

    :cond_try_fallback_var
    invoke-static {v10, v9, v6, v7}, Lapp/patches/downloader/DownloadSheetController$11;->findBestFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;IJ)Lapp/patches/downloader/DownloadSheetController$VariantData;

    move-result-object v12

    if-eqz v12, :cond_e

    :cond_use_var
    .line 2217
    invoke-static {v8, v12, v10}, Lapp/patches/downloader/DownloadSheetController;->access$1600(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 2218
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/transsion/baselib/db/download/DownloadBean;->setTaskId(Ljava/lang/String;)V

    .line 2219
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_9

    .line 2222
    :cond_e
    if-eqz v10, :cond_f

    invoke-virtual {v10}, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->isFullyResolved()Z

    move-result v13

    if-eqz v13, :cond_f

    if-nez v12, :cond_f

    .line 2223
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " (not available in "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "p)"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_8

    .line 2224
    :cond_f
    if-eqz v10, :cond_10

    iget-object v9, v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    if-eqz v9, :cond_10

    .line 2225
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v10, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_8

    .line 2227
    :cond_10
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " (failed to load)"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2229
    :goto_8
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2231
    :goto_9
    goto :goto_b

    .line 2232
    :cond_11
    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v9

    .line 2233
    if-eqz v9, :cond_12

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_12

    .line 2234
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/transsion/baselib/db/download/DownloadBean;->setTaskId(Ljava/lang/String;)V

    .line 2235
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 2237
    :cond_12
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v10

    if-lez v10, :cond_13

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_a

    :cond_13
    const-string v8, "Video"

    :goto_a
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " (missing link)"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2240
    :goto_b
    goto/16 :goto_5

    .line 2242
    :cond_14
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v6

    sub-long v4, v6, v4

    .line 2243
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v6

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$11$1;

    invoke-direct/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController$11$1;-><init>(Lapp/patches/downloader/DownloadSheetController$11;Ljava/util/List;Ljava/util/List;J)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .locals 7

    :try_start_outer
    invoke-direct {p0}, Lapp/patches/downloader/DownloadSheetController$11;->runInner()V
    :try_end_outer
    .catchall {:try_start_outer .. :try_end_outer} :catchall_outer

    return-void

    :catchall_outer
    move-exception v0

    move-object v1, p0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "Could not fetch download links."

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v6

    const-wide/16 v4, 0x0

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$11$1;

    invoke-direct/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController$11$1;-><init>(Lapp/patches/downloader/DownloadSheetController$11;Ljava/util/List;Ljava/util/List;J)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
