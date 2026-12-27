.class Lapp/patches/ui/DownloadsUnifiedHelper$DownloadObserver;
.super Ljava/lang/Object;
.source "DownloadsUnifiedHelper.java"

# interfaces
.implements Landroidx/lifecycle/c0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsUnifiedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DownloadObserver"
.end annotation


# instance fields
.field private final fragRef:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/DownloadsUnifiedHelper$DownloadObserver;->fragRef:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onChanged(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lapp/patches/ui/DownloadsUnifiedHelper$DownloadObserver;->fragRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/util/List;

    invoke-static {v0, p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->onDownloadingObserved(Lcom/transsnet/downloader/fragment/DownloadedListFragment;Ljava/util/List;)V

    :cond_0
    return-void
.end method
