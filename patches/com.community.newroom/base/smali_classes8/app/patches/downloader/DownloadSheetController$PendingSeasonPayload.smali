.class final Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PendingSeasonPayload"
.end annotation


# instance fields
.field final groupId:Ljava/lang/String;

.field final lastPageFrom:Ljava/lang/String;

.field final mainBinding:Lpy/a0;

.field final ops:Ljava/lang/String;

.field final pageFrom:Ljava/lang/String;

.field volatile resolution:I

.field final se:I

.field final season:Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

.field final seasonList:Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

.field final subject:Lcom/transsion/moviedetailapi/bean/Subject;

.field final subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lpy/a0;)V
    .locals 0

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->seasonList:Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

    .line 188
    iput-object p2, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->season:Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    .line 189
    iput-object p3, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->subject:Lcom/transsion/moviedetailapi/bean/Subject;

    .line 190
    iput-object p4, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->subjectId:Ljava/lang/String;

    .line 191
    iput p5, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->se:I

    .line 192
    iput p6, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->resolution:I

    .line 193
    iput-object p7, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->groupId:Ljava/lang/String;

    .line 194
    iput-object p8, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->pageFrom:Ljava/lang/String;

    .line 195
    iput-object p9, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->lastPageFrom:Ljava/lang/String;

    .line 196
    iput-object p10, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->ops:Ljava/lang/String;

    .line 197
    iput-object p11, p0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->mainBinding:Lpy/a0;

    .line 198
    return-void
.end method
