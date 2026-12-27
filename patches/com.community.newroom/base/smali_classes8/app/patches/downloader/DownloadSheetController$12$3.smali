.class Lapp/patches/downloader/DownloadSheetController$12$3;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/downloader/DownloadSheetController$12;


# direct methods
.method constructor <init>(Lapp/patches/downloader/DownloadSheetController$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2591
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$12$3;->this$0:Lapp/patches/downloader/DownloadSheetController$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2594
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$12$3;->this$0:Lapp/patches/downloader/DownloadSheetController$12;

    iget-wide v0, v0, Lapp/patches/downloader/DownloadSheetController$12;->val$gen:J

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$500()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 2595
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$12$3;->this$0:Lapp/patches/downloader/DownloadSheetController$12;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$12;->val$mb:Lpy/a0;

    iget-object v1, p0, Lapp/patches/downloader/DownloadSheetController$12$3;->this$0:Lapp/patches/downloader/DownloadSheetController$12;

    iget-object v1, v1, Lapp/patches/downloader/DownloadSheetController$12;->val$gb:Lpy/z;

    iget-object v2, p0, Lapp/patches/downloader/DownloadSheetController$12$3;->this$0:Lapp/patches/downloader/DownloadSheetController$12;

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$12;->val$retryClick:Landroid/view/View$OnClickListener;

    const-string v3, "No playable download sources. Tap Retry."

    invoke-static {v0, v1, v3, v2}, Lapp/patches/downloader/DownloadSheetController;->showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 2597
    :cond_0
    return-void
.end method
