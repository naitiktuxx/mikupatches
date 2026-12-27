.class Lapp/patches/downloader/DownloadSheetController$SafeNotifyRunnable;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SafeNotifyRunnable"
.end annotation


# instance fields
.field private final adapter:Lcom/transsnet/downloader/adapter/g;

.field private final pos:I


# direct methods
.method constructor <init>(Lcom/transsnet/downloader/adapter/g;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$SafeNotifyRunnable;->adapter:Lcom/transsnet/downloader/adapter/g;

    .line 3
    iput p2, p0, Lapp/patches/downloader/DownloadSheetController$SafeNotifyRunnable;->pos:I

    .line 4
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SafeNotifyRunnable;->adapter:Lcom/transsnet/downloader/adapter/g;

    iget v1, p0, Lapp/patches/downloader/DownloadSheetController$SafeNotifyRunnable;->pos:I

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
