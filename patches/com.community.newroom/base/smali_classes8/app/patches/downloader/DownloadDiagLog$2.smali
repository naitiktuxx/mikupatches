.class Lapp/patches/downloader/DownloadDiagLog$2;
.super Ljava/lang/Object;
.source "DownloadDiagLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadDiagLog;->markRenderDone(IILjava/util/List;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$filteredCnt:I

.field final synthetic val$now:J

.field final synthetic val$res:I

.field final synthetic val$rv:Landroid/view/View;

.field final synthetic val$se:I


# direct methods
.method constructor <init>(JLandroid/view/View;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 410
    iput-wide p1, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$now:J

    iput-object p3, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$rv:Landroid/view/View;

    iput p4, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$res:I

    iput p5, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$se:I

    iput p6, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$filteredCnt:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 413
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v0

    iget-wide v2, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$now:J

    sub-long/2addr v0, v2

    .line 414
    iget-object v2, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$rv:Landroid/view/View;

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$rv:Landroid/view/View;

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    .line 415
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[UI_RENDER] res="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$res:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " se="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$se:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " filteredCnt="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lapp/patches/downloader/DownloadDiagLog$2;->val$filteredCnt:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " childViews="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " postFrameMs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MikuDLDiag"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    return-void
.end method
