.class public final Lapp/patches/ui/DownloadsUnifiedHelper;
.super Ljava/lang/Object;
.source "DownloadsUnifiedHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/DownloadsUnifiedHelper$DownloadObserver;,
        Lapp/patches/ui/DownloadsUnifiedHelper$CommitRunnable;,
        Lapp/patches/ui/DownloadsUnifiedHelper$ClampRunnable;,
        Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;,
        Lapp/patches/ui/DownloadsUnifiedHelper$ScrollMorphListener;
    }
.end annotation


# static fields
.field public static final INLINE_HEADER_ID:Ljava/lang/String; = "__MIKU_INLINE_DL_HDR__"

.field private static final TAG_BOUNDS:I = 0x5f4d4c51

.field private static final TAG_MORPH:I = 0x5f4d4c52

.field private static volatile sAvailSizeText:Ljava/lang/String;

.field private static volatile sDownloadedList:Ljava/util/List;

.field private static sDownloadingFragRef:Ljava/lang/ref/WeakReference;

.field private static volatile sDownloadingList:Ljava/util/List;

.field private static sFragRef:Ljava/lang/ref/WeakReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, ""

    sput-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sAvailSizeText:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachUnifiedRecycler(Ljava/lang/Object;Landroid/view/View;)V
    .locals 4

    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    const-string v0, "miku_dl_rv_target"

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUiHelper;->disableRecyclerWobble(Landroid/view/View;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_2

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_2
    const v0, 0x5f4d4c52

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v0, Lapp/patches/ui/DownloadsUnifiedHelper$ScrollMorphListener;

    invoke-direct {v0}, Lapp/patches/ui/DownloadsUnifiedHelper$ScrollMorphListener;-><init>()V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V

    :cond_3
    const v0, 0x5f4d4c51

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    new-instance v1, Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;

    invoke-direct {v1, p1}, Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_4
    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncUnifiedRecyclerBounds(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-static {p1}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public static buildCombinedList(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    :cond_1
    if-nez v1, :cond_2

    if-nez v0, :cond_2

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_2
    if-nez v1, :cond_3

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    :cond_3
    if-nez v0, :cond_4

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1

    :cond_4
    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {p2}, Lapp/patches/ui/DownloadsUnifiedHelper;->createInlineHeaderBean(Ljava/lang/String;)Lcom/transsion/baselib/db/download/DownloadBean;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public static computeDockOcclusionPx(Landroid/view/View;Landroid/content/Context;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "tab_bottom"

    const-string v3, "id"

    invoke-static {p1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->isLaidOut()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->isLaidOut()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x2

    new-array v2, p1, [I

    new-array p1, p1, [I

    invoke-virtual {p0, v2}, Landroid/view/View;->getLocationInWindow([I)V

    invoke-virtual {v1, p1}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v1, 0x1

    aget v2, v2, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    add-int/2addr v2, p0

    aget p0, p1, v1

    sub-int/2addr v2, p0

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_1
    const/4 v1, 0x0

    invoke-static {v1, p1}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v1

    invoke-static {p0, p1}, Lapp/patches/ui/DownloadsUiHelper;->getNavBarBottomPx(Landroid/view/View;Landroid/content/Context;)I

    move-result p0

    if-eqz v1, :cond_2

    return p0

    :cond_2
    const/16 v0, 0x40

    invoke-static {p1, v0}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method public static createInlineHeaderBean(Ljava/lang/String;)Lcom/transsion/baselib/db/download/DownloadBean;
    .locals 104

    move-object/from16 v0, p0

    new-instance v1, Lcom/transsion/baselib/db/download/DownloadBean;

    move-object v11, v1

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    const v101, 0xffff

    const/16 v102, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-wide/16 v27, 0x0

    const-wide/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const-wide/16 v46, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const-wide/16 v52, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const-wide/16 v56, 0x0

    const/16 v58, 0x0

    const-wide/16 v59, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    const/16 v66, 0x0

    const/16 v67, 0x0

    const/16 v68, 0x0

    const/16 v69, 0x0

    const/16 v70, 0x0

    const/16 v71, 0x0

    const/16 v72, 0x0

    const/16 v73, 0x0

    const/16 v74, 0x0

    const/16 v75, 0x0

    const/16 v76, 0x0

    const/16 v77, 0x0

    const/16 v78, 0x0

    const/16 v79, 0x0

    const/16 v80, 0x0

    const/16 v81, 0x0

    const/16 v82, 0x0

    const/16 v83, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    const/16 v86, 0x0

    const/16 v87, 0x0

    const/16 v88, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const/16 v92, 0x0

    const/16 v93, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const/16 v96, 0x0

    const/16 v97, 0x0

    const/16 v98, 0x0

    const/16 v99, -0x20

    const/16 v100, -0x1

    const-string v12, ""

    const-string v13, "__MIKU_INLINE_DL_HDR__"

    const-string v14, "Downloads"

    const-string v15, ""

    invoke-direct/range {v11 .. v102}, Lcom/transsion/baselib/db/download/DownloadBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;JIIIJJIIIIIIIIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JIJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x7f01

    invoke-virtual {v1, v2}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    invoke-virtual {v1, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setSizeFormat(Ljava/lang/String;)V

    return-object v1
.end method

.method public static dispatchDownloadingTick(Lcom/transsion/baselib/db/download/DownloadBean;I)V
    .locals 7

    if-eqz p0, :cond_7

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    sget-object p1, Lapp/patches/ui/DownloadsUnifiedHelper;->sFragRef:Ljava/lang/ref/WeakReference;

    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lcom/transsnet/downloader/fragment/DownloadListBaseFragment;->r0()Lcom/transsnet/downloader/adapter/k;

    move-result-object p1

    if-nez p1, :cond_4

    return-void

    :cond_4
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_7

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v5}, Lapp/patches/ui/DownloadsUnifiedHelper;->isDownloadingItem(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-static {v5, v1, v2}, Lapp/patches/ui/DownloadsUnifiedHelper;->sameTask(Lcom/transsion/baselib/db/download/DownloadBean;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    :try_start_0
    invoke-interface {v0, v4, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-virtual {p1, v4, p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(ILjava/lang/Object;)V

    goto :goto_1

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    :goto_1
    nop

    :goto_2
    return-void
.end method

.method private static findDownloadingFragment(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;)Lcom/transsnet/downloader/fragment/DownloadingListFragment;
    .locals 2

    sget-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadingFragRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/fragment/DownloadingListFragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string v0, "DownloadingListFragment"

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->k0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    instance-of v0, p0, Lcom/transsnet/downloader/fragment/DownloadingListFragment;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/transsnet/downloader/fragment/DownloadingListFragment;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getRvForFragment(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "miku_dl_rv_target"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static handleChildClick(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)Z
    .locals 3

    instance-of v0, p0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-ltz p3, :cond_5

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I

    move-result v0

    if-lt p3, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v2

    const/4 v1, 0x1

    if-eqz v2, :cond_2

    return v1

    :cond_2
    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->isDownloadingItem(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->findDownloadingFragment(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;)Lcom/transsnet/downloader/fragment/DownloadingListFragment;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1, p2, p3}, Lcom/transsnet/downloader/fragment/DownloadingListFragment;->A0(Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)V

    :cond_3
    return v1

    :cond_4
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "iv_cover"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, v0, :cond_5

    invoke-virtual {p0, p1, p2, p3}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->B0(Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)V

    const/4 p0, 0x1

    return p0

    :cond_5
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static handleItemClick(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)Z
    .locals 3

    instance-of v0, p0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-ltz p3, :cond_4

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I

    move-result v0

    if-lt p3, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v2

    const/4 v1, 0x1

    if-eqz v2, :cond_2

    return v1

    :cond_2
    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->isDownloadingItem(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->findDownloadingFragment(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;)Lcom/transsnet/downloader/fragment/DownloadingListFragment;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1, p2, p3}, Lcom/transsnet/downloader/fragment/DownloadingListFragment;->B0(Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)V

    :cond_3
    return v1

    :cond_4
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static handleLongClick(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)Z
    .locals 3

    instance-of v0, p0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-ltz p3, :cond_4

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I

    move-result v0

    if-lt p3, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v2

    const/4 v1, 0x1

    if-eqz v2, :cond_2

    return v1

    :cond_2
    invoke-static {v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->isDownloadingItem(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->findDownloadingFragment(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;)Lcom/transsnet/downloader/fragment/DownloadingListFragment;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1, p2, p3}, Lcom/transsnet/downloader/fragment/DownloadingListFragment;->C0(Lcom/transsnet/downloader/adapter/k;Landroid/view/View;I)V

    :cond_3
    return v1

    :cond_4
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isDownloadingItem(Lcom/transsion/baselib/db/download/DownloadBean;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->isInnerRes()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->isFroYouList()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I

    move-result p0

    if-ltz p0, :cond_3

    const/4 v1, 0x7

    if-gt p0, v1, :cond_3

    const/4 v1, 0x5

    if-eq p0, v1, :cond_3

    const/4 v0, 0x1

    :cond_3
    :goto_0
    return v0
.end method

.method public static isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "__MIKU_INLINE_DL_HDR__"

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static onAvailSizeUpdated(Ljava/lang/CharSequence;)V
    .locals 5

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    sput-object p0, Lapp/patches/ui/DownloadsUnifiedHelper;->sAvailSizeText:Ljava/lang/String;

    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sFragRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lcom/transsnet/downloader/fragment/DownloadListBaseFragment;->r0()Lcom/transsnet/downloader/adapter/k;

    move-result-object v0

    if-nez v0, :cond_4

    return-void

    :cond_4
    invoke-virtual {v0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_5

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v4}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSizeFormat()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v1, p0}, Lcom/transsion/baselib/db/download/DownloadBean;->setSizeFormat(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_5
    :goto_2
    return-void

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method public static onDownloadedPrecomputed(Lcom/transsnet/downloader/fragment/DownloadedListFragment;Ljava/util/List;)V
    .locals 1

    if-eqz p1, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
    sput-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadedList:Ljava/util/List;

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->submitCombined(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V

    return-void
.end method

.method public static onDownloadingObserved(Lcom/transsnet/downloader/fragment/DownloadedListFragment;Ljava/util/List;)V
    .locals 1

    if-eqz p1, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
    sput-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadingList:Ljava/util/List;

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->submitCombined(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V

    return-void
.end method

.method public static onListCommitted(Ljava/lang/Object;)V
    .locals 1

    instance-of v0, p0, Lcom/transsnet/downloader/fragment/DownloadedListFragment;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->getRvForFragment(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V

    new-instance v0, Lapp/patches/ui/DownloadsUnifiedHelper$ClampRunnable;

    invoke-direct {v0, p0}, Lapp/patches/ui/DownloadsUnifiedHelper$ClampRunnable;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static registerDownloadedListFragment(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sFragRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_2

    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sFragRef:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    sput-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadingList:Ljava/util/List;

    sput-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadedList:Ljava/util/List;

    :cond_2
    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadListBaseFragment;->s0()Lcom/transsnet/downloader/viewmodel/DownloadViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsnet/downloader/viewmodel/DownloadViewModel;->Q()Landroidx/lifecycle/b0;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_3

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v1, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadingList:Ljava/util/List;

    :cond_3
    invoke-virtual {p0}, Lcom/transsnet/downloader/fragment/DownloadListBaseFragment;->s0()Lcom/transsnet/downloader/viewmodel/DownloadViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsnet/downloader/viewmodel/DownloadViewModel;->Q()Landroidx/lifecycle/b0;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/DownloadsUnifiedHelper$DownloadObserver;

    invoke-direct {v1, p0}, Lapp/patches/ui/DownloadsUnifiedHelper$DownloadObserver;-><init>(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->j(Landroidx/lifecycle/u;Landroidx/lifecycle/c0;)V

    return-void
.end method

.method public static registerDownloadingListFragment(Lcom/transsnet/downloader/fragment/DownloadingListFragment;)V
    .locals 1

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadingFragRef:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method private static sameTask(Lcom/transsion/baselib/db/download/DownloadBean;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_1

    if-eqz p0, :cond_1

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static submitCombined(Lcom/transsnet/downloader/fragment/DownloadedListFragment;)V
    .locals 3

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadingList:Ljava/util/List;

    sget-object v1, Lapp/patches/ui/DownloadsUnifiedHelper;->sDownloadedList:Ljava/util/List;

    sget-object v2, Lapp/patches/ui/DownloadsUnifiedHelper;->sAvailSizeText:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lapp/patches/ui/DownloadsUnifiedHelper;->buildCombinedList(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;->D0(Ljava/util/List;)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyForEmpty(Landroid/view/View;)V

    return-void

    :cond_1
    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->getRvForFragment(Lcom/transsnet/downloader/fragment/DownloadedBaseFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-static {p0}, Lapp/patches/ui/DownloadsUnifiedHelper;->syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static syncStickyForEmpty(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    const-string v2, "miku_dl_sticky_downloading"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const-string v3, "miku_dl_sticky_downloads"

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    const-string v4, "miku_dl_sticky_manage"

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v2, :cond_3

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    const/16 v4, 0x8

    invoke-static {v1, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setTranslationY(F)V

    :cond_3
    if-eqz v3, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v3, v1}, Landroid/view/View;->setAlpha(F)V

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/view/View;->setTranslationY(F)V

    :cond_4
    if-eqz v0, :cond_5

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_5
    return-void
.end method

.method public static syncStickyFromRv(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 12

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    const-string v2, "miku_dl_sticky_downloading"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const-string v3, "miku_dl_sticky_downloads"

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v2, :cond_17

    if-nez v3, :cond_3

    goto/16 :goto_8

    :cond_3
    const-string v4, "miku_dl_sticky_manage"

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    const-string v5, "miku_dl_sticky_badge"

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v5

    const-string v6, "miku_dl_sticky_avail"

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    const-string v7, "miku_dl_sticky_dls_title"

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v7

    instance-of v8, v7, Landroid/widget/TextView;

    if-eqz v8, :cond_4

    invoke-static {}, Lapp/patches/ui/DownloadsUiHelper;->isHindi()Z

    move-result v8

    if-eqz v8, :cond_4

    check-cast v7, Landroid/widget/TextView;

    const-string v8, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_5

    sget-object v7, Lapp/patches/ui/DownloadsUnifiedHelper;->sAvailSizeText:Ljava/lang/String;

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    instance-of v7, v6, Lcom/chad/library/adapter/base/BaseQuickAdapter;

    const/4 v8, 0x0

    const/4 v9, -0x1

    if-eqz v7, :cond_8

    check-cast v6, Lcom/chad/library/adapter/base/BaseQuickAdapter;

    invoke-virtual {v6}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_8

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    move v10, v8

    :goto_0
    if-ge v10, v7, :cond_8

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v11}, Lapp/patches/ui/DownloadsUnifiedHelper;->isInlineHeader(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v11

    if-eqz v11, :cond_6

    move v9, v10

    goto :goto_1

    :cond_6
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/transsion/baselib/db/download/DownloadBean;

    invoke-static {v11}, Lapp/patches/ui/DownloadsUnifiedHelper;->isDownloadingItem(Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v11

    if-eqz v11, :cond_7

    add-int/lit8 v8, v8, 0x1

    :cond_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_8
    :goto_1
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_a

    check-cast v5, Landroid/widget/TextView;

    if-lez v8, :cond_9

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_9
    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_a
    :goto_2
    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    if-gtz v8, :cond_b

    move v8, v6

    goto :goto_5

    :cond_b
    if-gez v9, :cond_c

    move v8, v7

    goto :goto_5

    :cond_c
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v8

    instance-of v10, v8, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v10, :cond_12

    check-cast v8, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v8, v9}, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v5

    invoke-static {p0, v1}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v10

    if-gtz v10, :cond_d

    const/16 v10, 0x2c

    invoke-static {v1, v10}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v10

    :cond_d
    if-eqz v5, :cond_10

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v8

    sub-int/2addr v8, p0

    if-gtz v8, :cond_e

    goto :goto_3

    :cond_e
    if-lt v8, v10, :cond_f

    goto :goto_4

    :cond_f
    int-to-float p0, v8

    int-to-float v8, v10

    div-float/2addr p0, v8

    sub-float v8, v6, p0

    goto :goto_5

    :cond_10
    invoke-virtual {v8}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p0

    if-le p0, v9, :cond_11

    :goto_3
    move v8, v6

    goto :goto_5

    :cond_11
    :goto_4
    move v8, v7

    goto :goto_5

    :cond_12
    move v8, v7

    :goto_5
    const/16 p0, 0x8

    invoke-static {v1, p0}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v9, v8, v1

    const/high16 v10, 0x40000000    # 2.0f

    if-gtz v9, :cond_14

    mul-float/2addr v8, v10

    sub-float v1, v6, v8

    neg-float v6, p0

    mul-float/2addr v6, v8

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3, p0}, Landroid/view/View;->setTranslationY(F)V

    if-eqz v5, :cond_13

    invoke-virtual {v5, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_13
    const/4 p0, 0x1

    goto :goto_6

    :cond_14
    sub-float/2addr v8, v1

    mul-float/2addr v8, v10

    sub-float v1, v6, v8

    mul-float/2addr v1, p0

    invoke-virtual {v2, v7}, Landroid/view/View;->setAlpha(F)V

    neg-float p0, p0

    invoke-virtual {v2, p0}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setTranslationY(F)V

    if-eqz v5, :cond_15

    invoke-virtual {v5, v7}, Landroid/view/View;->setAlpha(F)V

    :cond_15
    const/4 p0, 0x0

    :goto_6
    if-eqz v4, :cond_16

    invoke-virtual {v4, p0}, Landroid/view/View;->setClickable(Z)V

    :cond_16
    const-string p0, "24"

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_17
    :goto_7
    return-void

    :goto_8
    return-void
.end method

.method public static syncUnifiedRecyclerBounds(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 10

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->computeEffectiveStatusBarPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v1

    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUnifiedHelper;->computeDockOcclusionPx(Landroid/view/View;Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0x3e

    invoke-static {v0, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    add-int/2addr v3, v1

    const/4 v4, 0x2

    invoke-static {v0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    const/4 v5, 0x0

    if-ne v2, v3, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    if-eq v2, v4, :cond_4

    :cond_3
    invoke-virtual {p0, v5, v3, v5, v4}, Landroid/view/View;->setPadding(IIII)V

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_5

    const-string v3, "tab_bottom"

    const-string v4, "id"

    invoke-static {v0, v3, v4}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_5

    const v3, 0x5f4d4c51

    invoke-virtual {v2, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_5

    new-instance v4, Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;

    invoke-direct {v4, p0}, Lapp/patches/ui/DownloadsUnifiedHelper$BoundsListener;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v2, v3, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_5
    invoke-static {p0}, Lapp/patches/ui/DownloadsUiHelper;->findFileManagerScope(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_b

    const-string v2, "24"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x2c

    invoke-static {v0, v3}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    add-int/2addr v3, v1

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    const/16 v4, 0xc

    invoke-static {v0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_7

    iget v6, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v6, v4, :cond_7

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    const-string v2, "miku_dl_sticky_host"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_a

    const-string v3, "miku_dl_sticky_box"

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    const-string v4, "miku_dl_sticky_manage"

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const/4 v4, 0x0

    invoke-static {v4, v0}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/ui/DownloadsUiHelper;->isDownloadPanelActivity(Landroid/app/Activity;)Z

    move-result v4

    if-eqz v3, :cond_9

    if-eqz v4, :cond_8

    const/16 v4, 0x3a

    goto :goto_0

    :cond_8
    const/16 v4, 0x10

    :goto_0
    invoke-static {v0, v4}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v6, 0x10

    invoke-static {v0, v6}, Lapp/patches/ui/DownloadsUiHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    if-ne v7, v4, :cond_9_set

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    if-ne v7, v1, :cond_9_set

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    if-eqz v7, :cond_9

    :cond_9_set
    invoke-virtual {v3, v4, v1, v6, v5}, Landroid/view/View;->setPadding(IIII)V

    :cond_9
    if-eqz v2, :cond_a

    const v1, 0x5f4d4c42

    invoke-virtual {v2, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_a

    new-instance v3, Lapp/patches/ui/DownloadsUiHelper$15;

    invoke-direct {v3, p0}, Lapp/patches/ui/DownloadsUiHelper$15;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_a
    invoke-static {p0, v0}, Lapp/patches/ui/DownloadsUiHelper;->syncStickyHeaderBg(Landroid/view/View;Landroid/content/Context;)V

    :cond_b
    return-void
.end method
