.class final Lapp/patches/downloader/DownloadSheetController$MainRetryClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MainRetryClickListener"
.end annotation


# instance fields
.field final fragment:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;


# direct methods
.method constructor <init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$MainRetryClickListener;->fragment:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lapp/patches/downloader/DownloadSheetController$MainRetryClickListener;->fragment:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->retryLoadData()V

    :cond_0
    return-void
.end method
