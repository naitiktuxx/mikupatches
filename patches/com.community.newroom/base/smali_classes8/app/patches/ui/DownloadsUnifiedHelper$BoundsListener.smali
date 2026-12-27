.class Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;
.super Ljava/lang/Object;
.source "DownloadsUnifiedHelper.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsUnifiedHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BoundsListener"
.end annotation


# instance fields
.field private final rvRef:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;->rvRef:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    if-ne p2, p6, :cond_1

    if-ne p3, p7, :cond_1

    if-ne p4, p8, :cond_1

    if-ne p5, p9, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;->rvRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_2

    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncUnifiedRecyclerBounds(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_2
    return-void
.end method
