.class Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;
.super Ljava/lang/Object;
.source "DownloadsPerfHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsPerfHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SubmitRunnable"
.end annotation


# instance fields
.field private final frag:Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

.field private final gen:I

.field private final list:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Ljava/util/List;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;->frag:Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

    iput-object p2, p0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;->list:Ljava/util/List;

    iput p3, p0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;->gen:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->getSubmitGen()I

    move-result v0

    iget v1, p0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;->gen:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;->frag:Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;->frag:Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;->list:Ljava/util/List;

    instance-of v2, v0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    if-eqz v2, :cond_call_d0

    check-cast v0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsUnifiedHelper;->onDownloadedPrecomputed(Lcom/transsnet/downloader/fragment/DownloadedListFragment;Ljava/util/List;)V

    return-void

    :cond_call_d0
    invoke-virtual {v0, v1}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->D0(Ljava/util/List;)V

    :cond_0
    return-void
.end method
