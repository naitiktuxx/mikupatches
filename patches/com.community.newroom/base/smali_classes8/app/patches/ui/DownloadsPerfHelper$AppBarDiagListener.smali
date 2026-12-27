.class Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;
.super Ljava/lang/Object;
.source "DownloadsPerfHelper.java"

# interfaces
.implements Lcom/google/android/material/appbar/AppBarLayout$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsPerfHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AppBarDiagListener"
.end annotation


# instance fields
.field private lastOffset:I

.field private lastTimeMs:J

.field private final rv:Landroidx/recyclerview/widget/RecyclerView;

.field private sampleCount:I


# direct methods
.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->rv:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->lastTimeMs:J

    sub-long v2, v0, v2

    iget v4, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->lastOffset:I

    sub-int v4, p2, v4

    iput p2, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->lastOffset:I

    iput-wide v0, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->lastTimeMs:J

    invoke-virtual {p1}, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I

    move-result v0

    if-lez v0, :cond_0

    neg-int v1, v0

    if-gt p2, v1, :cond_0

    if-gez v4, :cond_0

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p1, v1, v4, v2, v3}, Lapp/patches/ui/DownloadsPerfHelper;->maybeHandoffAppBarFling(Lcom/google/android/material/appbar/AppBarLayout;Landroidx/recyclerview/widget/RecyclerView;IJ)V

    :cond_0
    iget p1, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->sampleCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->sampleCount:I

    if-eqz p2, :cond_1

    neg-int v1, v0

    if-eq p2, v1, :cond_1

    and-int/lit8 p1, p1, 0x3

    if-nez p1, :cond_2

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "appBarOff="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " delta="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " range="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " rvY="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " padTop="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;->rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MikuFlingDiag"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method
