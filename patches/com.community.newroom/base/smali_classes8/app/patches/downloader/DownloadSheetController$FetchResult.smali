.class final Lapp/patches/downloader/DownloadSheetController$FetchResult;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FetchResult"
.end annotation


# instance fields
.field bundle:Lorg/json/JSONObject;

.field error:Ljava/lang/String;

.field httpCode:I

.field rateLimited:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1847
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/downloader/DownloadSheetController$1;)V
    .locals 0

    .line 1847
    invoke-direct {p0}, Lapp/patches/downloader/DownloadSheetController$FetchResult;-><init>()V

    return-void
.end method
