.class final Lapp/patches/downloader/DownloadSheetController$FetchTask;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FetchTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;",
        "Ljava/lang/Comparable<",
        "Lapp/patches/downloader/DownloadSheetController$FetchTask;",
        ">;"
    }
.end annotation


# instance fields
.field final ep:I

.field final externalWaiter:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final forceRefresh:Z

.field final generation:J

.field final orderHint:I

.field final priority:I

.field final seq:J

.field final session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;


# direct methods
.method constructor <init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lapp/patches/downloader/DownloadSheetController$SeasonSession;",
            "IIIZ",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 325
    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 326
    iput-object p3, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 327
    iput p4, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    .line 328
    iput p5, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->priority:I

    .line 329
    iput p6, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->orderHint:I

    .line 330
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide p1

    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->seq:J

    .line 331
    iput-boolean p7, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->forceRefresh:Z

    .line 332
    iput-object p8, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 333
    return-void
.end method


# virtual methods
.method public compareTo(Lapp/patches/downloader/DownloadSheetController$FetchTask;)I
    .locals 4

    .line 337
    iget v0, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->priority:I

    iget v1, p1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->priority:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    .line 338
    if-eqz v0, :cond_0

    return v0

    .line 339
    :cond_0
    iget v0, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->orderHint:I

    iget v1, p1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->orderHint:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    .line 340
    if-eqz v0, :cond_1

    return v0

    .line 341
    :cond_1
    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->seq:J

    iget-wide v2, p1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->seq:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 313
    check-cast p1, Lapp/patches/downloader/DownloadSheetController$FetchTask;

    invoke-virtual {p0, p1}, Lapp/patches/downloader/DownloadSheetController$FetchTask;->compareTo(Lapp/patches/downloader/DownloadSheetController$FetchTask;)I

    move-result p1

    return p1
.end method

.method public run()V
    .locals 0

    .line 346
    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->access$100(Lapp/patches/downloader/DownloadSheetController$FetchTask;)V

    .line 347
    return-void
.end method
