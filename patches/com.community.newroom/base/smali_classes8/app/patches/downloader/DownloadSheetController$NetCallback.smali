.class Lapp/patches/downloader/DownloadSheetController$NetCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetCallback"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 2
    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 1

    .line 1
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->access$1100()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_done

    .line 2
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3
    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_done
    return-void
.end method

.method public run()V
    .locals 0

    .line 1
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->onNetworkRestored()V

    .line 2
    return-void
.end method
