.class Lapp/patches/downloader/DownloadSheetController$4;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$binding:Lpy/a0;


# direct methods
.method constructor <init>(Lpy/a0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 430
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$4;->val$binding:Lpy/a0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 434
    :try_start_0
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$4;->val$binding:Lpy/a0;

    iget-object v0, v0, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 435
    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$4;->val$binding:Lpy/a0;

    iget-object v0, v0, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->setResolutionTabsSilent(Ljava/util/List;I)V

    .line 437
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->access$202(Ljava/util/List;)Ljava/util/List;

    .line 438
    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->access$302(I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 439
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 440
    return-void
.end method
