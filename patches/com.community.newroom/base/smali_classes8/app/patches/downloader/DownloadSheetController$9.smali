.class Lapp/patches/downloader/DownloadSheetController$9;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->executeFetchTask(Lapp/patches/downloader/DownloadSheetController$FetchTask;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$genSnap:J

.field final synthetic val$sessSnap:Lapp/patches/downloader/DownloadSheetController$SeasonSession;


# direct methods
.method constructor <init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1780
    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$9;->val$genSnap:J

    iput-object p3, p0, Lapp/patches/downloader/DownloadSheetController$9;->val$sessSnap:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1783
    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$9;->val$genSnap:J

    iget-object v2, p0, Lapp/patches/downloader/DownloadSheetController$9;->val$sessSnap:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->access$1000(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 1784
    return-void
.end method
