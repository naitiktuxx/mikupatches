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
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 98
    check-cast p1, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 99
    check-cast p2, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 100
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result p1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 101
    :goto_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v0

    .line 102
    :cond_1
    invoke-static {p1, v0}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method
