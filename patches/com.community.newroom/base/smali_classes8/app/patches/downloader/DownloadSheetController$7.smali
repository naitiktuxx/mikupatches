.class Lapp/patches/downloader/DownloadSheetController$7;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->retrySingleEpisode(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$api:Lqy/a;

.field final synthetic val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

.field final synthetic val$gen:J

.field final synthetic val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;


# direct methods
.method constructor <init>(Lqy/a;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1408
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$7;->val$api:Lqy/a;

    iput-object p2, p0, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput-object p3, p0, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iput-wide p4, p0, Lapp/patches/downloader/DownloadSheetController$7;->val$gen:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    .line 1412
    move-object/from16 v1, p0

    const/4 v2, 0x1

    :try_start_0
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$api:Lqy/a;

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    const-string v5, "1"

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget v8, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget v9, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget v12, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget v13, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget v14, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    iget-wide v6, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$gen:J

    move-wide v15, v6

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v3 .. v16}, Lapp/patches/downloader/DownloadSpeedHelper;->invokeApiSingle(Lqy/a;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIJ)Lcom/tn/lib/net/bean/BaseDto;

    move-result-object v0

    .line 1415
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    .line 1421
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iput-boolean v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    .line 1422
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v2, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSheetController;->access$600(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 1423
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$gen:J

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget v4, v4, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    invoke-static {v2, v3, v0, v4}, Lapp/patches/downloader/DownloadSheetController;->access$700(JLjava/lang/String;I)V

    .line 1415
    return-void

    .line 1416
    :cond_0
    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1417
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v3, v3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget v4, v4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v0}, Lcom/tn/lib/net/bean/BaseDto;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/bean/DownloadListBean;

    invoke-static {v3, v4, v0}, Lapp/patches/downloader/DownloadSheetController;->harvestResourceBean(Ljava/lang/String;ILcom/transsnet/downloader/bean/DownloadListBean;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1419
    :catchall_0
    move-exception v0

    .line 1421
    :cond_1
    :goto_0
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iput-boolean v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    .line 1422
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v2, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSheetController;->access$600(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 1423
    iget-wide v2, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$gen:J

    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget-object v4, v1, Lapp/patches/downloader/DownloadSheetController$7;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget v4, v4, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    invoke-static {v2, v3, v0, v4}, Lapp/patches/downloader/DownloadSheetController;->access$700(JLjava/lang/String;I)V

    .line 1424
    nop

    .line 1425
    return-void
.end method
