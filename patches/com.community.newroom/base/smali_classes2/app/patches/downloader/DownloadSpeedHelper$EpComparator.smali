.class final Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;
.super Ljava/lang/Object;
.source "DownloadSpeedHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSpeedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EpComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/transsion/moviedetailapi/DownloadItem;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/downloader/DownloadSpeedHelper$1;)V
    .locals 0

    .line 101
    invoke-direct {p0}, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/transsion/moviedetailapi/DownloadItem;Lcom/transsion/moviedetailapi/DownloadItem;)I
    .locals 1

    .line 104
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result p1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 105
    :goto_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v0

    .line 106
    :cond_1
    invoke-static {p1, v0}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 101
    check-cast p1, Lcom/transsion/moviedetailapi/DownloadItem;

    check-cast p2, Lcom/transsion/moviedetailapi/DownloadItem;

    invoke-virtual {p0, p1, p2}, Lapp/patches/downloader/DownloadSpeedHelper$EpComparator;->compare(Lcom/transsion/moviedetailapi/DownloadItem;Lcom/transsion/moviedetailapi/DownloadItem;)I

    move-result p1

    return p1
.end method
