.class final Lapp/patches/downloader/DownloadSheetController$VariantData;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "VariantData"
.end annotation


# instance fields
.field final durationVal:J

.field final expiresAtMs:J

.field final extSubtitle:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field final fetchedAtMs:J

.field final name:Ljava/lang/String;

.field final postId:Ljava/lang/String;

.field final rawUrl:Ljava/lang/String;

.field volatile resolution:I

.field final resourceId:Ljava/lang/String;

.field final sizeBytes:J

.field final sourceUrl:Ljava/lang/String;

.field final url:Ljava/lang/String;

.field final vipInfo:Lcom/transsion/baselib/db/download/VipInfo;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/transsion/baselib/db/download/VipInfo;Ljava/util/List;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/transsion/baselib/db/download/VipInfo;",
            "Ljava/util/List<",
            "*>;JJ)V"
        }
    .end annotation

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    iput p1, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->resolution:I

    .line 223
    iput-object p2, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->url:Ljava/lang/String;

    .line 224
    iput-object p3, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->rawUrl:Ljava/lang/String;

    .line 225
    iput-object p4, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->resourceId:Ljava/lang/String;

    .line 226
    iput-wide p5, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->sizeBytes:J

    .line 227
    iput-wide p7, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->durationVal:J

    .line 228
    iput-object p9, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->name:Ljava/lang/String;

    .line 229
    iput-object p10, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->postId:Ljava/lang/String;

    .line 230
    iput-object p11, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->sourceUrl:Ljava/lang/String;

    .line 231
    iput-object p12, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    .line 232
    iput-object p13, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->extSubtitle:Ljava/util/List;

    .line 233
    iput-wide p14, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->fetchedAtMs:J

    .line 234
    move-wide/from16 p1, p16

    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->expiresAtMs:J

    .line 235
    return-void
.end method


# virtual methods
.method isExpired(J)Z
    .locals 6

    .line 238
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->url:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 239
    :cond_0
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->rawUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->rawUrl:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->url:Ljava/lang/String;

    :goto_0
    iget-wide v2, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->durationVal:J

    iget-wide v4, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->sizeBytes:J

    invoke-static {v0, v2, v3, v4, v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 240
    :cond_2
    iget-wide v2, p0, Lapp/patches/downloader/DownloadSheetController$VariantData;->expiresAtMs:J

    const-wide/32 v4, 0xea60

    sub-long/2addr v2, v4

    cmp-long p1, p1, v2

    if-ltz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 238
    :cond_4
    :goto_2
    return v1
.end method
