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
    .locals 4

    iget-object v0, p0, Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;->binding:Lpy/a0;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, v0, Lpy/a0;->g:Landroid/widget/FrameLayout;

    iget-object v0, v0, Lpy/a0;->b:Landroidx/appcompat/widget/LinearLayoutCompat;

    if-eqz v1, :cond_4

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v2, :cond_4

    if-lez v3, :cond_4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getMinimumHeight()I

    move-result v3

    if-eq v3, v2, :cond_2

    invoke-virtual {v1, v2}, Landroid/view/View;->setMinimumHeight(I)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getMinimumHeight()I

    move-result v1

    if-eq v1, v2, :cond_3

    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    return-void
.end method
