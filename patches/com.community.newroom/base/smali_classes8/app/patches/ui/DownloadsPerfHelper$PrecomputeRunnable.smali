.class Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;
.super Ljava/lang/Object;
.source "DownloadsPerfHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsPerfHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PrecomputeRunnable"
.end annotation


# instance fields
.field private final appCtx:Landroid/content/Context;

.field private final frag:Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

.field private final gen:I

.field private final list:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Ljava/util/List;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->appCtx:Landroid/content/Context;

    iput-object p2, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->frag:Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

    iput-object p3, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->list:Ljava/util/List;

    iput p4, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->gen:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    iget-object v2, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->getSubmitGen()I

    move-result v3

    iget v4, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->gen:I

    if-eq v3, v4, :cond_1

    return-void

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->appCtx:Landroid/content/Context;

    check-cast v3, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v4, v3}, Lapp/patches/ui/DownloadsPerfHelper;->computeAndCacheMeta(Landroid/content/Context;Lcom/transsion/baselib/db/download/DownloadBean;)Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;

    goto :goto_0

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "precompute count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " us="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MikuBindPerf"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->frag:Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

    iget-object v2, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->list:Ljava/util/List;

    iget v3, p0, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;->gen:I

    invoke-direct {v0, v1, v2, v3}, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;-><init>(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Ljava/util/List;I)V

    invoke-static {v0}, Lapp/patches/ui/DownloadsPerfHelper;->postMain(Ljava/lang/Runnable;)V

    return-void
.end method
