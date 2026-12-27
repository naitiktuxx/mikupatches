.class Lapp/patches/downloader/DownloadSheetController$6;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->bindEpisodeRowState(Lcom/transsnet/downloader/adapter/g;Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

.field final synthetic val$sessKeySnapshot:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1365
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$6;->val$sessKeySnapshot:Ljava/lang/String;

    iput-object p2, p0, Lapp/patches/downloader/DownloadSheetController$6;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1368
    iget-object p1, p0, Lapp/patches/downloader/DownloadSheetController$6;->val$sessKeySnapshot:Ljava/lang/String;

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$6;->val$entry:Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget v0, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    invoke-static {p1, v0}, Lapp/patches/downloader/DownloadSheetController;->retrySingleEpisode(Ljava/lang/String;I)V

    .line 1369
    return-void
.end method
