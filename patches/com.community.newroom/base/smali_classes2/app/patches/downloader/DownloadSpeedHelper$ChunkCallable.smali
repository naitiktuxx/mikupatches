.class final Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSpeedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChunkCallable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "Lcom/transsion/moviedetailapi/DownloadItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field final all:I

.field final api:Lqy/a;

.field final chunkFrom:I

.field final chunkTo:I

.field final errorHolder:[Z

.field final holder:[Lcom/tn/lib/net/bean/BaseDto;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation
.end field

.field final pagerMode:I

.field final resolution:I

.field final se:I

.field final subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Ljava/lang/String;",
            "IIIIII[",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;[Z)V"
        }
    .end annotation

    .line 757
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 758
    iput-object p1, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->api:Lqy/a;

    .line 759
    iput-object p2, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->subjectId:Ljava/lang/String;

    .line 760
    iput p3, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->all:I

    .line 761
    iput p4, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->pagerMode:I

    .line 762
    iput p5, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->resolution:I

    .line 763
    iput p6, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->se:I

    .line 764
    iput p7, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->chunkFrom:I

    .line 765
    iput p8, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->chunkTo:I

    .line 766
    iput-object p9, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->holder:[Lcom/tn/lib/net/bean/BaseDto;

    .line 767
    iput-object p10, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->errorHolder:[Z

    .line 768
    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 735
    invoke-virtual {p0}, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/transsion/moviedetailapi/DownloadItem;",
            ">;"
        }
    .end annotation

    .line 772
    iget-object v0, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->api:Lqy/a;

    iget-object v1, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->subjectId:Ljava/lang/String;

    iget v2, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->all:I

    iget v3, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->pagerMode:I

    iget v4, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->resolution:I

    iget v5, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->se:I

    iget v6, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->chunkFrom:I

    iget v7, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->chunkTo:I

    iget-object v8, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->holder:[Lcom/tn/lib/net/bean/BaseDto;

    iget-object v9, p0, Lapp/patches/downloader/DownloadSpeedHelper$ChunkCallable;->errorHolder:[Z

    invoke-static/range {v0 .. v9}, Lapp/patches/downloader/DownloadSpeedHelper;->access$000(Lqy/a;Ljava/lang/String;IIIIII[Lcom/tn/lib/net/bean/BaseDto;[Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
