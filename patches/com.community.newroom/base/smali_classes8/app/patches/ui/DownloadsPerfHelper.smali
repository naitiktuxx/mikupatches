.class public final Lapp/patches/ui/DownloadsPerfHelper;
.super Ljava/lang/Object;
.source "DownloadsPerfHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;,
        Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;,
        Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;,
        Lapp/patches/ui/DownloadsPerfHelper$SubmitRunnable;,
        Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;,
        Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;,
        Lapp/patches/ui/DownloadsPerfHelper$RvDiagListener;,
        Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;
    }
.end annotation


# static fields
.field private static final sAssetCache:Landroid/util/LruCache;

.field private static sBindStartNs:J

.field private static volatile sCoverOptions:Lcom/bumptech/glide/request/RequestOptions;

.field private static sDlBindCount:J

.field private static sDlBindTotalNs:J

.field private static final sExecutor:Ljava/util/concurrent/ExecutorService;

.field private static sIngBindCount:J

.field private static sIngBindTotalNs:J

.field private static final sMainHandler:Landroid/os/Handler;

.field private static final sMetaCache:Ljava/util/concurrent/ConcurrentHashMap;

.field private static volatile sPendingHandoffMs:J

.field private static volatile sPendingHandoffVy:F

.field private static volatile sScrollMask:I

.field private static final sSubmitGen:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static sVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sMetaCache:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sSubmitGen:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sMainHandler:Landroid/os/Handler;

    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sAssetCache:Landroid/util/LruCache;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachFlingDiagnostics(Landroidx/recyclerview/widget/RecyclerView;ZLcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;)V
    .locals 2

    if-nez p3, :cond_lookup_done

    if-eqz p2, :cond_lookup_done

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_lookup_done

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_lookup_done

    check-cast v0, Landroid/view/View;

    const-string v1, "miku_dl_sticky_downloading"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p3

    const-string v1, "miku_dl_sticky_downloads"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p4

    :cond_lookup_done
    if-eqz p0, :cond_0

    const v0, 0x5f4d4c42

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v0, Lapp/patches/ui/DownloadsPerfHelper$RvDiagListener;

    invoke-direct {v0, p1, p2, p3, p4}, Lapp/patches/ui/DownloadsPerfHelper$RvDiagListener;-><init>(ZLcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V

    :cond_0
    if-eqz p1, :cond_1

    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    const p1, 0x5f4d4c43

    invoke-virtual {p2, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_1

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p1, p3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance p1, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;

    invoke-direct {p1, p0}, Lapp/patches/ui/DownloadsPerfHelper$AppBarDiagListener;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p2, p1}, Lcom/google/android/material/appbar/AppBarLayout;->addOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$g;)V

    :cond_1
    return-void
.end method

.method public static beginBind()V
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    sput-wide v0, Lapp/patches/ui/DownloadsPerfHelper;->sBindStartNs:J

    return-void
.end method

