.class final Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSpeedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PrefetchTask"
.end annotation


# instance fields
.field final all:I

.field final endPos:I

.field final epFrom:I

.field final epTo:I

.field final handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

.field final key:Ljava/lang/String;

.field final looseKey:Ljava/lang/String;

.field final pagerMode:I

.field final res:I

.field final resolvedPage:Ljava/lang/String;

.field final resolvedPerPage:I

.field final se:I

.field final startPos:I

.field final subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIILjava/lang/String;Ljava/lang/String;Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;)V
    .locals 0

    .line 965
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 966
    iput-object p1, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;

    .line 967
    iput-object p2, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPage:Ljava/lang/String;

    .line 968
    iput p3, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPerPage:I

    .line 969
    iput p4, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->all:I

    .line 970
    iput p5, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->startPos:I

    .line 971
    iput p6, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->endPos:I

    .line 972
    iput p7, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->pagerMode:I

    .line 973
    iput p8, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I

    .line 974
    iput p9, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I

    .line 975
    iput p10, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epFrom:I

    .line 976
    iput p11, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epTo:I

    .line 977
    iput-object p12, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    .line 978
    iput-object p13, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    .line 979
    iput-object p14, p0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    .line 980
    return-void
.end method


# virtual methods
.method public run()V
    .locals 29

    .line 985
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_0
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 1020
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1021
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1022
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 986
    :cond_0
    return-void

    .line 988
    :cond_1
    :try_start_1
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    invoke-static {v0}, Lapp/patches/downloader/DownloadSpeedHelper;->access$200(Ljava/lang/String;)Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 989
    nop

    .line 993
    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    .line 989
    if-eqz v0, :cond_3

    .line 990
    :try_start_2
    iget-object v3, v3, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1020
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1021
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 1022
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 991
    :cond_2
    return-void

    .line 993
    :cond_3
    :try_start_3
    iget-object v0, v3, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 994
    sget-object v0, Lzg/c;->e:Lzg/c$a;

    invoke-virtual {v0}, Lzg/c$a;->a()Lzg/c;

    move-result-object v0

    const-class v3, Lqy/a;

    invoke-virtual {v0, v3}, Lzg/c;->h(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lqy/a;

    .line 995
    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;

    iget-object v5, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPage:Ljava/lang/String;

    iget v6, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPerPage:I

    iget v7, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->all:I

    iget v8, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->startPos:I

    iget v9, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->endPos:I

    iget v10, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->pagerMode:I

    iget v11, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I

    iget v12, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I

    iget v13, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epFrom:I

    iget v14, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epTo:I

    const/4 v15, 0x0

    invoke-static/range {v3 .. v15}, Lapp/patches/downloader/DownloadSpeedHelper;->access$300(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v16

    .line 1009
    if-eqz v16, :cond_5

    const-string v0, "0"

    invoke-virtual/range {v16 .. v16}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual/range {v16 .. v16}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1010
    invoke-static/range {v16 .. v16}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400(Lcom/tn/lib/net/bean/BaseDto;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1011
    invoke-virtual/range {v16 .. v16}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual/range {v16 .. v16}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1012
    invoke-virtual/range {v16 .. v16}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/transsnet/downloader/bean/DownloadListBean;

    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPage:Ljava/lang/String;

    iget v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPerPage:I

    iget v5, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->all:I

    iget v6, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->startPos:I

    iget v7, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->endPos:I

    iget v8, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->pagerMode:I

    iget v9, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I

    iget v10, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I

    iget v11, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epFrom:I

    iget v12, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epTo:I

    move-object/from16 v18, v0

    move-object/from16 v19, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move/from16 v22, v6

    move/from16 v23, v7

    move/from16 v24, v8

    move/from16 v25, v9

    move/from16 v26, v10

    move/from16 v27, v11

    move/from16 v28, v12

    invoke-static/range {v16 .. v28}, Lapp/patches/downloader/DownloadSpeedHelper;->access$500(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V

    move-object/from16 v0, v16

    .line 1013
    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    iget-object v3, v3, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1020
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1021
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 1022
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1014
    :cond_4
    return-void

    .line 1016
    :cond_5
    :try_start_4
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1020
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1021
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 1022
    goto :goto_0

    .line 1017
    :catchall_0
    move-exception v0

    .line 1018
    :try_start_5
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1020
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1021
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 1022
    :goto_0
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1025
    :cond_6
    return-void

    .line 1020
    :catchall_1
    move-exception v0

    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1021
    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v2, :cond_7

    .line 1022
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$600()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->handle:Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1024
    :cond_7
    throw v0
.end method
