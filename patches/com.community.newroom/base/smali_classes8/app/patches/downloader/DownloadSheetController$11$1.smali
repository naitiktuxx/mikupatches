.class Lapp/patches/downloader/DownloadSheetController$11$1;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/downloader/DownloadSheetController$11;

.field final synthetic val$failureReasons:Ljava/util/List;

.field final synthetic val$readyList:Ljava/util/List;

.field final synthetic val$resolveMs:J


# direct methods
.method constructor <init>(Lapp/patches/downloader/DownloadSheetController$11;Ljava/util/List;Ljava/util/List;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2243
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iput-object p2, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$readyList:Ljava/util/List;

    iput-object p3, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$failureReasons:Ljava/util/List;

    iput-wide p4, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$resolveMs:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 2246
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-wide v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    return-void

    .line 2248
    :cond_0
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$readyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const-wide/16 v5, 0x0

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$readyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_rloop
    :goto_size
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_rdone

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v1, :cond_rloop

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_rloop

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v5, v7

    goto :goto_size

    :cond_rdone
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$ctx:Landroid/content/Context;

    invoke-static {v0, v5, v6}, Lapp/patches/downloader/DownloadSheetController;->formatByteSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v5

    const/4 v0, 0x0

    if-lez v4, :cond_nofirst

    iget-object v1, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$readyList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/baselib/db/download/DownloadBean;

    goto :goto_first_ok

    :cond_nofirst
    const/4 v0, 0x0

    :goto_first_ok
    move-object v6, v0

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$readyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2250
    :try_start_0
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$downloadMgr:Lcom/transsnet/downloader/manager/g;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$downloadMgr:Lcom/transsnet/downloader/manager/g;

    iget-object v1, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$readyList:Ljava/util/List;

    invoke-interface {v0, v1}, Lcom/transsnet/downloader/manager/g;->D(Ljava/util/List;)V

    .line 2251
    :cond_1
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$startHelper:Lcom/transsnet/downloader/manager/StartDownloadHelper;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$startHelper:Lcom/transsnet/downloader/manager/StartDownloadHelper;

    iget-object v1, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$readyList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/transsnet/downloader/manager/StartDownloadHelper;->f(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2254
    :cond_2
    goto :goto_0

    .line 2252
    :catchall_0
    move-exception v0

    .line 2253
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Queue download failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MikuDLDiag"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2257
    :cond_3
    :goto_0
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1700()Lcom/transsnet/downloader/adapter/g;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 2258
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1700()Lcom/transsnet/downloader/adapter/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsnet/downloader/adapter/g;->notifyDataSetChanged()V

    .line 2260
    :cond_4
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1800()V

    .line 2262
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-wide v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$gen:J

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ready="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " failed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$failureReasons:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " durMs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v7, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$resolveMs:J

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2262
    const-string v3, "DL_TAP_DONE"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 2266
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$11;->val$mainBinding:Lpy/a0;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSheetController;->access$1900(Lpy/a0;Ljava/lang/Runnable;)V

    invoke-static {v4, v5, v6}, Lapp/patches/downloader/DownloadSheetController;->finishBatchFetchingToTips(ILjava/lang/String;Lcom/transsion/baselib/db/download/DownloadBean;)V

    .line 2268
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->val$failureReasons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_fail_dlg

    if-nez v4, :cond_6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "Could not fetch download links."

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_fail_dlg
    iget-object v1, p0, Lapp/patches/downloader/DownloadSheetController$11$1;->this$0:Lapp/patches/downloader/DownloadSheetController$11;

    iget-object v1, v1, Lapp/patches/downloader/DownloadSheetController$11;->val$ctx:Landroid/content/Context;

    invoke-static {v1, v4, v0}, Lapp/patches/downloader/DownloadSheetController;->access$2000(Landroid/content/Context;ILjava/util/List;)V

    .line 2271
    :cond_6
    return-void
.end method
