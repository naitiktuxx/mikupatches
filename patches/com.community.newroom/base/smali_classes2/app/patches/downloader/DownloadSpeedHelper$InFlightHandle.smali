.class final Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSpeedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InFlightHandle"
.end annotation


# instance fields
.field final promise:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;>;"
        }
    .end annotation
.end field

.field volatile scheduled:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field final se:I

.field final started:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 2

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v0, p0, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->promise:Ljava/util/concurrent/CompletableFuture;

    .line 57
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 61
    iput-object p1, p0, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->subjectId:Ljava/lang/String;

    .line 62
    iput p2, p0, Lapp/patches/downloader/DownloadSpeedHelper$InFlightHandle;->se:I

    .line 63
    return-void
.end method
