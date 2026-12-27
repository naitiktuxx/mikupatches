.class final Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSpeedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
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

.field final expiresAtMs:J

.field final fetchedAtMs:J


# direct methods
.method constructor <init>(Lcom/tn/lib/net/bean/BaseDto;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tn/lib/net/bean/BaseDto<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;JJ)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    .line 45
    iput-wide p2, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->fetchedAtMs:J

    .line 46
    iput-wide p4, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->expiresAtMs:J

    .line 47
    return-void
.end method


# virtual methods
.method isExpired(J)Z
    .locals 2

    .line 50
    iget-object v0, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->dto:Lcom/tn/lib/net/bean/BaseDto;

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lapp/patches/downloader/DownloadSpeedHelper$CacheEntry;->expiresAtMs:J

    cmp-long p1, p1, v0

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
