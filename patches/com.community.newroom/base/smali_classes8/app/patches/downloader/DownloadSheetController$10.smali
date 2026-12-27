.class Lapp/patches/downloader/DownloadSheetController$10;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gen:J

.field final synthetic val$sessionKey:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2017
    iput-wide p1, p0, Lapp/patches/downloader/DownloadSheetController$10;->val$gen:J

    iput-object p3, p0, Lapp/patches/downloader/DownloadSheetController$10;->val$sessionKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2020
    const/4 v0, 0x0

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->access$1302(Z)Z

    .line 2021
    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$10;->val$gen:J

    iget-object v2, p0, Lapp/patches/downloader/DownloadSheetController$10;->val$sessionKey:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->access$1400(JLjava/lang/String;)V

    .line 2022
    return-void
.end method
