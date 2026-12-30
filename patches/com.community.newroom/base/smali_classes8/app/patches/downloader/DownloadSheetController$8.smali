.class Lapp/patches/downloader/DownloadSheetController$8;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->startBackgroundResourceMetadata(JLqy/a;Lapp/patches/downloader/DownloadSheetController$SeasonSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$api:Lqy/a;

.field final synthetic val$gen:J

.field final synthetic val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;


# direct methods
.method constructor <init>(Lapp/patches/downloader/DownloadSheetController$SeasonSession;JLqy/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1499
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide p2, p0, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    iput-object p4, p0, Lapp/patches/downloader/DownloadSheetController$8;->val$api:Lqy/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 29

    .line 1503
    move-object/from16 v1, p0

    const-wide/16 v2, 0x0

    :try_start_0
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1504
    if-gtz v4, :cond_2

    .line 1567
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-wide v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_0

    .line 1568
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1570
    :cond_0
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$900()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1571
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$8$1;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$8$1;-><init>(Lapp/patches/downloader/DownloadSheetController$8;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1504
    :cond_1
    return-void

    .line 1505
    :cond_2
    add-int/lit8 v0, v4, 0x31

    const/16 v5, 0x32

    :try_start_1
    div-int/lit8 v6, v0, 0x32

    .line 1506
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$800()I

    move-result v0

    div-int/2addr v0, v5

    const/4 v7, 0x0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1507
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 1508
    if-ge v0, v6, :cond_3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1509
    :cond_3
    move v9, v7

    :goto_0
    if-ge v9, v6, :cond_5

    .line 1510
    if-eq v9, v0, :cond_4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1509
    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 1512
    :cond_5
    move v9, v7

    :goto_1
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    if-ge v9, v0, :cond_1d

    .line 1513
    iget-wide v10, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    cmp-long v0, v10, v12

    if-eqz v0, :cond_8

    .line 1567
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-wide v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_6

    .line 1568
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1570
    :cond_6
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_7

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$900()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1571
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$8$1;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$8$1;-><init>(Lapp/patches/downloader/DownloadSheetController$8;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1513
    :cond_7
    return-void

    .line 1514
    :cond_8
    :try_start_2
    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1515
    mul-int/lit8 v10, v0, 0x32

    .line 1516
    const/4 v11, 0x1

    add-int/lit8 v12, v4, -0x1

    add-int/lit8 v13, v10, 0x31

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 1518
    nop

    .line 1519
    move v13, v10

    :goto_2
    if-gt v13, v12, :cond_a

    .line 1520
    iget-object v14, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v14, v14, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 1521
    iget-object v15, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v15, v15, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v15, v14}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1522
    if-eqz v14, :cond_9

    iget-boolean v14, v14, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-nez v14, :cond_9

    .line 1523
    nop

    .line 1524
    move v13, v11

    goto :goto_3

    .line 1519
    :cond_9
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_a
    move v13, v7

    .line 1527
    :goto_3
    if-nez v13, :cond_b

    move/from16 v28, v6

    goto/16 :goto_7

    .line 1529
    :cond_b
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v13

    if-nez v13, :cond_net_ok_page

    move/from16 v28, v6

    goto/16 :goto_offline_mark_all

    :cond_net_ok_page
    iget-object v13, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v13, v13, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v19

    .line 1530
    iget-object v13, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v13, v13, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v13, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v20

    .line 1531
    sub-int v13, v12, v10

    add-int/2addr v13, v11

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v17
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1532
    if-le v6, v11, :cond_c

    const/4 v13, 0x2

    move/from16 v21, v13

    goto :goto_4

    :cond_c
    move/from16 v21, v11

    .line 1533
    :goto_4
    move/from16 v24, v19

    if-le v6, v11, :cond_d

    move/from16 v19, v7

    .line 1534
    :cond_d
    move/from16 v25, v20

    if-le v6, v11, :cond_e

    move/from16 v20, v7

    .line 1537
    :cond_e
    :try_start_3
    iget-object v14, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$api:Lqy/a;

    iget-object v13, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v15, v13, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    .line 1538
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v16

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move/from16 v28, v6

    :try_start_4
    iget-wide v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    .line 1537
    const/16 v18, 0x0

    const/16 v22, 0x0

    move/from16 v23, v0

    move-wide/from16 v26, v5

    invoke-static/range {v14 .. v27}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIJ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v0

    .line 1540
    iget-wide v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    cmp-long v5, v5, v14

    if-eqz v5, :cond_11

    .line 1567
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-wide v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_f

    .line 1568
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1570
    :cond_f
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_10

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$900()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1571
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$8$1;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$8$1;-><init>(Lapp/patches/downloader/DownloadSheetController$8;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1540
    :cond_10
    return-void

    .line 1541
    :cond_11
    if-eqz v0, :cond_12

    :try_start_5
    const-string v5, "0"

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15

    .line 1543
    :cond_12
    iget-object v14, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$api:Lqy/a;

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v15, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    const-string v16, "1"

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget-wide v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move/from16 v19, v24

    move/from16 v20, v25

    move/from16 v23, v0

    move-wide/from16 v26, v5

    invoke-static/range {v14 .. v27}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIJ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v0

    .line 1546
    iget-wide v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    cmp-long v5, v5, v14

    if-eqz v5, :cond_15

    .line 1567
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-wide v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_13

    .line 1568
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1570
    :cond_13
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_14

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$900()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1571
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$8$1;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$8$1;-><init>(Lapp/patches/downloader/DownloadSheetController$8;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1546
    :cond_14
    return-void

    .line 1548
    :cond_15
    if-eqz v0, :cond_16

    :try_start_6
    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_16

    .line 1549
    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v5, v5, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget-object v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget v6, v6, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-static {v5, v6, v0}, Lapp/patches/downloader/DownloadSheetController;->harvestResourceBean(Ljava/lang/String;ILcom/transsnet/downloader/bean/DownloadListBean;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_5

    .line 1551
    :catchall_0
    move-exception v0

    goto/16 :goto_offline_mark_all

    :catchall_1
    move-exception v0

    move/from16 v28, v6

    goto/16 :goto_offline_mark_all

    :cond_16
    goto/16 :goto_offline_mark_all

    :goto_5
    nop

    .line 1553
    :try_start_7
    iget-wide v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v14
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    cmp-long v0, v5, v14

    if-eqz v0, :cond_19

    .line 1567
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-wide v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_17

    .line 1568
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1570
    :cond_17
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_18

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$900()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1571
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$8$1;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$8$1;-><init>(Lapp/patches/downloader/DownloadSheetController$8;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1553
    :cond_18
    return-void

    .line 1554
    :cond_19
    nop

    :goto_6
    if-gt v10, v12, :cond_1c

    .line 1555
    :try_start_8
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1556
    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v5, v5, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1557
    if-eqz v5, :cond_1b

    .line 1558
    iput-boolean v11, v5, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    .line 1559
    iget-boolean v6, v5, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v6, :cond_1a

    .line 1560
    iget-object v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    invoke-static {v6, v5}, Lapp/patches/downloader/DownloadSheetController;->access$600(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 1562
    :cond_1a
    iget-wide v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    iget-object v14, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v14, v14, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {v5, v6, v14, v0}, Lapp/patches/downloader/DownloadSheetController;->access$700(JLjava/lang/String;I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 1554
    :cond_1b
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 1512
    :cond_1c
    :goto_7
    add-int/lit8 v9, v9, 0x1

    move/from16 v6, v28

    const/16 v5, 0x32

    goto/16 :goto_1

    :goto_offline_mark_all
    const/4 v10, 0x0

    :goto_offline_ep_loop
    if-ge v10, v4, :cond_1d

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v5, v5, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v5, :cond_offline_next_ep

    const/4 v6, 0x1

    iput-boolean v6, v5, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    iget-wide v11, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    iget-object v5, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v5, v5, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {v11, v12, v5, v0}, Lapp/patches/downloader/DownloadSheetController;->access$700(JLjava/lang/String;I)V

    :cond_offline_next_ep
    add-int/lit8 v10, v10, 0x1

    goto :goto_offline_ep_loop

    .line 1567
    :cond_1d
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-wide v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_1e

    .line 1568
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1570
    :cond_1e
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_1f

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$900()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1571
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$8$1;

    invoke-direct {v2, v1}, Lapp/patches/downloader/DownloadSheetController$8$1;-><init>(Lapp/patches/downloader/DownloadSheetController$8;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1579
    :cond_1f
    return-void

    .line 1567
    :catchall_2
    move-exception v0

    iget-object v4, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-wide v4, v4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_20

    .line 1568
    iget-object v4, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-wide v2, v4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1570
    :cond_20
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_21

    iget-object v2, v1, Lapp/patches/downloader/DownloadSheetController$8;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$900()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 1571
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lapp/patches/downloader/DownloadSheetController$8$1;

    invoke-direct {v3, v1}, Lapp/patches/downloader/DownloadSheetController$8$1;-><init>(Lapp/patches/downloader/DownloadSheetController$8;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1578
    :cond_21
    throw v0
.end method
