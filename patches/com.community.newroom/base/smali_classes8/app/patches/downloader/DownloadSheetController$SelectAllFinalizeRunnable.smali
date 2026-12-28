.class final Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;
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
    name = "SelectAllFinalizeRunnable"
.end annotation


# instance fields
.field final genSnap:J

.field final opSnap:J

.field final sessionKey:Ljava/lang/String;

.field final targetRes:I


# direct methods
.method constructor <init>(JJLjava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->genSnap:J

    iput-wide p3, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->opSnap:J

    iput-object p5, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->sessionKey:Ljava/lang/String;

    iput p6, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->targetRes:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->genSnap:J

    iget-wide v2, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->opSnap:J

    iget-object v4, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->sessionKey:Ljava/lang/String;

    iget v5, p0, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;->targetRes:I

    invoke-static/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController;->finalizeSelectAllBatchUi(JJLjava/lang/String;I)V

    return-void
.end method
