.class Lapp/patches/downloader/DownloadSheetController$5;
.super Landroidx/recyclerview/widget/RecyclerView$r;
.source "DownloadSheetController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->attachScrollListener(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gen:J

.field final synthetic val$sessionKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .locals 0

    .line 937
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$5;->val$sessionKey:Ljava/lang/String;

    iput-wide p2, p0, Lapp/patches/downloader/DownloadSheetController$5;->val$gen:J

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$r;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 940
    if-nez p2, :cond_0

    .line 941
    iget-object p2, p0, Lapp/patches/downloader/DownloadSheetController$5;->val$sessionKey:Ljava/lang/String;

    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$5;->val$gen:J

    invoke-static {p1, p2, v0, v1}, Lapp/patches/downloader/DownloadSheetController;->forcePrioritizeFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V

    .line 943
    :cond_0
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 2

    .line 947
    iget-object p2, p0, Lapp/patches/downloader/DownloadSheetController$5;->val$sessionKey:Ljava/lang/String;

    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$5;->val$gen:J

    invoke-static {p1, p2, v0, v1}, Lapp/patches/downloader/DownloadSheetController;->access$400(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V

    .line 948
    return-void
.end method
