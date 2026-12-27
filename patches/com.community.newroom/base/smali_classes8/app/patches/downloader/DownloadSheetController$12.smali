.class Lapp/patches/downloader/DownloadSheetController$12;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->resolveMovieFallbackIfEmpty(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/Subject;Lpy/a0;Lpy/z;Landroidx/lifecycle/b0;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gb:Lpy/z;

.field final synthetic val$gen:J

.field final synthetic val$listLiveData:Landroidx/lifecycle/b0;

.field final synthetic val$mb:Lpy/a0;

.field final synthetic val$retryClick:Landroid/view/View$OnClickListener;

.field final synthetic val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

.field final synthetic val$subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JLpy/a0;Lpy/z;Landroid/view/View$OnClickListener;Lcom/transsion/moviedetailapi/bean/Subject;Landroidx/lifecycle/b0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2532
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$12;->val$subjectId:Ljava/lang/String;

    iput-wide p2, p0, Lapp/patches/downloader/DownloadSheetController$12;->val$gen:J

    iput-object p4, p0, Lapp/patches/downloader/DownloadSheetController$12;->val$mb:Lpy/a0;

    iput-object p5, p0, Lapp/patches/downloader/DownloadSheetController$12;->val$gb:Lpy/z;

    iput-object p6, p0, Lapp/patches/downloader/DownloadSheetController$12;->val$retryClick:Landroid/view/View$OnClickListener;

    iput-object p7, p0, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    iput-object p8, p0, Lapp/patches/downloader/DownloadSheetController$12;->val$listLiveData:Landroidx/lifecycle/b0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 33

    .line 2536
    move-object/from16 v1, p0

    :try_start_0
    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subjectId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2537
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2538
    :cond_0
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subjectId:Ljava/lang/String;

    invoke-static {v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->getDetailPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2540
    :cond_1
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2

    return-void

    .line 2541
    :cond_2
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_e

    .line 2552
    :cond_3
    iget-object v2, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subjectId:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v2, v0, v3, v3}, Lapp/patches/downloader/DownloadSheetController;->access$2100(Ljava/lang/String;Ljava/lang/String;II)Lapp/patches/downloader/DownloadSheetController$FetchResult;

    move-result-object v0

    .line 2553
    iget-wide v4, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-eqz v2, :cond_4

    return-void

    .line 2554
    :cond_4
    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;

    if-eqz v2, :cond_5

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;

    const-string v2, "downloads"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    .line 2555
    :goto_0
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_6

    goto/16 :goto_d

    .line 2566
    :cond_6
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2567
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2568
    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, ""

    if-eqz v5, :cond_7

    :try_start_1
    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v5}, Lcom/transsion/moviedetailapi/bean/Subject;->getTitle()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v5}, Lcom/transsion/moviedetailapi/bean/Subject;->getTitle()Ljava/lang/String;

    move-result-object v5

    move-object v10, v5

    goto :goto_1

    :cond_7
    move-object v10, v7

    .line 2569
    :goto_1
    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v5, :cond_8

    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v5}, Lcom/transsion/moviedetailapi/bean/Subject;->getVipInfo()Lcom/transsion/baselib/db/download/VipInfo;

    move-result-object v5

    move-object/from16 v17, v5

    goto :goto_2

    :cond_8
    const/16 v17, 0x0

    .line 2570
    :goto_2
    nop

    .line 2571
    move v5, v3

    move v8, v5

    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/16 v26, 0x1

    if-ge v5, v9, :cond_e

    .line 2572
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 2573
    if-nez v9, :cond_9

    goto :goto_4

    .line 2574
    :cond_9
    const-string v11, "url"

    invoke-virtual {v9, v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2575
    const-string v12, "size"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lapp/patches/downloader/DownloadSheetController;->access$2200(Ljava/lang/Object;)J

    move-result-wide v12

    .line 2576
    const-string v14, "duration"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, Lapp/patches/downloader/DownloadSheetController;->access$2200(Ljava/lang/Object;)J

    move-result-wide v14

    .line 2577
    invoke-static {v11, v14, v15, v12, v13}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v16

    if-eqz v16, :cond_a

    .line 2571
    :goto_4
    move-object/from16 v29, v0

    move/from16 v27, v3

    move/from16 v30, v5

    move-object/from16 v25, v17

    goto/16 :goto_7

    .line 2578
    :cond_a
    move/from16 v27, v3

    const-string v3, "resolution"

    const/16 v4, 0x1e0

    invoke-virtual {v9, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 2579
    const-string v4, "id"

    move-object/from16 v29, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v30, v5

    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subjectId:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "_0_"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2580
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v9, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2581
    if-nez v8, :cond_b

    move v0, v3

    goto :goto_5

    :cond_b
    move v0, v8

    .line 2582
    :goto_5
    new-instance v8, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 2583
    move-wide v4, v12

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    move-wide v15, v14

    const-string v14, ""

    .line 2584
    move-wide/from16 v18, v15

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    .line 2585
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const-string v24, ""

    const/4 v12, 0x1

    const/4 v15, 0x0

    move-object/from16 v25, v17

    const/16 v17, 0x0

    move-wide/from16 v31, v18

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v21, v11

    invoke-direct/range {v8 .. v25}, Lcom/transsion/moviedetailapi/DownloadItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;IILjava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/transsion/baselib/db/download/VipInfo;)V

    .line 2586
    const-wide/16 v11, 0x0

    cmp-long v9, v31, v11

    if-lez v9, :cond_c

    invoke-static/range {v31 .. v32}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/transsion/moviedetailapi/DownloadItem;->setDuration(Ljava/lang/Long;)V

    .line 2587
    :cond_c
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2588
    new-instance v11, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    if-ne v3, v0, :cond_d

    move/from16 v15, v26

    goto :goto_6

    :cond_d
    move/from16 v15, v27

    :goto_6
    const/16 v16, 0x0

    move v12, v3

    move-wide v13, v4

    move-object/from16 v17, v25

    invoke-direct/range {v11 .. v17}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;-><init>(IJZILcom/transsion/baselib/db/download/VipInfo;)V

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v8, v0

    .line 2571
    :goto_7
    add-int/lit8 v5, v30, 0x1

    move-object/from16 v17, v25

    move/from16 v3, v27

    move-object/from16 v0, v29

    goto/16 :goto_3

    .line 2590
    :cond_e
    move/from16 v27, v3

    move-object/from16 v25, v17

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 2591
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$12$3;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$12$3;-><init>(Lapp/patches/downloader/DownloadSheetController$12;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2599
    return-void

    .line 2601
    :cond_f
    new-instance v5, Lcom/transsnet/downloader/bean/DownloadListBean;

    .line 2602
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v0, :cond_10

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Subject;->getCover()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v0

    goto :goto_8

    :cond_10
    const/4 v0, 0x0

    :goto_8
    iget-object v9, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subjectId:Ljava/lang/String;

    .line 2603
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 2604
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 2605
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v3, :cond_11

    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Subject;->getDurationSeconds()Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v16, v3

    goto :goto_9

    :cond_11
    const/16 v16, 0x0

    .line 2606
    :goto_9
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v3, :cond_12

    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Subject;->getGenre()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v3

    goto :goto_a

    :cond_12
    const/16 v19, 0x0

    .line 2607
    :goto_a
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    .line 2608
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v3, :cond_13

    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Subject;->getCountryName()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v23, v3

    goto :goto_b

    :cond_13
    const/16 v23, 0x0

    .line 2609
    :goto_b
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v3, :cond_14

    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$subject:Lcom/transsion/moviedetailapi/bean/Subject;

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/Subject;->getReleaseDate()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v24, v4

    goto :goto_c

    :cond_14
    const/16 v24, 0x0

    :goto_c
    const/16 v26, 0x0

    const/16 v27, 0x0

    const/4 v7, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v17, v25

    const/16 v25, 0x0

    move-object v13, v11

    move-object v8, v0

    move-object/from16 v28, v17

    move-object/from16 v17, v2

    invoke-direct/range {v5 .. v28}, Lcom/transsnet/downloader/bean/DownloadListBean;-><init>(Ljava/util/List;Lcom/transsion/moviedetailapi/bean/Pager;Lcom/transsion/moviedetailapi/bean/Cover;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/transsion/moviedetailapi/bean/ShortTVFavInfo;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ZIILcom/transsion/baselib/db/download/VipInfo;)V

    .line 2611
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$listLiveData:Landroidx/lifecycle/b0;

    if-eqz v0, :cond_15

    .line 2612
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$listLiveData:Landroidx/lifecycle/b0;

    invoke-virtual {v0, v5}, Landroidx/lifecycle/b0;->n(Ljava/lang/Object;)V

    .line 2614
    :cond_15
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$12$4;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$12$4;-><init>(Lapp/patches/downloader/DownloadSheetController$12;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2629
    goto :goto_f

    .line 2556
    :cond_16
    :goto_d
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$12$2;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$12$2;-><init>(Lapp/patches/downloader/DownloadSheetController$12;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2564
    return-void

    .line 2542
    :cond_17
    :goto_e
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$12$1;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$12$1;-><init>(Lapp/patches/downloader/DownloadSheetController$12;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2550
    return-void

    .line 2620
    :catchall_0
    move-exception v0

    .line 2621
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$12$5;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$12$5;-><init>(Lapp/patches/downloader/DownloadSheetController$12;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2630
    :goto_f
    return-void
.end method
