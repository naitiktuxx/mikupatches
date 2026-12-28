.class final Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SelectAllBatchRunnable"
.end annotation


# instance fields
.field final genSnap:J

.field final opSnap:J

.field final session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

.field final sessionKey:Ljava/lang/String;

.field final targetRes:I


# direct methods
.method constructor <init>(JJLjava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->genSnap:J

    iput-wide p3, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->opSnap:J

    iput-object p5, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->sessionKey:Ljava/lang/String;

    iput-object p6, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iput p7, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->targetRes:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->genSnap:J

    iget-wide v2, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->opSnap:J

    iget-object v4, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->sessionKey:Ljava/lang/String;

    iget-object v5, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget v6, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;->targetRes:I

    invoke-static/range {v0 .. v6}, Lapp/patches/downloader/DownloadSheetController;->runSelectAllBatchWorker(JJLjava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;I)V

    return-void
.end method
