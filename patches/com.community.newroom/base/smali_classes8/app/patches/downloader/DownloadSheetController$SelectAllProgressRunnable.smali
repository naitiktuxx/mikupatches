.class final Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;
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
    name = "SelectAllProgressRunnable"
.end annotation


# instance fields
.field final genSnap:J

.field final loaded:I

.field final opSnap:J

.field final total:I


# direct methods
.method constructor <init>(JJII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->genSnap:J

    iput-wide p3, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->opSnap:J

    iput p5, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->loaded:I

    iput p6, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->total:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->genSnap:J

    iget-wide v2, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->opSnap:J

    iget v4, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->loaded:I

    iget v5, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;->total:I

    invoke-static/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController;->applySelectAllProgressUi(JJII)V

    return-void
.end method
