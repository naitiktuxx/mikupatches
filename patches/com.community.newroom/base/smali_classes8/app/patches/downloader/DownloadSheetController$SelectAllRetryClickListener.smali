.class final Lapp/patches/downloader/DownloadSheetController$SelectAllRetryClickListener;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SelectAllRetryClickListener"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->retryFailedSelectAll()V

    return-void
.end method
