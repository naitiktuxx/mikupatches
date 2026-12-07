.class final Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSpeedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CacheEntry"
.end annotation


# instance fields
.field final dto:Lcom/tn/lib/net/bean/BaseDto;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation
.end field

.field final timestampMs:J


# direct methods
.method constructor <init>(Lcom/tn/lib/net/bean/BaseDto;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;J)V"
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-object p1, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    .line 116
    iput-wide p2, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->timestampMs:J

    .line 117
    return-void
.end method


# virtual methods
.method isExpired(J)Z
    .locals 2

    .line 120
    iget-wide v0, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->timestampMs:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x493e0

    cmp-long p1, p1, v0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
