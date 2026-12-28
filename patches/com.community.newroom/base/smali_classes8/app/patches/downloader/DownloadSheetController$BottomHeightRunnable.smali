.class final Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BottomHeightRunnable"
.end annotation


# instance fields
.field final binding:Lpy/a0;


# direct methods
.method constructor <init>(Lpy/a0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;->binding:Lpy/a0;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;->binding:Lpy/a0;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->fitBottomButtonTextSizes(Lpy/a0;)V

    :cond_0
    return-void
.end method
