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

.field final epoch:J

.field final key:Ljava/lang/String;

.field final looseKey:Ljava/lang/String;

.field final pagerMode:I

.field final promise:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;>;"
        }
    .end annotation
.end field

.field final res:I

.field final resolvedPage:Ljava/lang/String;

.field final resolvedPerPage:I

.field final se:I

.field final startPos:I

.field final subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;Ljava/lang/String;IIIIIIIIILjava/lang/String;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIIIIIIII",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/CompletableFuture<",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;>;)V"
        }
    .end annotation

    .line 971
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 972
    move-wide v1, p1

    iput-wide v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epoch:J

    .line 973
    move-object v1, p3

    iput-object v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;

    .line 974
    move-object v1, p4

    iput-object v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPage:Ljava/lang/String;

    .line 975
    move v1, p5

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPerPage:I

    .line 976
    move v1, p6

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->all:I

    .line 977
    move v1, p7

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->startPos:I

    .line 978
    move v1, p8

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->endPos:I

    .line 979
    move v1, p9

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->pagerMode:I

    .line 980
    move v1, p10

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I

    .line 981
    move v1, p11

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I

    .line 982
    move v1, p12

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epFrom:I

    .line 983
    move/from16 v1, p13

    iput v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epTo:I

    .line 984
    move-object/from16 v1, p14

    iput-object v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    .line 985
    move-object/from16 v1, p15

    iput-object v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    .line 986
    move-object/from16 v1, p16

    iput-object v1, v0, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    .line 987
    return-void
.end method


# virtual methods
.method public run()V
    .locals 29

    .line 992
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_0
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epoch:J

    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-eqz v0, :cond_1

    .line 993
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1021
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1022
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1023
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 994
    :cond_0
    return-void

    .line 996
    :cond_1
    :try_start_1
    sget-object v0, Lzg/c;->e:Lzg/c$a;

    invoke-virtual {v0}, Lzg/c$a;->a()Lzg/c;

    move-result-object v0

    const-class v3, Lqy/a;

    invoke-virtual {v0, v3}, Lzg/c;->h(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lqy/a;

    .line 997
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

    invoke-static/range {v3 .. v15}, Lapp/patches/downloader/DownloadSpeedHelper;->access$200(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIZ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v0

    .line 1011
    if-eqz v0, :cond_3

    const-string v3, "0"

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 1012
    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v3}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-virtual {v3}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1013
    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/transsnet/downloader/bean/DownloadListBean;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->subjectId:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPage:Ljava/lang/String;

    iget v5, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->resolvedPerPage:I

    iget v6, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->all:I

    iget v7, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->startPos:I

    iget v8, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->endPos:I

    iget v9, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->pagerMode:I

    iget v10, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->res:I

    iget v11, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->se:I

    iget v12, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epFrom:I

    iget v13, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->epTo:I

    move-object/from16 v16, v0

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v22, v7

    move/from16 v23, v8

    move/from16 v24, v9

    move/from16 v25, v10

    move/from16 v26, v11

    move/from16 v27, v12

    move/from16 v28, v13

    invoke-static/range {v16 .. v28}, Lapp/patches/downloader/DownloadSpeedHelper;->access$300(Lcom/tn/lib/net/bean/BaseDto;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Ljava/lang/String;IIIIIIIII)V

    .line 1014
    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1021
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1022
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 1023
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1015
    :cond_2
    return-void

    .line 1017
    :cond_3
    :try_start_2
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1021
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1022
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 1023
    goto :goto_0

    .line 1018
    :catchall_0
    move-exception v0

    .line 1019
    :try_start_3
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1021
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1022
    iget-object v0, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 1023
    :goto_0
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1026
    :cond_4
    return-void

    .line 1021
    :catchall_1
    move-exception v0

    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->key:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1022
    iget-object v2, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    if-eqz v2, :cond_5

    .line 1023
    invoke-static {}, Lapp/patches/downloader/DownloadSpeedHelper;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    iget-object v3, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->looseKey:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSpeedHelper$PrefetchTask;->promise:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1025
    :cond_5
    throw v0
.end method
