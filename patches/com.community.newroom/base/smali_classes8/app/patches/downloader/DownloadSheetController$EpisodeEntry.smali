.class final Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "EpisodeEntry"
.end annotation


# instance fields
.field volatile activeWaiter:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final ep:I

.field final h5Qualities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field volatile h5Resolved:Z

.field volatile h5Succeeded:Z

.field final inflight:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field volatile knownDuration:J

.field volatile lastError:Ljava/lang/String;

.field volatile lastHttpCode:I

.field volatile offlineFailed:Z

.field final resourceQualities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field volatile resourceResolved:Z

.field volatile resourceSucceeded:Z

.field volatile state:I

.field final variants:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lapp/patches/downloader/DownloadSheetController$VariantData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(I)V
    .locals 3

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    .line 247
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    .line 248
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Qualities:Ljava/util/Set;

    .line 249
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceQualities:Ljava/util/Set;

    .line 250
    const/4 v0, 0x0

    iput v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 251
    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 252
    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    .line 253
    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    .line 254
    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceSucceeded:Z

    .line 255
    iput v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastHttpCode:I

    .line 256
    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    .line 257
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    .line 258
    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 261
    iput p1, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    .line 262
    return-void
.end method


# virtual methods
.method isFullyResolved()Z
    .locals 1

    .line 265
    iget-boolean v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
