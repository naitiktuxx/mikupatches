.class Lapp/patches/ui/DownloadsUnifiedHelper$ScrollMorphListener;
.super Landroidx/recyclerview/widget/RecyclerView$r;
.source "DownloadsUnifiedHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsUnifiedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ScrollMorphListener"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$r;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lapp/patches/ui/DownloadsPerfHelper;->setScrollBit(IZ)V

    if-nez p2, :cond_1

    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_1
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method