.method public static bindDownloadedItemFast(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V
    .locals 5

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;

    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsPerfHelper;->ensureRefs(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Landroid/view/View;)Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;

    move-result-object p0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1}, Lapp/patches/ui/DownloadsPerfHelper;->buildMetaKey(Lcom/transsion/baselib/db/download/DownloadBean;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lapp/patches/ui/DownloadsPerfHelper;->sMetaCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;

    if-nez v1, :cond_0

    invoke-static {v0, p1}, Lapp/patches/ui/DownloadsPerfHelper;->computeAndCacheMeta(Landroid/content/Context;Lcom/transsion/baselib/db/download/DownloadBean;)Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;

    move-result-object v1

    :cond_0
    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvFileSize:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v2, v1, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->sizeText:Ljava/lang/String;

    iget-object v3, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSizeText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iput-object v2, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSizeText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I

    move-result p1

    const/16 v0, 0xa

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-ne p1, v0, :cond_4

    iget p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSeriesVis:I

    if-eqz p1, :cond_3

    iput v2, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSeriesVis:I

    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvSeriesLine:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvSeriesCount:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvSeriesCount:Landroid/widget/TextView;

    if-eqz p1, :cond_8

    iget-object v0, v1, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->seriesText:Ljava/lang/String;

    iget-object v4, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSeriesText:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    iput-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSeriesText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_4
    iget p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSeriesVis:I

    if-eq p1, v3, :cond_6

    iput v3, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSeriesVis:I

    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvSeriesLine:Landroid/view/View;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvSeriesCount:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    iget-boolean p1, v1, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->fileExists:Z

    if-eqz p1, :cond_7

    move v2, v3

    :cond_7
    iget p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastNoFileVis:I

    if-eq p1, v2, :cond_9

    iput v2, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastNoFileVis:I

    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->layoutNoFileTips:Landroid/view/View;

    if-eqz p1, :cond_9

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_8
    :goto_0
    iget p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastNoFileVis:I

    if-eq p1, v3, :cond_9

    iput v3, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastNoFileVis:I

    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->layoutNoFileTips:Landroid/view/View;

    if-eqz p1, :cond_9

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    :goto_1
    iget-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvReadProgress:Landroid/widget/TextView;

    if-eqz p1, :cond_a

    iget-object v0, v1, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->watchText:Ljava/lang/String;

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastWatchText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    iput-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastWatchText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a
    return-void
.end method

.method public static bindDownloadedProgressFast(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V
    .locals 2

    invoke-static {p1}, Lapp/patches/ui/DownloadsPerfHelper;->invalidateBean(Lcom/transsion/baselib/db/download/DownloadBean;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;

    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsPerfHelper;->ensureRefs(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Landroid/view/View;)Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;

    move-result-object p0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/patches/ui/DownloadsPerfHelper;->computeAndCacheMeta(Landroid/content/Context;Lcom/transsion/baselib/db/download/DownloadBean;)Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;

    move-result-object p1

    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvReadProgress:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object p1, p1, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->watchText:Ljava/lang/String;

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastWatchText:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iput-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastWatchText:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private static buildMetaKey(Lcom/transsion/baselib/db/download/DownloadBean;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getPath()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    const-string v0, ""

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x7c

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getReadProgress()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static computeAndCacheMeta(Landroid/content/Context;Lcom/transsion/baselib/db/download/DownloadBean;)Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;
    .locals 10

    new-instance v0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;

    invoke-direct {v0}, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3, v1}, Loh/b;->a(JI)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    iput-object v2, v0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->sizeText:Ljava/lang/String;

    :cond_0
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I

    move-result v2

    const/16 v3, 0xa

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1

    sget v2, Lcom/transsnet/downloader/R$string;->download_episodes:I

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getCount()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v3, v5, v4

    invoke-virtual {p0, v2, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->seriesText:Ljava/lang/String;

    iput-boolean v1, v0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->fileExists:Z

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->isFileExist()Z

    move-result v2

    iput-boolean v2, v0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->fileExists:Z

    :goto_0
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->isShorts()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getPostId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    sget-object v3, Lep/e;->a:Lep/e;

    invoke-virtual {v3, v2}, Lep/e;->c(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getReadProgress()J

    move-result-wide v2

    :goto_1
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getDuration()Ljava/lang/Long;

    move-result-object v5

    const-wide/16 v6, 0x1

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v5, v8, v6

    if-lez v5, :cond_3

    move-wide v6, v8

    :cond_3
    long-to-float v5, v2

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v5, v8

    long-to-float v6, v6

    div-float/2addr v5, v6

    float-to-int v5, v5

    if-nez v5, :cond_6

    const-wide/16 v5, 0x0

    cmp-long v2, v2, v5

    if-lez v2, :cond_5

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getType()I

    move-result v2

    if-ne v2, v1, :cond_4

    sget v2, Lcom/transsnet/downloader/R$string;->download_listened:I

    goto :goto_2

    :cond_4
    sget v2, Lcom/transsnet/downloader/R$string;->download_watched:I

    :goto_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v4

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_5
    sget v1, Lcom/transsnet/downloader/R$string;->download_not_open:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_6
    const/16 v2, 0x64

    if-lt v5, v2, :cond_7

    sget v1, Lcom/transsnet/downloader/R$string;->download_finished:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_7
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getType()I

    move-result v2

    if-ne v2, v1, :cond_8

    sget v2, Lcom/transsnet/downloader/R$string;->download_listened:I

    goto :goto_3

    :cond_8
    sget v2, Lcom/transsnet/downloader/R$string;->download_watched:I

    :goto_3
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v4

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_4
    if-eqz p0, :cond_9

    iput-object p0, v0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->watchText:Ljava/lang/String;

    :cond_9
    invoke-static {p1}, Lapp/patches/ui/DownloadsPerfHelper;->buildMetaKey(Lcom/transsion/baselib/db/download/DownloadBean;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lapp/patches/ui/DownloadsPerfHelper;->sMetaCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x400

    if-le v1, v2, :cond_a

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_a
    invoke-virtual {p1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static endBind(Ljava/lang/String;Z)V
    .locals 2

    sget-wide v0, Lapp/patches/ui/DownloadsPerfHelper;->sBindStartNs:J

    invoke-static {p0, v0, v1, p1}, Lapp/patches/ui/DownloadsPerfHelper;->logBindTiming(Ljava/lang/String;JZ)V

    return-void
.end method

.method public static ensureCoverOptions(Landroid/content/Context;)Lcom/bumptech/glide/request/RequestOptions;
    .locals 3

    sget-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sCoverOptions:Lcom/bumptech/glide/request/RequestOptions;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x42e80000    # 116.0f

    mul-float/2addr v0, p0

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    const/high16 v2, 0x42840000    # 66.0f

    mul-float/2addr p0, v2

    add-float/2addr p0, v1

    float-to-int p0, p0

    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    invoke-virtual {v1, v0, p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/request/RequestOptions;

    sget-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->DATA:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/BaseRequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/request/RequestOptions;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/BaseRequestOptions;->skipMemoryCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-virtual {p0}, Lcom/bumptech/glide/request/BaseRequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/request/RequestOptions;

    sget v0, Lcom/transsion/baseui/R$mipmap;->ic_default_video:I

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/BaseRequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/request/RequestOptions;

    sput-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sCoverOptions:Lcom/bumptech/glide/request/RequestOptions;

    return-object p0
.end method

.method private static ensureRefs(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Landroid/view/View;)Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;
    .locals 2

    const v0, 0x5f4d4c3f

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;

    return-object p0

    :cond_0
    new-instance v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;

    invoke-direct {v1}, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;-><init>()V

    sget v0, Lcom/transsnet/downloader/R$id;->iv_cover:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->ivCover:Landroid/widget/ImageView;

    sget v0, Lcom/transsnet/downloader/R$id;->tv_file_size:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvFileSize:Landroid/widget/TextView;

    sget v0, Lcom/transsnet/downloader/R$id;->tv_series_line:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvSeriesLine:Landroid/view/View;

    sget v0, Lcom/transsnet/downloader/R$id;->tv_series_count:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvSeriesCount:Landroid/widget/TextView;

    sget v0, Lcom/transsnet/downloader/R$id;->layout_no_file_tips:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->layoutNoFileTips:Landroid/view/View;

    sget v0, Lcom/transsnet/downloader/R$id;->tv_read_progress:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    iput-object p0, v1, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->tvReadProgress:Landroid/widget/TextView;

    const p0, 0x5f4d4c3f

    invoke-virtual {p1, p0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-object v1
.end method

.method public static getCachedAssetBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    sget-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sAssetCache:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static getSubmitGen()I
    .locals 1

    sget-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sSubmitGen:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public static invalidateBean(Lcom/transsion/baselib/db/download/DownloadBean;)V
    .locals 1

    if-eqz p0, :cond_0

    sget-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sMetaCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0}, Lapp/patches/ui/DownloadsPerfHelper;->buildMetaKey(Lcom/transsion/baselib/db/download/DownloadBean;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static isScrolling()Z
    .locals 1

    sget v0, Lapp/patches/ui/DownloadsPerfHelper;->sScrollMask:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static loadCover(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x5f4d4c41

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p1, v0, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const-string v0, "http"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "file://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "content://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p2}, Lapp/patches/ui/DownloadsPerfHelper;->getCachedAssetBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance p3, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;

    invoke-direct {p3, p0, p1, p2}, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;-><init>(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V

    sget-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_4
    :try_start_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsPerfHelper;->ensureCoverOptions(Landroid/content/Context;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/bumptech/glide/RequestBuilder;->thumbnail(Lcom/bumptech/glide/RequestBuilder;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    :cond_5
    invoke-virtual {v1, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    return-void

    :cond_7
    :goto_0
    const/4 p0, 0x0

    invoke-virtual {p1, v0, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    sget p0, Lcom/transsion/baseui/R$mipmap;->ic_default_video:I

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_1
    return-void
.end method

.method public static logBindTiming(Ljava/lang/String;JZ)V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x0

    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    move-wide v0, p1

    :cond_0
    const-wide/16 p1, 0x3e8

    div-long p1, v0, p1

    const-string v2, "Downloads"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-wide v2, Lapp/patches/ui/DownloadsPerfHelper;->sDlBindCount:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lapp/patches/ui/DownloadsPerfHelper;->sDlBindCount:J

    sget-wide v4, Lapp/patches/ui/DownloadsPerfHelper;->sDlBindTotalNs:J

    add-long/2addr v4, v0

    sput-wide v4, Lapp/patches/ui/DownloadsPerfHelper;->sDlBindTotalNs:J

    goto :goto_0

    :cond_1
    sget-wide v2, Lapp/patches/ui/DownloadsPerfHelper;->sIngBindCount:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lapp/patches/ui/DownloadsPerfHelper;->sIngBindCount:J

    sget-wide v4, Lapp/patches/ui/DownloadsPerfHelper;->sIngBindTotalNs:J

    add-long/2addr v4, v0

    sput-wide v4, Lapp/patches/ui/DownloadsPerfHelper;->sIngBindTotalNs:J

    :goto_0
    div-long/2addr v4, v2

    const-wide/16 v0, 0x3e8

    div-long/2addr v4, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bind section="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " mode="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_2

    const-string p0, "payload"

    goto :goto_1

    :cond_2
    const-string p0, "full"

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " costUs="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " n="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " avgUs="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MikuBindPerf"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static maybeHandoffAppBarFling(Lcom/google/android/material/appbar/AppBarLayout;Landroidx/recyclerview/widget/RecyclerView;IJ)V
    .locals 5

    sget v0, Lapp/patches/ui/DownloadsPerfHelper;->sPendingHandoffVy:F

    const/high16 v1, 0x43960000    # 300.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, Lapp/patches/ui/DownloadsPerfHelper;->sPendingHandoffMs:J

    sub-long/2addr v1, v3

    const/4 v3, 0x0

    sput v3, Lapp/patches/ui/DownloadsPerfHelper;->sPendingHandoffVy:F

    const-wide/16 v3, 0x320

    cmp-long v1, v1, v3

    if-gtz v1, :cond_3

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-lez v1, :cond_2

    neg-int p2, p2

    int-to-float p2, p2

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr p2, v1

    long-to-float p3, p3

    div-float/2addr p2, p3

    const p3, 0x3f266666    # 0.65f

    mul-float/2addr v0, p3

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    goto :goto_0_calc

    :cond_2
    const p2, 0x3f266666    # 0.65f

    mul-float/2addr p2, v0

    :goto_0_calc
    float-to-int p2, p2

    const/16 p3, 0xfa

    if-le p2, p3, :cond_3

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "handoff AppBar->DownloadsRV vy="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " range="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MikuFlingDiag"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static onAppBarLayoutChild(Lcom/google/android/material/appbar/AppBarLayout;II)V
    .locals 2

    if-ne p1, p2, :cond_0

    sget v0, Lapp/patches/ui/DownloadsPerfHelper;->sScrollMask:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "appBarLayoutChild before="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " after="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " top="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " range="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " scrollMask="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lapp/patches/ui/DownloadsPerfHelper;->sScrollMask:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MikuFlingDiag"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static postMain(Ljava/lang/Runnable;)V
    .locals 1

    sget-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sMainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static precomputeAndSubmit(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Ljava/util/List;)V
    .locals 3

    sget-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sSubmitGen:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, Lcom/blankj/utilcode/util/Utils;->a()Landroid/app/Application;

    move-result-object p1

    new-instance v2, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;

    invoke-direct {v2, p1, p0, v1, v0}, Lapp/patches/ui/DownloadsPerfHelper$PrecomputeRunnable;-><init>(Landroid/content/Context;Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Ljava/util/List;I)V

    sget-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    instance-of v0, p0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    if-eqz v0, :cond_empty_d0

    check-cast p0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->onDownloadedPrecomputed(Lcom/transsnet/downloader/fragment/DownloadedListFragment;Ljava/util/List;)V

    return-void

    :cond_empty_d0
    invoke-virtual {p0, p1}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->D0(Ljava/util/List;)V

    return-void
.end method

.method public static putCachedAssetBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    sget-object v0, Lapp/patches/ui/DownloadsPerfHelper;->sAssetCache:Landroid/util/LruCache;

    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static setNestedScrolling(IZ)V
    .locals 0

    if-nez p0, :cond_0

    const/16 p0, 0x8

    goto :goto_0

    :cond_0
    const/16 p0, 0x10

    :goto_0
    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsPerfHelper;->setScrollBit(IZ)V

    return-void
.end method

.method public static setScrollBit(IZ)V
    .locals 1

    if-eqz p1, :cond_0

    sget p1, Lapp/patches/ui/DownloadsPerfHelper;->sScrollMask:I

    or-int/2addr p0, p1

    sput p0, Lapp/patches/ui/DownloadsPerfHelper;->sScrollMask:I

    goto :goto_0

    :cond_0
    sget p1, Lapp/patches/ui/DownloadsPerfHelper;->sScrollMask:I

    xor-int/lit8 p0, p0, -0x1

    and-int/2addr p0, p1

    sput p0, Lapp/patches/ui/DownloadsPerfHelper;->sScrollMask:I

    :goto_0
    return-void
.end method

.method public static trackAppBarMotion(Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/MotionEvent;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    sput v1, Lapp/patches/ui/DownloadsPerfHelper;->sPendingHandoffVy:F

    sget-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    if-nez p0, :cond_0

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p0

    sput-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/VelocityTracker;->clear()V

    :goto_0
    sget-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return-void

    :cond_1
    sget-object v2, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_2

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_2
    const/4 p1, 0x2

    const/4 v2, 0x4

    if-ne v0, p1, :cond_3

    const/4 p0, 0x1

    invoke-static {v2, p0}, Lapp/patches/ui/DownloadsPerfHelper;->setScrollBit(IZ)V

    return-void

    :cond_3
    const/4 p1, 0x1

    if-eq v0, p1, :cond_4

    const/4 p1, 0x3

    if-ne v0, p1, :cond_6

    :cond_4
    const/4 p1, 0x0

    invoke-static {v2, p1}, Lapp/patches/ui/DownloadsPerfHelper;->setScrollBit(IZ)V

    const/4 p1, 0x1

    if-ne v0, p1, :cond_5

    sget-object p1, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_5

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    sget-object p1, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result p1

    neg-float p1, p1

    cmpl-float v0, p1, v1

    if-lez v0, :cond_5

    sput p1, Lapp/patches/ui/DownloadsPerfHelper;->sPendingHandoffVy:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lapp/patches/ui/DownloadsPerfHelper;->sPendingHandoffMs:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "appBarUp vy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " range="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MikuFlingDiag"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    sget-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 p0, 0x0

    sput-object p0, Lapp/patches/ui/DownloadsPerfHelper;->sVelocityTracker:Landroid/view/VelocityTracker;

    :cond_6
    return-void
.end method
