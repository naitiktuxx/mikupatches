.class public final Lapp/patches/downloader/DownloadSheetController;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/downloader/DownloadSheetController$FetchResult;,
        Lapp/patches/downloader/DownloadSheetController$VariantData;,
        Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;,
        Lapp/patches/downloader/DownloadSheetController$SeasonSession;,
        Lapp/patches/downloader/DownloadSheetController$FetchTask;,
        Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;,
        Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;,
        Lapp/patches/downloader/DownloadSheetController$SelectAllCancelUiRunnable;,
        Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;,
        Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;,
        Lapp/patches/downloader/DownloadSheetController$SelectAllRetryClickListener;
    }
.end annotation


# static fields
.field private static final ACTIVE_VM_JOBS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lkotlinx/coroutines/t1;",
            ">;"
        }
    .end annotation
.end field

.field private static final BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DUB_GEN:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DETAIL_PATH_LOCKS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final DOWNLOAD_RESOLVE_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final ERR_STREAK:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final H5_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final H5_QUEUE:Ljava/util/concurrent/PriorityBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/PriorityBlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final H5_WORKERS:I = 0x1

.field private static final INITIAL_H5_LOOKAHEAD:I = 0x8

.field private static final LINK_EXPIRY_BUFFER_MS:J = 0xea60L

.field private static final LINK_FALLBACK_TTL_MS:J = 0x2932e0L

.field private static final MAIN:Landroid/os/Handler;

.field private static final MANAGED_FRAGMENTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final MOVIE_FALLBACK_ATTEMPTED:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MOVIE_FALLBACK_BEAN_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;"
        }
    .end annotation
.end field

.field private static final PRIO_NEAR:I = 0x2

.field private static final PRIO_PAGE:I = 0x3

.field private static final PRIO_URGENT:I = 0x0

.field private static final PRIO_VISIBLE:I = 0x1

.field private static final RESOURCE_PAGE_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final SEASON_LIST_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEASON_OBSERVER_BOUND:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lapp/patches/downloader/DownloadSheetController$SeasonSession;",
            ">;"
        }
    .end annotation
.end field

.field public static final STATE_FAILED:I = 0x2

.field public static final STATE_LOADING:I = 0x0

.field public static final STATE_READY:I = 0x1

.field private static final TAG:Ljava/lang/String; = "MikuDLDiag"

.field private static final TASK_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

.field private static volatile activeAdapter:Lcom/transsnet/downloader/adapter/g;

.field private static volatile activeFormatSizeListener:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile activeGroupBinding:Lpy/z;

.field private static volatile activeGroupId:Ljava/lang/String;

.field private static volatile activeLanguageKey:Ljava/lang/String;

.field private static volatile activeLastPageFrom:Ljava/lang/String;

.field private static volatile activeMainBinding:Lpy/a0;

.field private static volatile activeOps:Ljava/lang/String;

.field private static volatile activePageFrom:Ljava/lang/String;

.field private static volatile activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private static volatile activeResolution:I

.field private static volatile savedPreferredResolution:I

.field private static volatile activeRetryAction:Ljava/lang/Runnable;

.field private static volatile activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

.field private static volatile activeSeason:I

.field private static volatile activeSelectListener:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile activeSessionKey:Ljava/lang/String;

.field private static volatile activeSubject:Lcom/transsion/moviedetailapi/bean/Subject;

.field private static volatile activeSubjectId:Ljava/lang/String;

.field private static volatile lastCheckedListRef:Ljava/util/List;

.field private static volatile lastFirstBeanRef:Lcom/transsion/baselib/db/download/DownloadBean;

.field private static volatile expectedSeasonSubjectId:Ljava/lang/String;

.field private static volatile lastRenderedTabResolutions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile lastRenderedTabSel:I

.field private static volatile networkCallbackRegistered:Z

.field private static final pendingChangedEps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile pendingSeasonPayload:Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

.field private static volatile batchResolveActive:Z

.field private static volatile lastDownloadTapMs:J

.field private static volatile batchMainDialogRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile batchMainFragRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile uiUpdateScheduled:Z

.field private static final SELECT_ALL_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

.field private static volatile selectAllAutoRetry:Z

.field private static volatile selectAllFailedCount:I

.field private static volatile selectAllLoadedCount:I

.field private static volatile selectAllLoading:Z

.field private static volatile selectAllNoEligibleNotice:Z

.field private static volatile selectAllTotalCount:I

.field private static volatile visibleEndIdx:I

.field private static volatile visibleStartIdx:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 94
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    .line 95
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->DUB_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    .line 96
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->TASK_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    .line 97
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 98
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->ERR_STREAK:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 100
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->ACTIVE_VM_JOBS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 101
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 102
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->DETAIL_PATH_LOCKS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 104
    new-instance v0, Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/PriorityBlockingQueue;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->H5_QUEUE:Ljava/util/concurrent/PriorityBlockingQueue;

    .line 105
    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v8, Lapp/patches/downloader/DownloadSheetController;->H5_QUEUE:Ljava/util/concurrent/PriorityBlockingQueue;

    new-instance v9, Lapp/patches/downloader/DownloadSheetController$1;

    invoke-direct {v9}, Lapp/patches/downloader/DownloadSheetController$1;-><init>()V

    const/4 v3, 0x1

    const/4 v4, 0x1

    const-wide/16 v5, 0x3c

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v2, Lapp/patches/downloader/DownloadSheetController;->H5_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 121
    new-instance v0, Lapp/patches/downloader/DownloadSheetController$2;

    invoke-direct {v0}, Lapp/patches/downloader/DownloadSheetController$2;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->RESOURCE_PAGE_EXEC:Ljava/util/concurrent/ExecutorService;

    .line 130
    new-instance v0, Lapp/patches/downloader/DownloadSheetController$3;

    invoke-direct {v0}, Lapp/patches/downloader/DownloadSheetController$3;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->DOWNLOAD_RESOLVE_EXEC:Ljava/util/concurrent/ExecutorService;

    .line 141
    const-string v0, "default"

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    .line 142
    const/4 v0, 0x0

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 143
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSubjectId:Ljava/lang/String;

    .line 144
    sput v1, Lapp/patches/downloader/DownloadSheetController;->activeSeason:I

    .line 145
    sput v1, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    const/4 v2, 0x0

    sput v2, Lapp/patches/downloader/DownloadSheetController;->savedPreferredResolution:I

    .line 146
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 147
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 148
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    .line 149
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeGroupBinding:Lpy/z;

    .line 150
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSubject:Lcom/transsion/moviedetailapi/bean/Subject;

    .line 151
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeGroupId:Ljava/lang/String;

    .line 152
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activePageFrom:Ljava/lang/String;

    .line 153
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeLastPageFrom:Ljava/lang/String;

    .line 154
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeOps:Ljava/lang/String;

    .line 155
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSelectListener:Lkotlin/jvm/functions/Function2;

    .line 156
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeFormatSizeListener:Lkotlin/jvm/functions/Function1;

    .line 157
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

    .line 158
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeRetryAction:Ljava/lang/Runnable;

    .line 159
    sput v1, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    .line 160
    const/16 v2, 0xf

    sput v2, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    .line 161
    sput-boolean v1, Lapp/patches/downloader/DownloadSheetController;->uiUpdateScheduled:Z

    .line 162
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    sput-object v1, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    .line 163
    const/4 v1, -0x1

    sput v1, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabSel:I

    .line 164
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    .line 165
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lapp/patches/downloader/DownloadSheetController;->MANAGED_FRAGMENTS:Ljava/util/Map;

    .line 166
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lapp/patches/downloader/DownloadSheetController;->SEASON_OBSERVER_BOUND:Ljava/util/Map;

    .line 167
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingSeasonPayload:Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

    .line 168
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->SEASON_LIST_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 169
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_ATTEMPTED:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_BEAN_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->networkCallbackRegistered:Z

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->SELECT_ALL_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllNoEligibleNotice:Z

    sput v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoadedCount:I

    sput v0, Lapp/patches/downloader/DownloadSheetController;->selectAllTotalCount:I

    sput v0, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 78
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->TASK_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$100(Lapp/patches/downloader/DownloadSheetController$FetchTask;)V
    .locals 0

    .line 78
    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->executeFetchTask(Lapp/patches/downloader/DownloadSheetController$FetchTask;)V

    return-void
.end method

.method static synthetic access$1000(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V
    .locals 0

    .line 78
    invoke-static {p0, p1, p2}, Lapp/patches/downloader/DownloadSheetController;->syncQualityTabsForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    return-void
.end method

.method static synthetic access$1100()Landroid/os/Handler;
    .locals 1

    .line 78
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1302(Z)Z
    .locals 0

    .line 78
    sput-boolean p0, Lapp/patches/downloader/DownloadSheetController;->uiUpdateScheduled:Z

    return p0
.end method

.method static synthetic access$1400(JLjava/lang/String;)V
    .locals 0

    .line 78
    invoke-static {p0, p1, p2}, Lapp/patches/downloader/DownloadSheetController;->flushRowUiRefresh(JLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V
    .locals 0

    .line 78
    invoke-static/range {p0 .. p7}, Lapp/patches/downloader/DownloadSheetController;->enqueueEpisodeTask(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V
    .locals 0

    .line 78
    invoke-static {p0, p1, p2}, Lapp/patches/downloader/DownloadSheetController;->applyVariantToBean(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    return-void
.end method

.method static synthetic access$1700()Lcom/transsnet/downloader/adapter/g;
    .locals 1

    .line 78
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    return-object v0
.end method

.method static synthetic access$1800()V
    .locals 0

    .line 78
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    return-void
.end method

.method static synthetic access$1900(Lpy/a0;Ljava/lang/Runnable;)V
    .locals 0

    .line 78
    invoke-static {p0, p1}, Lapp/patches/downloader/DownloadSheetController;->finishDownloadButtonUi(Lpy/a0;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$2000(Landroid/content/Context;ILjava/util/List;)V
    .locals 0

    .line 78
    invoke-static {p0, p1, p2}, Lapp/patches/downloader/DownloadSheetController;->reportDownloadFailures(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method

.method static synthetic access$202(Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 78
    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2100(Ljava/lang/String;Ljava/lang/String;II)Lapp/patches/downloader/DownloadSheetController$FetchResult;
    .locals 0

    .line 78
    invoke-static {p0, p1, p2, p3}, Lapp/patches/downloader/DownloadSheetController;->fetchH5BundleWithStatus(Ljava/lang/String;Ljava/lang/String;II)Lapp/patches/downloader/DownloadSheetController$FetchResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Ljava/lang/Object;)J
    .locals 2

    .line 78
    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->parseLongFlexible(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$302(I)I
    .locals 0

    .line 78
    sput p0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabSel:I

    return p0
.end method

.method static synthetic access$400(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V
    .locals 0

    .line 78
    invoke-static {p0, p1, p2, p3}, Lapp/patches/downloader/DownloadSheetController;->prioritizeFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V

    return-void
.end method

.method static synthetic access$500()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 78
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$600(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V
    .locals 0

    .line 78
    invoke-static {p0, p1}, Lapp/patches/downloader/DownloadSheetController;->logEpisodeSourceComparison(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    return-void
.end method

.method static synthetic access$700(JLjava/lang/String;I)V
    .locals 0

    .line 78
    invoke-static {p0, p1, p2, p3}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V

    return-void
.end method

.method static synthetic access$800()I
    .locals 1

    .line 78
    sget v0, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    return v0
.end method

.method static synthetic access$900()Ljava/lang/String;
    .locals 1

    .line 78
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    return-object v0
.end method

.method public static activateSeasonList(Lqy/a;Lpy/a0;Lpy/z;Lcom/transsnet/downloader/adapter/g;Landroidx/recyclerview/widget/RecyclerView;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Ljava/lang/Runnable;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqy/a;",
            "Lpy/a0;",
            "Lpy/z;",
            "Lcom/transsnet/downloader/adapter/g;",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Lcom/transsion/moviedetailapi/bean/Subject;",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 846
    move-object/from16 v1, p13

    move-object/from16 v2, p14

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    .line 847
    invoke-static/range {p6 .. p7}, Lapp/patches/downloader/DownloadSheetController;->makeSessionKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 848
    sput-object v5, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 849
    sput-object p6, Lapp/patches/downloader/DownloadSheetController;->activeSubjectId:Ljava/lang/String;

    .line 850
    sput p7, Lapp/patches/downloader/DownloadSheetController;->activeSeason:I

    .line 851
    sput p8, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    .line 852
    sput-object p3, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 853
    sput-object p4, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 854
    sput-object p1, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    .line 855
    sput-object p2, Lapp/patches/downloader/DownloadSheetController;->activeGroupBinding:Lpy/z;

    .line 856
    sput-object p5, Lapp/patches/downloader/DownloadSheetController;->activeSubject:Lcom/transsion/moviedetailapi/bean/Subject;

    .line 857
    sput-object p9, Lapp/patches/downloader/DownloadSheetController;->activeGroupId:Ljava/lang/String;

    .line 858
    sput-object p10, Lapp/patches/downloader/DownloadSheetController;->activePageFrom:Ljava/lang/String;

    .line 859
    sput-object p11, Lapp/patches/downloader/DownloadSheetController;->activeLastPageFrom:Ljava/lang/String;

    .line 860
    sput-object p12, Lapp/patches/downloader/DownloadSheetController;->activeOps:Ljava/lang/String;

    .line 861
    sput-object v2, Lapp/patches/downloader/DownloadSheetController;->activeSelectListener:Lkotlin/jvm/functions/Function2;

    .line 862
    sput-object p15, Lapp/patches/downloader/DownloadSheetController;->activeFormatSizeListener:Lkotlin/jvm/functions/Function1;

    .line 863
    sput-object p16, Lapp/patches/downloader/DownloadSheetController;->activeRetryAction:Ljava/lang/Runnable;

    .line 864
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    .line 865
    const/4 v0, -0x1

    sput v0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabSel:I

    .line 867
    invoke-static/range {p1 .. p2}, Lapp/patches/downloader/DownloadSheetController;->hideMainAndGroupOverlays(Lpy/a0;Lpy/z;)V

    .line 869
    const/4 p2, 0x1

    const/4 v6, 0x0

    if-eqz p3, :cond_6

    .line 870
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 871
    if-eqz v1, :cond_0

    .line 872
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 874
    :cond_0
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 875
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 876
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 877
    if-nez v7, :cond_1

    goto :goto_0

    .line 878
    :cond_1
    invoke-static {p3, v7}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 879
    invoke-virtual {v7, v6}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    .line 880
    goto :goto_0

    .line 882
    :cond_2
    invoke-virtual {v7}, Lcom/transsion/baselib/db/download/DownloadBean;->isCheck()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 883
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 885
    :cond_3
    goto :goto_0

    .line 888
    :cond_4
    :try_start_0
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->h0()Lr6/f;

    move-result-object v0

    .line 889
    if-eqz v0, :cond_5

    .line 890
    invoke-virtual {v0}, Lr6/f;->s()V

    .line 891
    invoke-virtual {v0, p2}, Lr6/f;->t(Z)V

    .line 892
    invoke-virtual {v0, v6}, Lr6/f;->y(Z)V

    .line 893
    invoke-virtual {v0, v6}, Lr6/f;->z(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 895
    :catchall_0
    move-exception v0

    :cond_5
    :goto_1
    nop

    .line 896
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->notifyDataSetChanged()V

    .line 899
    :cond_6
    if-eqz v2, :cond_7

    if-eqz p3, :cond_7

    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 900
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v0

    invoke-static {p3, v0}, Lapp/patches/downloader/DownloadSheetController;->areAllSelectableChecked(Lcom/transsnet/downloader/adapter/g;Ljava/util/List;)Z

    move-result v0

    .line 901
    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v2, v7, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 902
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-static {p1, v0}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V

    .line 903
    goto :goto_2

    .line 904
    :cond_7
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V

    .line 907
    :goto_2
    invoke-static {p4, v5, v3, v4}, Lapp/patches/downloader/DownloadSheetController;->attachScrollListener(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V

    if-eqz p4, :cond_rv_prep_done

    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->registerNetworkCallbackIfNeeded(Landroid/content/Context;)V

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/RecyclerView$j;

    move-result-object v0

    if-eqz v0, :cond_rv_prep_done

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$j;)V

    :cond_rv_prep_done

    .line 909
    nop

    .line 910
    if-eqz v1, :cond_8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, p2

    goto :goto_3

    :cond_8
    move p1, v6

    :goto_3
    const/16 p2, 0xe

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 911
    if-eqz p4, :cond_a

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object p2

    instance-of p2, p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p2, :cond_a

    .line 912
    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 913
    invoke-virtual {p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v0

    .line 914
    invoke-virtual {p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result p2

    .line 915
    if-ltz v0, :cond_9

    move v6, v0

    .line 916
    :cond_9
    if-lt p2, v0, :cond_a

    move p1, p2

    .line 918
    :cond_a
    sput v6, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    .line 919
    sput p1, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    .line 921
    sget-object p2, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 922
    if-eqz p2, :cond_b

    .line 923
    iput-object p0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->lastApi:Lqy/a;

    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v7

    iput-wide v7, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->sessionStartMs:J

    const/4 v0, 0x0

    iput-boolean v0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->firstReadyLogged:Z

    iput-boolean v0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->allVisibleReadyLogged:Z

    .line 924
    invoke-static {v3, v4, p2}, Lapp/patches/downloader/DownloadSheetController;->syncQualityTabsForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 925
    move p6, p1

    move-object p3, p2

    move/from16 p4, p8

    move-wide p1, v3

    move p5, v6

    invoke-static/range {p1 .. p6}, Lapp/patches/downloader/DownloadSheetController;->enqueueMissingForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;III)V

    .line 926
    move-object v0, p3

    invoke-static {p1, p2, p0, v0}, Lapp/patches/downloader/DownloadSheetController;->startBackgroundResourceMetadata(JLqy/a;Lapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 928
    :cond_b
    return-void
.end method

.method private static applyVariantToBean(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V
    .locals 5

    .line 2098
    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->url:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setUrl(Ljava/lang/String;)V

    .line 2099
    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->sourceUrl:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->sourceUrl:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->url:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setSourceUrl(Ljava/lang/String;)V

    .line 2100
    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->resourceId:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->resourceId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2101
    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->resourceId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setResourceId(Ljava/lang/String;)V

    .line 2103
    :cond_1
    iget v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->resolution:I

    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setResolution(I)V

    .line 2104
    iget-wide v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->sizeBytes:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setSize(Ljava/lang/Long;)V

    .line 2105
    iget-wide v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->sizeBytes:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    iget-wide v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->sizeBytes:J

    const/4 v4, 0x1

    invoke-static {v0, v1, v4}, Loh/b;->a(JI)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    :goto_1
    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setSizeFormat(Ljava/lang/String;)V

    .line 2106
    iget-wide v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->durationVal:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    iget-wide v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->durationVal:J

    goto :goto_2

    :cond_3
    if-eqz p2, :cond_4

    iget-wide v0, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    goto :goto_2

    :cond_4
    move-wide v0, v2

    .line 2107
    :goto_2
    cmp-long p2, v0, v2

    if-lez p2, :cond_5

    .line 2108
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/transsion/baselib/db/download/DownloadBean;->setDuration(Ljava/lang/Long;)V

    .line 2110
    :cond_5
    iget-wide v0, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->fetchedAtMs:J

    invoke-virtual {p0, v0, v1}, Lcom/transsion/baselib/db/download/DownloadBean;->setUrlCreateAt(J)V

    .line 2111
    iget-object p2, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    if-eqz p2, :cond_6

    iget-object p2, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    invoke-virtual {p0, p2}, Lcom/transsion/baselib/db/download/DownloadBean;->setVipInfo(Lcom/transsion/baselib/db/download/VipInfo;)V

    .line 2112
    :cond_6
    iget-object p2, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->extSubtitle:Ljava/util/List;

    if-eqz p2, :cond_7

    iget-object p1, p1, Lapp/patches/downloader/DownloadSheetController$VariantData;->extSubtitle:Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/transsion/baselib/db/download/DownloadBean;->setSubtitleList(Ljava/util/List;)V

    .line 2113
    :cond_7
    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;

    move-result-object p1

    .line 2114
    if-eqz p1, :cond_9

    const-string p2, "ph_"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_9

    .line 2116
    :try_start_0
    sget-object p2, Lcom/transsnet/downloader/manager/DownloadEsHelper;->m:Lcom/transsnet/downloader/manager/DownloadEsHelper$a;

    invoke-virtual {p2}, Lcom/transsnet/downloader/manager/DownloadEsHelper$a;->a()Lcom/transsnet/downloader/manager/DownloadEsHelper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/transsnet/downloader/manager/DownloadEsHelper;->q(Ljava/lang/String;)Lcom/transsion/baselib/db/download/DownloadBean;

    move-result-object p1

    .line 2117
    if-eqz p1, :cond_8

    .line 2118
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V

    goto :goto_3

    .line 2120
    :cond_8
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 2122
    :catchall_0
    move-exception p0

    :goto_3
    nop

    .line 2124
    :cond_9
    return-void
.end method

.method private static areAllSelectableChecked(Lcom/transsnet/downloader/adapter/g;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsnet/downloader/adapter/g;",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;)Z"
        }
    .end annotation

    .line 1196
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1197
    :cond_0
    nop

    .line 1198
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 1199
    invoke-static {p0, v2}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 1200
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 1201
    invoke-virtual {v2}, Lcom/transsion/baselib/db/download/DownloadBean;->isCheck()Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    .line 1202
    :cond_2
    goto :goto_0

    .line 1203
    :cond_3
    if-lez v1, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0

    .line 1196
    :cond_5
    :goto_1
    return v0
.end method

.method private static attachScrollListener(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V
    .locals 1

    .line 931
    if-nez p0, :cond_0

    return-void

    .line 932
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

    if-eqz v0, :cond_1

    .line 934
    :try_start_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 935
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 937
    :cond_1
    new-instance v0, Lapp/patches/downloader/DownloadSheetController$5;

    invoke-direct {v0, p1, p2, p3}, Lapp/patches/downloader/DownloadSheetController$5;-><init>(Ljava/lang/String;J)V

    .line 950
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

    .line 951
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V

    .line 952
    return-void
.end method

.method public static bindEpisodeRowState(Lcom/transsnet/downloader/adapter/g;Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcom/transsion/baselib/db/download/DownloadBean;)V
    .locals 18

    .line 1245
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    if-eqz v0, :cond_21

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cleanCardTitleView(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V

    if-nez v1, :cond_0

    goto/16 :goto_b

    .line 1246
    :cond_0
    sget v2, Lcom/transsnet/downloader/R$id;->tv_size:I

    invoke-virtual {v0, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v2

    .line 1247
    sget v3, Lcom/transsnet/downloader/R$id;->v_size_line:I

    invoke-virtual {v0, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v3

    .line 1248
    sget v4, Lcom/transsnet/downloader/R$id;->tv_time:I

    invoke-virtual {v0, v4}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v4

    .line 1249
    instance-of v5, v2, Landroid/widget/TextView;

    if-eqz v5, :cond_20

    instance-of v5, v4, Landroid/widget/TextView;

    if-nez v5, :cond_1

    goto/16 :goto_a

    .line 1251
    :cond_1
    check-cast v2, Landroid/widget/TextView;

    .line 1252
    check-cast v4, Landroid/widget/TextView;

    .line 1253
    sget v5, Lcom/transsnet/downloader/R$id;->iv_check:I

    invoke-virtual {v0, v5}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v5

    .line 1256
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1257
    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1258
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1259
    invoke-virtual {v4, v7, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1260
    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1261
    const v8, -0x66000001

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1262
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1264
    sget-object v8, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    if-eqz v8, :cond_2

    sget-object v8, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v9, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    goto :goto_0

    :cond_2
    move-object v8, v6

    .line 1265
    :goto_0
    const/16 v11, 0x8

    if-eqz v8, :cond_1b

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSe()I

    move-result v12

    iget v13, v8, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    if-eq v12, v13, :cond_3

    const-wide/16 v16, 0x0

    goto/16 :goto_8

    .line 1277
    :cond_3
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v12

    if-eqz v12, :cond_4

    .line 1278
    return-void

    .line 1281
    :cond_4
    iget-object v12, v8, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1282
    if-nez v12, :cond_5

    return-void

    .line 1284
    :cond_5
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v13

    if-lez v13, :cond_6

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v13

    goto :goto_1

    :cond_6
    sget v13, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    .line 1285
    :goto_1
    iget-object v14, v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 1286
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 1287
    const-wide/16 v16, 0x0

    const/4 v9, 0x1

    if-eqz v13, :cond_7

    invoke-virtual {v13, v14, v15}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v10

    if-nez v10, :cond_7

    .line 1288
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_apply_fresh_url

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_apply_fresh_url

    move v10, v9

    goto :goto_2

    :cond_apply_fresh_url
    invoke-static {v1, v13, v12}, Lapp/patches/downloader/DownloadSheetController;->applyVariantToBean(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    move v10, v9

    goto :goto_2

    :cond_7
    move v10, v7

    .line 1290
    :goto_2
    const/high16 v13, 0x3f800000    # 1.0f

    if-eqz v10, :cond_11

    .line 1291
    iget-object v6, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v6, v13}, Landroid/view/View;->setAlpha(F)V

    .line 1292
    iget-object v6, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v6, v9}, Landroid/view/View;->setEnabled(Z)V

    .line 1293
    iget-object v0, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v9}, Landroid/view/View;->setClickable(Z)V

    .line 1294
    if-eqz v5, :cond_8

    .line 1295
    invoke-virtual {v5, v13}, Landroid/view/View;->setAlpha(F)V

    .line 1296
    invoke-virtual {v5, v9}, Landroid/view/View;->setEnabled(Z)V

    .line 1298
    :cond_8
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1299
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSizeFormat()Ljava/lang/String;

    move-result-object v0

    .line 1300
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 1301
    :cond_9
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;

    move-result-object v0

    .line 1302
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v5, v5, v16

    if-lez v5, :cond_a

    .line 1303
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6, v9}, Loh/b;->a(JI)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 1305
    :cond_a
    const-string v0, "Ready"

    .line 1308
    :cond_b
    :goto_3
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1310
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getDuration()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getDuration()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_4

    :cond_c
    move-wide/from16 v5, v16

    .line 1311
    :goto_4
    cmp-long v0, v5, v16

    if-lez v0, :cond_f

    .line 1312
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getCanPlay()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_5

    :cond_d
    const-wide/16 v0, 0x3e8

    mul-long/2addr v5, v0

    .line 1313
    :goto_5
    invoke-static {v5, v6}, Lcom/transsion/baseui/util/TimeUtilKt;->n(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1314
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1315
    if-eqz v3, :cond_e

    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 1316
    :cond_e
    goto :goto_6

    .line 1317
    :cond_f
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1318
    if-eqz v3, :cond_10

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 1320
    :cond_10
    :goto_6
    invoke-static/range {p1 .. p1}, Lapp/patches/downloader/DownloadSheetController;->applySelectAllRowDisabledIfActive(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V

    return-void

    .line 1324
    :cond_11
    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v10

    if-lez v10, :cond_res_fallback_row

    goto :goto_res_ready_row

    :cond_res_fallback_row
    sget v10, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    :goto_res_ready_row
    iget-object v6, v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lapp/patches/downloader/DownloadSheetController$VariantData;

    const/4 v10, 0x0

    if-eqz v6, :cond_row_not_expired

    iget v6, v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    const/4 v10, 0x2

    if-ne v6, v10, :cond_expired_keep_loading

    iget-boolean v6, v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v6, :cond_expired_keep_loading

    iget-boolean v6, v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    if-nez v6, :cond_expired_keep_loading

    const/4 v6, 0x0

    invoke-virtual {v1, v7}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    if-eqz p0, :cond_exp_fail_nocb

    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v10

    if-eqz v10, :cond_exp_fail_nocb

    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_exp_fail_nocb
    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setClickable(Z)V

    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setEnabled(Z)V

    instance-of v1, v5, Landroid/widget/ImageView;

    if-eqz v1, :cond_15

    invoke-virtual {v5, v7}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setSelected(Z)V

    move-object v1, v5

    check-cast v1, Landroid/widget/ImageView;

    sget v10, Lcom/transsnet/downloader/R$drawable;->selector_download_group_check:I

    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_check_15

    :cond_expired_keep_loading
    invoke-static {v8, v12, v9}, Lapp/patches/downloader/DownloadSheetController;->ensureEpisodeTaskQueued(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;Z)V

    goto :goto_loading_state

    :cond_row_not_expired
    const/4 v6, 0x0

    iget-boolean v10, v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v10, :cond_row_still_loading

    .line 1325
    invoke-virtual {v1, v7}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    .line 1326
    if-eqz p0, :cond_12

    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v10

    if-eqz v10, :cond_12

    .line 1327
    invoke-virtual/range {p0 .. p0}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1329
    :cond_12
    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1330
    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setClickable(Z)V

    .line 1331
    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setEnabled(Z)V

    .line 1332
    instance-of v1, v5, Landroid/widget/ImageView;

    if-eqz v1, :cond_13

    .line 1333
    invoke-virtual {v5, v7}, Landroid/view/View;->setEnabled(Z)V

    .line 1334
    invoke-virtual {v5, v7}, Landroid/view/View;->setSelected(Z)V

    .line 1335
    move-object v1, v5

    check-cast v1, Landroid/widget/ImageView;

    sget v10, Lcom/transsnet/downloader/R$drawable;->selector_download_group_check:I

    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1338
    :cond_13
    iget-object v1, v12, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_check_confirmed_empty

    invoke-static {v12, v14, v15}, Lapp/patches/downloader/DownloadSheetController;->hasAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)Z

    move-result v1

    if-eqz v1, :cond_check_confirmed_empty

    goto :goto_unavail_render

    :cond_check_confirmed_empty
    invoke-static {v12}, Lapp/patches/downloader/DownloadSheetController;->isConfirmedNoSources(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Z

    move-result v1

    if-eqz v1, :cond_15

    :goto_unavail_render

    .line 1340
    iget-object v0, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1341
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1342
    const v0, -0x5f5b55

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1343
    invoke-static {v12}, Lapp/patches/downloader/DownloadSheetController;->buildAvailableQualitiesLabel(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1344
    if-eqz v3, :cond_14

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 1345
    :cond_14
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 1348
    :goto_check_15
    :cond_15
    iget-object v0, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v13}, Landroid/view/View;->setAlpha(F)V

    .line 1349
    if-eqz v5, :cond_16

    const v0, 0x3eb33333    # 0.35f

    invoke-virtual {v5, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1350
    :cond_16
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1351
    const/16 v0, -0x7580

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1352
    const-string v0, "Failed to load"

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1353
    if-eqz v3, :cond_17

    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 1354
    :cond_17
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1355
    const-string v0, "Retry"

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1356
    const v0, -0xb2a6

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1357
    invoke-virtual {v4, v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1358
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1359
    const v1, 0x28e50914

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1360
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1361
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1362
    const/16 v0, 0x12

    const/4 v1, 0x2

    invoke-virtual {v4, v0, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1363
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1364
    iget-object v0, v8, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    .line 1365
    new-instance v1, Lapp/patches/downloader/DownloadSheetController$6;

    invoke-direct {v1, v0, v12}, Lapp/patches/downloader/DownloadSheetController$6;-><init>(Ljava/lang/String;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1372
    :goto_7
    invoke-static/range {p1 .. p1}, Lapp/patches/downloader/DownloadSheetController;->applySelectAllRowDisabledIfActive(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V

    return-void

    .line 1376
    :cond_row_still_loading
    invoke-static {v8, v12, v7}, Lapp/patches/downloader/DownloadSheetController;->ensureEpisodeTaskQueued(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;Z)V

    :goto_loading_state
    :cond_18
    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v13}, Landroid/view/View;->setAlpha(F)V

    .line 1377
    iget-object v1, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v9}, Landroid/view/View;->setEnabled(Z)V

    .line 1378
    iget-object v0, v0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v9}, Landroid/view/View;->setClickable(Z)V

    .line 1379
    if-eqz v5, :cond_19

    .line 1380
    invoke-virtual {v5, v13}, Landroid/view/View;->setAlpha(F)V

    .line 1381
    invoke-virtual {v5, v9}, Landroid/view/View;->setEnabled(Z)V

    .line 1383
    :cond_19
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1384
    const v0, 0x77ffffff

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1385
    const-string v0, "Loading details..."

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1386
    if-eqz v3, :cond_1a

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 1387
    :cond_1a
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1388
    invoke-static/range {p1 .. p1}, Lapp/patches/downloader/DownloadSheetController;->applySelectAllRowDisabledIfActive(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V

    return-void

    .line 1265
    :cond_1b
    const-wide/16 v16, 0x0

    .line 1266
    :goto_8
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getDuration()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getDuration()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v0, v5, v16

    if-gtz v0, :cond_1e

    .line 1267
    :cond_1c
    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 1268
    if-eqz v3, :cond_1d

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 1269
    :cond_1d
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_9

    .line 1271
    :cond_1e
    if-eqz v3, :cond_1f

    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 1272
    :cond_1f
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1274
    :goto_9
    return-void

    .line 1249
    :cond_20
    :goto_a
    return-void

    .line 1245
    :cond_21
    :goto_b
    return-void
.end method

.method private static buildAvailableQualitiesLabel(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Ljava/lang/String;
    .locals 7

    .line 1095
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_avail_collect
    :goto_avail_collect
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_avail_built

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v3, :cond_avail_collect

    invoke-virtual {v3, v4, v5}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v6

    if-nez v6, :cond_avail_collect

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_avail_collect

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_avail_collect

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_avail_collect

    :cond_avail_built

    .line 1096
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Only "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1097
    nop

    .line 1098
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 1099
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gtz v3, :cond_1

    goto :goto_0

    .line 1100
    :cond_1
    if-nez v1, :cond_2

    const-string v1, ", "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1101
    :cond_2
    nop

    .line 1102
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x70

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1103
    const/4 v1, 0x0

    goto :goto_0

    .line 1104
    :cond_3
    if-eqz v1, :cond_4

    const-string p0, "Unavailable"

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public static buildInstantDownloadBeans(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;",
            "Lcom/transsion/moviedetailapi/bean/ResourcesSeason;",
            "Lcom/transsion/moviedetailapi/bean/Subject;",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;"
        }
    .end annotation

    .line 713
    move-object/from16 v2, p2

    move-object/from16 v7, p3

    move/from16 v1, p4

    move/from16 v3, p5

    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v27

    .line 714
    move-object/from16 v0, p1

    invoke-static {v7, v0, v2, v1, v3}, Lapp/patches/downloader/DownloadSheetController;->getOrCreateSession(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;II)Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    move-result-object v0

    .line 715
    iget-object v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    .line 716
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 717
    nop

    .line 718
    if-eqz p0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSubjectType()Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 719
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSubjectType()Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_0

    .line 720
    :cond_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectType()Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 721
    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/Subject;->getSubjectType()Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_0

    .line 723
    :cond_1
    const/4 v6, 0x2

    :goto_0
    const-string v26, ""

    if-eqz v2, :cond_2

    const/4 v8, 0x0

    invoke-static {v8, v2}, Lapp/patches/downloader/DownloadSheetController;->resolveLegacyMovieLocalizedTitle(Lcom/transsnet/downloader/bean/DownloadListBean;Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v29, v8

    goto :goto_1

    :cond_2
    move-object/from16 v29, v26

    .line 724
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 726
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 727
    const/4 v12, 0x0

    :goto_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v13

    const-string v14, "ph_"

    const/16 v16, 0x0

    if-ge v12, v13, :cond_f

    .line 728
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 729
    const/16 p0, 0x0

    iget-object v11, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    const/16 p1, 0x1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 730
    if-eqz v11, :cond_3

    iget-object v15, v11, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$VariantData;

    goto :goto_3

    :cond_3
    move-object/from16 v2, v16

    .line 731
    :goto_3
    if-eqz v2, :cond_4

    invoke-virtual {v2, v8, v9}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v15

    if-nez v15, :cond_4

    move/from16 v15, p1

    goto :goto_4

    :cond_4
    move/from16 v15, p0

    .line 736
    :goto_4
    nop

    .line 737
    move-object/from16 v30, v4

    iget-object v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    .line 738
    nop

    .line 739
    nop

    .line 740
    nop

    .line 741
    const-wide/16 v17, 0x0

    if-eqz v15, :cond_b

    .line 742
    iget-object v14, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->resourceId:Ljava/lang/String;

    .line 743
    iget-object v15, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->name:Ljava/lang/String;

    if-eqz v15, :cond_5

    iget-object v15, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->name:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_5

    iget-object v15, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->name:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object/from16 v15, v29

    .line 744
    :goto_5
    move-object/from16 v19, v4

    iget-object v4, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->url:Ljava/lang/String;

    .line 745
    move-object/from16 v20, v4

    move/from16 v31, v5

    iget-wide v4, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->sizeBytes:J

    .line 746
    move-wide/from16 v21, v4

    iget-wide v4, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->durationVal:J

    cmp-long v4, v4, v17

    if-lez v4, :cond_6

    iget-wide v4, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->durationVal:J

    goto :goto_6

    :cond_6
    if-eqz v11, :cond_7

    iget-wide v4, v11, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    goto :goto_6

    :cond_7
    move-wide/from16 v4, v17

    .line 747
    :goto_6
    cmp-long v11, v4, v17

    if-lez v11, :cond_8

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    .line 748
    :cond_8
    iget-object v4, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    if-eqz v4, :cond_9

    iget-object v4, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    goto :goto_7

    :cond_9
    move-object/from16 v4, v19

    .line 749
    :goto_7
    iget-object v5, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->extSubtitle:Ljava/util/List;

    .line 750
    iget-object v11, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->postId:Ljava/lang/String;

    .line 751
    move-object/from16 p1, v4

    iget-object v4, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->sourceUrl:Ljava/lang/String;

    if-eqz v4, :cond_a

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$VariantData;->sourceUrl:Ljava/lang/String;

    goto :goto_8

    :cond_a
    move-object/from16 v2, v20

    .line 752
    :goto_8
    move-object/from16 v25, p1

    move-object/from16 v17, v5

    move-wide/from16 v4, v21

    move-object/from16 v21, v2

    move-object/from16 v2, v16

    move-object/from16 v16, v11

    move-object/from16 v11, v20

    goto :goto_a

    .line 753
    :cond_b
    move-object/from16 v19, v4

    move/from16 v31, v5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 754
    nop

    .line 755
    nop

    .line 756
    nop

    .line 757
    if-eqz v11, :cond_c

    iget-wide v4, v11, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    cmp-long v2, v4, v17

    if-lez v2, :cond_c

    iget-wide v4, v11, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    goto :goto_9

    :cond_c
    move-wide/from16 v4, v17

    .line 758
    :goto_9
    cmp-long v2, v4, v17

    if-lez v2, :cond_d

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-wide/from16 v4, v17

    move-object/from16 v25, v19

    move-object/from16 v11, v26

    move-object/from16 v21, v11

    move-object/from16 v15, v29

    move-object/from16 v17, v16

    goto :goto_a

    :cond_d
    move-object/from16 v2, v16

    move-wide/from16 v4, v17

    move-object/from16 v25, v19

    move-object/from16 v11, v26

    move-object/from16 v21, v11

    move-object/from16 v15, v29

    move-object/from16 v17, v2

    .line 760
    :goto_a
    move-wide/from16 v18, v8

    new-instance v8, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 761
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 762
    move-object v5, v10

    move-object v10, v15

    move-object/from16 v15, v16

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    .line 763
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const-string v24, ""

    move v9, v12

    const/4 v12, 0x1

    move/from16 v32, v9

    move-object v9, v14

    const-string v14, ""

    move-wide/from16 v33, v18

    move/from16 v18, v1

    move-object v1, v5

    move/from16 v19, v13

    move-object v13, v4

    move-wide/from16 v4, v33

    invoke-direct/range {v8 .. v25}, Lcom/transsion/moviedetailapi/DownloadItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;IILjava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/transsion/baselib/db/download/VipInfo;)V

    .line 764
    if-eqz v2, :cond_e

    invoke-virtual {v8, v2}, Lcom/transsion/moviedetailapi/DownloadItem;->setDuration(Ljava/lang/Long;)V

    .line 765
    :cond_e
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 727
    add-int/lit8 v12, v32, 0x1

    move-object/from16 v2, p2

    move-object v10, v1

    move-wide v8, v4

    move-object/from16 v4, v30

    move/from16 v5, v31

    move/from16 v1, p4

    goto/16 :goto_2

    .line 768
    :cond_f
    move/from16 v31, v5

    move-object v1, v10

    const/16 p0, 0x0

    const/16 p1, 0x1

    new-instance v3, Lcom/transsnet/downloader/bean/DownloadListBean;

    .line 771
    if-eqz p2, :cond_10

    invoke-virtual/range {p2 .. p2}, Lcom/transsion/moviedetailapi/bean/Subject;->getCover()Lcom/transsion/moviedetailapi/bean/Cover;

    move-result-object v2

    goto :goto_b

    :cond_10
    move-object/from16 v2, v16

    .line 777
    :goto_b
    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 778
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 779
    if-eqz p2, :cond_11

    invoke-virtual/range {p2 .. p2}, Lcom/transsion/moviedetailapi/bean/Subject;->getDurationSeconds()Ljava/lang/Integer;

    move-result-object v4

    goto :goto_c

    :cond_11
    move-object/from16 v4, v16

    .line 780
    :goto_c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v15

    .line 782
    if-eqz p2, :cond_12

    invoke-virtual/range {p2 .. p2}, Lcom/transsion/moviedetailapi/bean/Subject;->getGenre()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v17, v5

    goto :goto_d

    :cond_12
    move-object/from16 v17, v16

    .line 785
    :goto_d
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    .line 786
    if-eqz p2, :cond_13

    invoke-virtual/range {p2 .. p2}, Lcom/transsion/moviedetailapi/bean/Subject;->getCountryName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v21, v5

    goto :goto_e

    :cond_13
    move-object/from16 v21, v16

    .line 787
    :goto_e
    if-eqz p2, :cond_14

    invoke-virtual/range {p2 .. p2}, Lcom/transsion/moviedetailapi/bean/Subject;->getReleaseDate()Ljava/lang/String;

    move-result-object v16

    :cond_14
    move-object/from16 v22, v16

    add-int/lit8 v5, v31, -0x1

    .line 790
    move/from16 v8, p0

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v25

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    const/4 v5, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v11, v29

    move-object v9, v4

    move-object v4, v1

    move-object v1, v14

    move-object v14, v9

    move-object/from16 v26, v0

    move v10, v6

    move-object/from16 v9, v29

    move-object v6, v2

    move/from16 v29, v8

    move/from16 v2, p1

    move-object/from16 v8, p6

    invoke-direct/range {v3 .. v26}, Lcom/transsnet/downloader/bean/DownloadListBean;-><init>(Ljava/util/List;Lcom/transsion/moviedetailapi/bean/Pager;Lcom/transsion/moviedetailapi/bean/Cover;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/transsion/moviedetailapi/bean/ShortTVFavInfo;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ZIILcom/transsion/baselib/db/download/VipInfo;)V

    .line 793
    move-object/from16 v33, v9

    move-object v9, v7

    move-object/from16 v7, v33

    sget-object v0, Lcom/transsnet/downloader/util/DownloadUtil;->a:Lcom/transsnet/downloader/util/DownloadUtil;

    const/4 v8, 0x0

    move/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object v12, v1

    move v13, v2

    move-object v1, v3

    move/from16 v14, v29

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    invoke-virtual/range {v0 .. v8}, Lcom/transsnet/downloader/util/DownloadUtil;->x(Lcom/transsnet/downloader/bean/DownloadListBean;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 795
    if-nez v0, :cond_15

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_15
    move-object v1, v0

    .line 797
    move v2, v14

    :goto_f
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_19

    .line 798
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 799
    if-nez v0, :cond_16

    goto :goto_11

    .line 800
    :cond_16
    invoke-virtual {v0, v2}, Lcom/transsion/baselib/db/download/DownloadBean;->setIndex(I)V

    .line 801
    invoke-virtual {v0, v2}, Lcom/transsion/baselib/db/download/DownloadBean;->setResourcePosition(I)V

    .line 802
    invoke-virtual {v0}, Lcom/transsion/baselib/db/download/DownloadBean;->getResourceId()Ljava/lang/String;

    move-result-object v3

    .line 803
    if-eqz v3, :cond_18

    invoke-virtual {v3, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_18

    .line 805
    :try_start_0
    sget-object v4, Lcom/transsnet/downloader/manager/DownloadEsHelper;->m:Lcom/transsnet/downloader/manager/DownloadEsHelper$a;

    invoke-virtual {v4}, Lcom/transsnet/downloader/manager/DownloadEsHelper$a;->a()Lcom/transsnet/downloader/manager/DownloadEsHelper;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/transsnet/downloader/manager/DownloadEsHelper;->q(Ljava/lang/String;)Lcom/transsion/baselib/db/download/DownloadBean;

    move-result-object v3

    .line 806
    if-eqz v3, :cond_17

    .line 807
    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->getStatus()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V

    .line 808
    invoke-virtual {v0, v13}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_10

    .line 810
    :catchall_0
    move-exception v0

    :cond_17
    :goto_10
    goto :goto_11

    .line 812
    :cond_18
    invoke-virtual {v0, v14}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V

    .line 797
    :goto_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 816
    :cond_19
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v2

    sub-long v2, v2, v27

    .line 817
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "subj="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " se="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " res="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " rows="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 819
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " durMs="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 817
    const-string v2, "INSTANT_LIST_BUILT"

    invoke-static {v2, v4, v5, v0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 820
    return-object v1
.end method

.method public static buildResolutionItems(Lcom/transsion/moviedetailapi/bean/ResourcesSeason;I)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsion/moviedetailapi/bean/ResourcesSeason;",
            "I)",
            "Ljava/util/List<",
            "Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;",
            ">;"
        }
    .end annotation

    .line 631
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 632
    if-eqz p0, :cond_2

    .line 633
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 634
    if-eqz p0, :cond_2

    .line 635
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->computeLiveAvailableResolutions(J)Ljava/util/List;

    move-result-object v0

    .line 636
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 637
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 638
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 639
    new-instance v3, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    if-ne v4, p1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    move v7, v2

    const/4 v8, 0x0

    iget-object v9, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    const-wide/16 v5, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;-><init>(IJZILcom/transsion/baselib/db/download/VipInfo;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 640
    goto :goto_0

    .line 641
    :cond_1
    return-object v1

    .line 645
    :cond_2
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static cacheSeasonList(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)V
    .locals 2

    .line 2418
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 2419
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SEASON_LIST_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "|lang="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2421
    :cond_0
    return-void
.end method

.method public static cancelOldRequests(Ljava/lang/String;)V
    .locals 6

    .line 370
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->cancelSelectAllLoading(Ljava/lang/String;)V

    const-string v4, "sheet_open"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_reset_dub

    const-string v4, "onDestroy"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_reset_dub

    const-string v4, "retry"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_keep_dub

    :cond_reset_dub
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->DUB_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const-string v4, "sheet_open"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_keep_dub

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->initSheetQualityState()V

    :cond_keep_dub
    .line 371
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " resetDub="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CANCEL"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 372
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->ACTIVE_VM_JOBS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-nez v5, :cond_cancel_entry

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    const-string v4, "dub"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_cancel_entry

    goto :goto_0

    :cond_cancel_entry
    .line 373
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/t1;

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    .line 376
    :try_start_0
    invoke-interface {v2, v3}, Lkotlinx/coroutines/t1;->cancel(Ljava/util/concurrent/CancellationException;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :cond_0

    :catchall_0
    move-exception v2

    .line 379
    :cond_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    goto :goto_0

    .line 380
    :cond_1
    const/4 v1, 0x0

    .line 381
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->H5_QUEUE:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/PriorityBlockingQueue;->clear()V

    .line 382
    sput-object v1, Lapp/patches/downloader/DownloadSheetController;->pendingSeasonPayload:Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

    .line 383
    sput-object v1, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 384
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    .line 385
    const/4 p0, -0x1

    sput p0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabSel:I

    .line 386
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->clearAllInflight()V

    .line 387
    return-void
.end method

.method private static clearAllInflight()V
    .locals 5

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_sess_next
    :goto_sess
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_done

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    if-eqz v1, :cond_sess_next

    iget-object v1, v1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_ep_iter

    goto :goto_sess

    :cond_ep_iter
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_ep_next
    :goto_ep
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_sess_next

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v2, :cond_ep_next

    iget-object v3, v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v3, :cond_waiter

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_waiter
    iget-object v3, v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v3, :cond_ep_next

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    iput-object v3, v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    goto :goto_ep

    :cond_done
    return-void
.end method

.method private static onH5SuccessPacing()V
    .locals 6

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->ERR_STREAK:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-lez v1, :cond_pace

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v1

    if-gez v1, :cond_pace

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_pace
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xb4

    add-long/2addr v0, v2

    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v3, v0, v4

    if-lez v3, :cond_ret

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    :cond_ret
    return-void
.end method

.method private static clearBeanLinkKeepingMeta(Lcom/transsion/baselib/db/download/DownloadBean;Ljava/lang/String;II)V
    .locals 3

    .line 2127
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setUrl(Ljava/lang/String;)V

    .line 2128
    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setSourceUrl(Ljava/lang/String;)V

    .line 2129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ph_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/baselib/db/download/DownloadBean;->setResourceId(Ljava/lang/String;)V

    .line 2130
    const-wide/16 p1, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/baselib/db/download/DownloadBean;->setSize(Ljava/lang/Long;)V

    .line 2131
    invoke-virtual {p0, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setSizeFormat(Ljava/lang/String;)V

    .line 2132
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/transsion/baselib/db/download/DownloadBean;->setStatus(I)V

    .line 2133
    return-void
.end method

.method public static clearMovieFallbackMark(Ljava/lang/String;)V
    .locals 1

    .line 2414
    if-eqz p0, :cond_0

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_ATTEMPTED:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2415
    :cond_0
    return-void
.end method

.method public static clearQualityTabs(Lpy/a0;)V
    .locals 2

    .line 428
    if-eqz p0, :cond_2

    iget-object v0, p0, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 429
    :cond_0
    nop

    .line 430
    new-instance v0, Lapp/patches/downloader/DownloadSheetController$4;

    invoke-direct {v0, p0}, Lapp/patches/downloader/DownloadSheetController$4;-><init>(Lpy/a0;)V

    .line 442
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_1

    .line 443
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 445
    :cond_1
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 447
    :goto_0
    return-void

    .line 428
    :cond_2
    :goto_1
    return-void
.end method

.method private static enqueueEpisodeTask(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lapp/patches/downloader/DownloadSheetController$SeasonSession;",
            "IIIZ",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 1465
    move-object/from16 v8, p7

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    return-void

    .line 1466
    :cond_0
    iget-object v0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1467
    if-nez v0, :cond_2

    .line 1468
    if-eqz v8, :cond_1

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v8, p0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1469
    :cond_1
    return-void

    .line 1471
    :cond_2
    if-eqz v8, :cond_3

    .line 1472
    iput-object v8, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1474
    :cond_3
    if-nez p6, :cond_4

    iget-object v1, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1475
    return-void

    .line 1477
    :cond_4
    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1478
    sget-object v9, Lapp/patches/downloader/DownloadSheetController;->H5_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$FetchTask;

    move-wide v1, p0

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    invoke-direct/range {v0 .. v8}, Lapp/patches/downloader/DownloadSheetController$FetchTask;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V

    invoke-virtual {v9, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 1479
    return-void
.end method

.method private static enqueueMissingForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;III)V
    .locals 2

    .line 1450
    iget-object v0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v1, p4, 0xf

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p5, v0}, Ljava/lang/Math;->max(II)I

    move-result p5

    .line 1451
    invoke-static/range {p0 .. p5}, Lapp/patches/downloader/DownloadSheetController;->enqueueVisibleSlice(JLapp/patches/downloader/DownloadSheetController$SeasonSession;III)V

    .line 1452
    return-void
.end method

.method private static enqueueVisibleSlice(JLapp/patches/downloader/DownloadSheetController$SeasonSession;III)V
    .locals 16

    .line 1435
    move-object/from16 v2, p2

    move/from16 v8, p4

    move/from16 v9, p5

    const/4 v0, 0x0

    invoke-static {v0, v8}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1436
    iget-object v1, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v10, 0x1

    sub-int/2addr v1, v10

    add-int/lit8 v3, v9, 0x8

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 1437
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 1438
    move v14, v0

    :goto_0
    if-gt v14, v11, :cond_2

    .line 1439
    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1440
    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1441
    move/from16 v15, p3

    invoke-static {v0, v15, v12, v13}, Lapp/patches/downloader/DownloadSheetController;->needsH5Fetch(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;IJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1442
    if-gt v14, v9, :cond_0

    move v4, v10

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    move v4, v0

    .line 1443
    :goto_1
    sub-int v0, v14, v8

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 1444
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-wide/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lapp/patches/downloader/DownloadSheetController;->enqueueEpisodeTask(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V

    .line 1438
    :cond_1
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p2

    goto :goto_0

    .line 1447
    :cond_2
    return-void
.end method

.method private static executeFetchTask(Lapp/patches/downloader/DownloadSheetController$FetchTask;)V
    .locals 25

    .line 1662
    move-object/from16 v1, p0

    iget-object v2, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 1663
    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    iget v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1664
    nop

    .line 1666
    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :try_start_0
    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    cmp-long v0, v8, v10

    if-nez v0, :cond_33

    if-nez v3, :cond_0

    goto/16 :goto_6

    .line 1670
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1671
    iget-boolean v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->forceRefresh:Z

    if-nez v0, :cond_4

    iget-boolean v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v0, :cond_4

    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1672
    sget v0, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    invoke-static {v3, v0, v8, v9}, Lapp/patches/downloader/DownloadSheetController;->findAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;IJ)Lapp/patches/downloader/DownloadSheetController$VariantData;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1673
    if-eqz v0, :cond_4

    .line 1674
    nop

    .line 1766
    if-eqz v3, :cond_1

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_1

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_1
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_2

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_2
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_3

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1675
    :cond_3
    return-void

    .line 1679
    :cond_4
    :try_start_1
    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    invoke-static {v2, v8, v9}, Lapp/patches/downloader/DownloadSheetController;->resolveDetailPathCoalesced(Lapp/patches/downloader/DownloadSheetController$SeasonSession;J)Ljava/lang/String;

    move-result-object v0

    .line 1680
    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v10, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    cmp-long v8, v8, v10

    if-eqz v8, :cond_8

    .line 1766
    if-eqz v3, :cond_5

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_5

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_5
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_6

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_6
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_7

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1680
    :cond_7
    return-void

    .line 1681
    :cond_8
    if-eqz v0, :cond_2e

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_9

    goto/16 :goto_5

    .line 1690
    :cond_9
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v8

    if-nez v8, :cond_net_online_fetch

    invoke-static {v1, v2, v3}, Lapp/patches/downloader/DownloadSheetController;->handleOfflineFastFail(Lapp/patches/downloader/DownloadSheetController$FetchTask;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    return-void

    :cond_net_online_fetch
    iget v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->priority:I

    if-nez v8, :cond_a

    const/4 v8, 0x4

    goto :goto_0

    :cond_a
    const/4 v8, 0x4

    .line 1691
    :goto_0
    move v9, v5

    :goto_1
    if-gt v9, v8, :cond_2b

    .line 1692
    iget-wide v10, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v12, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long v10, v10, v12

    if-eqz v10, :cond_e

    .line 1766
    if-eqz v3, :cond_b

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_b

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_b
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_c

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_c
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_d

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1692
    :cond_d
    return-void

    .line 1693
    :cond_e
    :try_start_3
    iget-wide v10, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    invoke-static {v10, v11}, Lapp/patches/downloader/DownloadSheetController;->waitForSharedBackoff(J)Z

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v10, :cond_12

    .line 1766
    if-eqz v3, :cond_f

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_f

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_f
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_10

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_10
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_11

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1693
    :cond_11
    return-void

    .line 1695
    :cond_12
    :try_start_4
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v10

    .line 1696
    iget-object v12, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v13, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v14, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v12, v0, v13, v14}, Lapp/patches/downloader/DownloadSheetController;->fetchH5BundleWithStatus(Ljava/lang/String;Ljava/lang/String;II)Lapp/patches/downloader/DownloadSheetController$FetchResult;

    move-result-object v12

    .line 1697
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v13

    sub-long v22, v13, v10

    .line 1699
    iget-wide v10, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v13, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v13}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v13

    cmp-long v10, v10, v13

    if-eqz v10, :cond_16

    .line 1700
    const-string v15, "DROP_LATE"

    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v10, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v11, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    iget v12, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const-string v24, ""

    move-object/from16 v18, v0

    move-wide/from16 v16, v8

    move/from16 v19, v10

    move/from16 v20, v11

    move/from16 v21, v12

    invoke-static/range {v15 .. v24}, Lapp/patches/downloader/DownloadDiagLog;->logH5Worker(Ljava/lang/String;JLjava/lang/String;IIIJLjava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1766
    if-eqz v3, :cond_13

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_13

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_13
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_14

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_14
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_15

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1701
    :cond_15
    return-void

    .line 1704
    :cond_16
    :try_start_5
    iget-object v10, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;

    if-eqz v10, :cond_21

    .line 1705
    iget-object v0, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;

    invoke-static {v2, v3, v0}, Lapp/patches/downloader/DownloadSheetController;->ingestH5Bundle(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;Lorg/json/JSONObject;)I

    move-result v0

    .line 1706
    if-lez v0, :cond_1b

    .line 1707
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->onH5SuccessPacing()V

    .line 1708
    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 1709
    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    .line 1710
    iput-boolean v7, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    iput v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 1711
    iget v8, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    iput v8, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastHttpCode:I

    .line 1712
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1713
    nop

    .line 1714
    :try_start_6
    iget-boolean v8, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-eqz v8, :cond_17

    .line 1715
    invoke-static {v2, v3}, Lapp/patches/downloader/DownloadSheetController;->logEpisodeSourceComparison(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 1717
    :cond_17
    const-string v15, "OK"

    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v10, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v11, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v13, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    iget v12, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "variants="

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " h5Q="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Qualities:Ljava/util/Set;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    move-wide/from16 v16, v8

    move-object/from16 v18, v10

    move/from16 v19, v11

    move/from16 v21, v12

    move/from16 v20, v13

    invoke-static/range {v15 .. v24}, Lapp/patches/downloader/DownloadDiagLog;->logH5Worker(Ljava/lang/String;JLjava/lang/String;IIIJLjava/lang/String;)V

    .line 1719
    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v8, v9, v0, v4}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1766
    if-eqz v3, :cond_18

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_18

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_18
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_19

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_19
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_1a

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1720
    :cond_1a
    return-void

    .line 1757
    :catchall_0
    move-exception v0

    move v4, v5

    goto/16 :goto_7

    .line 1722
    :cond_1b
    :try_start_7
    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 1723
    iput-boolean v7, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    .line 1724
    iput-boolean v7, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    iget v0, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    iput v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastHttpCode:I

    .line 1725
    const-string v0, "No streams"

    iput-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    .line 1726
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v3, v8, v9}, Lapp/patches/downloader/DownloadSheetController;->hasAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v4, 0x2

    iput v4, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 1727
    :cond_1c
    iget-boolean v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-eqz v0, :cond_1d

    invoke-static {v2, v3}, Lapp/patches/downloader/DownloadSheetController;->logEpisodeSourceComparison(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 1728
    :cond_1d
    const-string v15, "EMPTY"

    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v4, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v10, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    iget v11, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const-string v24, ""

    move-object/from16 v18, v0

    move/from16 v19, v4

    move-wide/from16 v16, v8

    move/from16 v20, v10

    move/from16 v21, v11

    invoke-static/range {v15 .. v24}, Lapp/patches/downloader/DownloadDiagLog;->logH5Worker(Ljava/lang/String;JLjava/lang/String;IIIJLjava/lang/String;)V

    .line 1730
    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v8, v9, v0, v4}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 1766
    if-eqz v3, :cond_1e

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_1e

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_1e
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_1f

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_1f
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_20

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1731
    :cond_20
    return-void

    .line 1734
    :cond_21
    :try_start_8
    iget v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    iput v4, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastHttpCode:I

    .line 1735
    iget-object v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;

    if-eqz v4, :cond_22

    iget-object v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;

    goto :goto_2

    :cond_22
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "HTTP "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v10, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2
    iput-object v4, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    .line 1736
    iget-boolean v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->rateLimited:Z

    if-nez v4, :cond_24

    iget v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const/16 v10, 0x1ad

    if-eq v4, v10, :cond_24

    iget v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const/16 v10, 0x1f7

    if-eq v4, v10, :cond_24

    iget v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const/16 v10, 0x1f4

    if-ge v4, v10, :cond_24

    iget v4, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    if-nez v4, :cond_23

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v4

    if-eqz v4, :cond_fail_offline_now

    goto :goto_3

    :cond_fail_offline_now
    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    const-string v4, "Offline"

    iput-object v4, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    :cond_23
    move v4, v7

    goto :goto_4

    .line 1738
    :cond_24
    :goto_3
    move v4, v5

    :goto_4
    if-eqz v4, :cond_25

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v4

    if-eqz v4, :cond_25

    if-ge v9, v8, :cond_25

    .line 1739
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->ERR_STREAK:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v19

    .line 1740
    add-int/lit8 v4, v19, -0x1

    const/4 v10, 0x4

    invoke-static {v4, v10}, Ljava/lang/Math;->min(II)I

    move-result v4

    const-wide/16 v10, 0x1

    shl-long/2addr v10, v4

    const-wide/16 v13, 0x1c2

    mul-long/2addr v10, v13

    const-wide/16 v13, 0x1f40

    invoke-static {v13, v14, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 1741
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    const-wide/16 v15, 0xff

    and-long/2addr v13, v15

    .line 1742
    add-long v20, v10, v13

    .line 1743
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    add-long v10, v10, v20

    invoke-virtual {v4, v10, v11}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 1744
    iget-wide v13, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v15, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v4, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v10, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    iget v11, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    move/from16 v16, v4

    move/from16 v17, v10

    move/from16 v18, v11

    invoke-static/range {v13 .. v21}, Lapp/patches/downloader/DownloadDiagLog;->logBackoff(JLjava/lang/String;IIIIJ)V

    .line 1746
    nop

    .line 1691
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    .line 1748
    :cond_25
    const-string v15, "FAIL"

    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v4, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v10, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    iget v11, v12, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "err="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v13, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v18, v0

    move/from16 v19, v4

    move-wide/from16 v16, v8

    move/from16 v20, v10

    move/from16 v21, v11

    invoke-static/range {v15 .. v24}, Lapp/patches/downloader/DownloadDiagLog;->logH5Worker(Ljava/lang/String;JLjava/lang/String;IIIJLjava/lang/String;)V

    .line 1750
    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 1751
    iput-boolean v7, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    .line 1752
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v0

    if-nez v0, :cond_keep_off_fail

    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    :cond_keep_off_fail
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v3, v8, v9}, Lapp/patches/downloader/DownloadSheetController;->hasAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)Z

    move-result v0

    if-nez v0, :cond_26

    const/4 v4, 0x2

    iput v4, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 1753
    :cond_26
    iget-boolean v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-eqz v0, :cond_27

    invoke-static {v2, v3}, Lapp/patches/downloader/DownloadSheetController;->logEpisodeSourceComparison(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 1754
    :cond_27
    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v8, v9, v0, v4}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 1766
    if-eqz v3, :cond_28

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_28

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_28
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_29

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_29
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_2a

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1755
    :cond_2a
    return-void

    .line 1766
    :cond_2b
    if-eqz v3, :cond_2c

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_2c

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_2c
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_2d

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_2d
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_3e

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    goto/16 :goto_9

    .line 1682
    :cond_2e
    :goto_5
    :try_start_9
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v0

    if-nez v0, :cond_dp_online_err

    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    const-string v0, "Offline"

    goto :goto_dp_msg

    :cond_dp_online_err
    const-string v0, "No detail path"

    :goto_dp_msg
    iput-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    .line 1683
    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 1684
    iput-boolean v7, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    .line 1685
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v3, v8, v9}, Lapp/patches/downloader/DownloadSheetController;->hasAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)Z

    move-result v0

    if-nez v0, :cond_2f

    const/4 v4, 0x2

    iput v4, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 1686
    :cond_2f
    iget-wide v8, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v8, v9, v0, v4}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 1766
    if-eqz v3, :cond_30

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_30

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_30
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_31

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_31
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_32

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1687
    :cond_32
    return-void

    .line 1667
    :cond_33
    :goto_6
    :try_start_a
    const-string v8, "DROP_STALE"

    iget-wide v9, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v11, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v12, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v13, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    const-string v17, ""

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    invoke-static/range {v8 .. v17}, Lapp/patches/downloader/DownloadDiagLog;->logH5Worker(Ljava/lang/String;JLjava/lang/String;IIIJLjava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 1766
    if-eqz v3, :cond_34

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v4, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_34

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_34
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_35

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_35
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_36

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1668
    :cond_36
    return-void

    .line 1757
    :catchall_1
    move-exception v0

    move v4, v7

    .line 1758
    :goto_7
    if-eqz v3, :cond_3b

    .line 1759
    :try_start_b
    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 1760
    iput-boolean v7, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    .line 1761
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v8

    if-nez v8, :cond_catch_online

    iput-boolean v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    :cond_catch_online
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v3, v8, v9}, Lapp/patches/downloader/DownloadSheetController;->hasAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)Z

    move-result v8

    if-nez v8, :cond_37

    const/4 v8, 0x2

    iput v8, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 1762
    :cond_37
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    .line 1763
    iget-wide v7, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget v5, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v7, v8, v0, v5}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_8

    .line 1766
    :catchall_2
    move-exception v0

    if-eqz v3, :cond_38

    .line 1767
    iget-object v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v7, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v5, :cond_38

    .line 1769
    iget-object v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_38
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v3, :cond_39

    .line 1774
    iget-object v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_39
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v5, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_3a

    iget-object v3, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 1778
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v5, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v5, v3, v4, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {v1, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1787
    :cond_3a
    throw v0

    .line 1766
    :cond_3b
    :goto_8
    if-eqz v3, :cond_3c

    .line 1767
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v5, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1768
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_3c

    .line 1769
    iget-object v0, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1770
    iput-object v6, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    .line 1773
    :cond_3c
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_3d

    .line 1774
    iget-object v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1777
    :cond_3d
    iget-wide v3, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_3e

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 1778
    iget-wide v0, v1, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    .line 1779
    nop

    .line 1780
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v4, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {v4, v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    :goto_9
    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1786
    nop

    .line 1788
    :cond_3e
    return-void
.end method

.method public static extractSeasonEpisodeNumbers(Lcom/transsion/moviedetailapi/bean/ResourcesSeason;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsion/moviedetailapi/bean/ResourcesSeason;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 552
    if-nez p0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 553
    :cond_0
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 554
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getAllEp()Ljava/lang/String;

    move-result-object v1

    .line 555
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 556
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 557
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 558
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 559
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 561
    :cond_1
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 562
    if-lez v4, :cond_2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 563
    :catch_0
    move-exception v4

    :cond_2
    :goto_1
    nop

    .line 557
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 566
    :cond_3
    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 567
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getMaxEp()I

    move-result v1

    .line 568
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getResolutions()Ljava/util/List;

    move-result-object p0

    .line 569
    if-eqz p0, :cond_5

    .line 570
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/bean/ResolutionItem;

    .line 571
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getEpNum()I

    move-result v3

    if-le v3, v1, :cond_4

    .line 572
    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getEpNum()I

    move-result v1

    .line 574
    :cond_4
    goto :goto_3

    .line 576
    :cond_5
    if-lez v1, :cond_6

    const/16 p0, 0x1388

    if-gt v1, p0, :cond_6

    .line 577
    const/4 p0, 0x1

    :goto_4
    if-gt p0, v1, :cond_6

    .line 578
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 577
    add-int/lit8 p0, p0, 0x1

    goto :goto_4

    .line 582
    :cond_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static fetchH5BundleWithStatus(Ljava/lang/String;Ljava/lang/String;II)Lapp/patches/downloader/DownloadSheetController$FetchResult;
    .locals 16

    .line 1855
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "id"

    const-string v3, "size"

    const-string v4, "duration"

    const-string v5, "url"

    new-instance v6, Lapp/patches/downloader/DownloadSheetController$FetchResult;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lapp/patches/downloader/DownloadSheetController$FetchResult;-><init>(Lapp/patches/downloader/DownloadSheetController$1;)V

    .line 1856
    const/4 v7, 0x0

    if-lez p2, :cond_0

    move/from16 v8, p2

    goto :goto_0

    :cond_0
    move v8, v7

    :goto_0
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    .line 1857
    if-lez p3, :cond_1

    move/from16 v9, p3

    goto :goto_1

    :cond_1
    move v9, v7

    :goto_1
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    .line 1858
    invoke-static {v0, v1, v8, v9}, Lapp/patches/downloader/DownloadSheetController;->fetchH5DownloadOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lapp/patches/downloader/DownloadSheetController$FetchResult;

    move-result-object v10

    .line 1859
    iget-object v11, v10, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;

    if-eqz v11, :cond_2

    return-object v10

    .line 1860
    :cond_2
    iget-boolean v11, v10, Lapp/patches/downloader/DownloadSheetController$FetchResult;->rateLimited:Z

    if-nez v11, :cond_d

    iget v11, v10, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const/16 v12, 0x1ad

    if-eq v11, v12, :cond_d

    iget v11, v10, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const/16 v12, 0x1f7

    if-ne v11, v12, :cond_3

    goto/16 :goto_4

    .line 1862
    :cond_3
    const-string v11, "0"

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v13, "1"

    if-eqz v12, :cond_4

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 1863
    invoke-static {v0, v1, v13, v13}, Lapp/patches/downloader/DownloadSheetController;->fetchH5DownloadOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lapp/patches/downloader/DownloadSheetController$FetchResult;

    move-result-object v11

    .line 1864
    iget-object v12, v11, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;

    if-eqz v12, :cond_6

    return-object v11

    .line 1865
    :cond_4
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_5

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 1866
    :cond_5
    invoke-static {v0, v1, v11, v11}, Lapp/patches/downloader/DownloadSheetController;->fetchH5DownloadOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lapp/patches/downloader/DownloadSheetController$FetchResult;

    move-result-object v11

    .line 1867
    iget-object v12, v11, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;

    if-eqz v12, :cond_7

    return-object v11

    .line 1865
    :cond_6
    nop

    .line 1871
    :cond_7
    :try_start_0
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "https://h5.aoneroom.com/spa/videoPlayPage/movies/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "?id="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "&type=/movie/detail"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1872
    invoke-static {v0, v1, v8, v9, v11}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1873
    if-eqz v0, :cond_c

    .line 1874
    const-string v1, "streams"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1875
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_c

    .line 1876
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1877
    nop

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_b

    .line 1878
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 1879
    if-nez v8, :cond_8

    move-object/from16 p2, v0

    goto :goto_3

    .line 1880
    :cond_8
    const-string v9, ""

    invoke-virtual {v8, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1881
    const-wide/16 v11, 0x0

    invoke-virtual {v8, v4, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    .line 1882
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    move-wide/from16 p0, v11

    invoke-static {v15}, Lapp/patches/downloader/DownloadSheetController;->parseLongFlexible(Ljava/lang/Object;)J

    move-result-wide v11

    .line 1883
    invoke-static {v9, v13, v14, v11, v12}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v15

    if-eqz v15, :cond_9

    move-object/from16 p2, v0

    goto :goto_3

    .line 1884
    :cond_9
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 1885
    move-object/from16 p2, v0

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1886
    invoke-virtual {v15, v5, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1887
    const-string v0, "resolutions"

    const-string v9, "480"

    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1888
    const-string v8, "resolution"

    const/16 v9, 0x1e0

    invoke-static {v0, v9}, Lapp/patches/downloader/DownloadSheetController;->parseIntFlexible(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v15, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1889
    invoke-virtual {v15, v3, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1890
    cmp-long v0, v13, p0

    if-lez v0, :cond_a

    invoke-virtual {v15, v4, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1891
    :cond_a
    invoke-virtual {v1, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1877
    :goto_3
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p2

    goto :goto_2

    .line 1893
    :cond_b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_c

    .line 1894
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1895
    const-string v2, "downloads"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1896
    const/16 v1, 0xc8

    iput v1, v6, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    .line 1897
    iput-object v0, v6, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1898
    return-object v6

    .line 1902
    :catchall_0
    move-exception v0

    :cond_c
    nop

    .line 1904
    return-object v10

    .line 1860
    :cond_d
    :goto_4
    return-object v10
.end method

.method private static fetchH5DownloadOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lapp/patches/downloader/DownloadSheetController$FetchResult;
    .locals 7

    .line 1908
    const-string v0, ""

    const-string v1, "UTF-8"

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lapp/patches/downloader/DownloadSheetController$FetchResult;-><init>(Lapp/patches/downloader/DownloadSheetController$1;)V

    .line 1909
    nop

    .line 1911
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://h5.aoneroom.com/spa/videoPlayPage/movies/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "?id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "&type=/movie/detail"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1912
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "https://h5.aoneroom.com/wefeed-h5-bff/web/subject/download?subjectId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1913
    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, "&se="

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1914
    invoke-static {p2, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "&ep="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1915
    invoke-static {p3, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "&detail_path="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1916
    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1917
    new-instance p1, Lokhttp3/Request$Builder;

    invoke-direct {p1}, Lokhttp3/Request$Builder;-><init>()V

    .line 1918
    invoke-virtual {p1, p0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string p1, "User-Agent"

    const-string p2, "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    .line 1919
    invoke-virtual {p0, p1, p2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string p1, "Accept"

    const-string p2, "application/json"

    .line 1920
    invoke-virtual {p0, p1, p2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string p1, "Referer"

    .line 1921
    invoke-virtual {p0, p1, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string p1, "X-No-High-Risk-Restrict"

    const-string p2, "1"

    .line 1922
    invoke-virtual {p0, p1, p2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    .line 1923
    invoke-virtual {p0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    .line 1924
    sget-object p1, Lcom/mymovie/playbackfix/H5StreamResolver;->API_CLIENT:Lokhttp3/OkHttpClient;

    invoke-static {p1, p0}, Lapp/patches/downloader/DownloadDiagLog;->executeH5CallWithDiag(Lokhttp3/OkHttpClient;Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v3

    .line 1925
    invoke-virtual {v3}, Lokhttp3/Response;->code()I

    move-result p0

    iput p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    .line 1926
    iget p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const/16 p1, 0x1ad

    const/4 p2, 0x1

    if-eq p0, p1, :cond_11

    iget p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    const/16 p3, 0x1f7

    if-ne p0, p3, :cond_0

    goto/16 :goto_8

    .line 1931
    :cond_0
    invoke-virtual {v3}, Lokhttp3/Response;->isSuccessful()Z

    move-result p0

    if-nez p0, :cond_2

    .line 1932
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "HTTP "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 1933
    nop

    .line 1971
    if-eqz v3, :cond_1

    .line 1972
    :try_start_1
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1933
    :cond_1
    :goto_0
    return-object v2

    .line 1935
    :cond_2
    :try_start_2
    invoke-virtual {v3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    .line 1936
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_3
    move-object p0, v0

    .line 1937
    :goto_1
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4

    goto/16 :goto_6

    .line 1941
    :cond_4
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1942
    const-string p0, "code"

    const/4 v1, 0x0

    invoke-virtual {p3, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 1943
    const-string v4, "message"

    invoke-virtual {p3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1944
    if-eqz p0, :cond_9

    .line 1945
    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    .line 1946
    const-string v1, "limit"

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "frequent"

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "risk"

    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_5

    if-ne p0, p1, :cond_6

    .line 1947
    :cond_5
    iput-boolean p2, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->rateLimited:Z

    .line 1949
    :cond_6
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "code="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_7
    iput-object v4, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 1950
    nop

    .line 1971
    if-eqz v3, :cond_8

    .line 1972
    :try_start_3
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 1950
    :cond_8
    :goto_2
    return-object v2

    .line 1952
    :cond_9
    :try_start_4
    const-string p0, "data"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 1953
    if-eqz p0, :cond_d

    .line 1954
    const-string p1, "limited"

    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 1955
    iput-boolean p2, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->rateLimited:Z

    .line 1956
    const-string p0, "Rate limited"

    iput-object p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 1957
    nop

    .line 1971
    if-eqz v3, :cond_a

    .line 1972
    :try_start_5
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    .line 1957
    :cond_a
    :goto_3
    return-object v2

    .line 1959
    :cond_b
    :try_start_6
    const-string p1, "downloads"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 1960
    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_d

    .line 1961
    iput-object p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->bundle:Lorg/json/JSONObject;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    .line 1962
    nop

    .line 1971
    if-eqz v3, :cond_c

    .line 1972
    :try_start_7
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    .line 1962
    :cond_c
    :goto_4
    return-object v2

    .line 1965
    :cond_d
    :try_start_8
    const-string p0, "No downloads in response"

    iput-object p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 1966
    nop

    .line 1971
    if-eqz v3, :cond_e

    .line 1972
    :try_start_9
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    .line 1966
    :cond_e
    :goto_5
    return-object v2

    .line 1938
    :cond_f
    :goto_6
    :try_start_a
    const-string p0, "Empty body"

    iput-object p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 1939
    nop

    .line 1971
    if-eqz v3, :cond_10

    .line 1972
    :try_start_b
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception p0

    .line 1939
    :cond_10
    :goto_7
    return-object v2

    .line 1927
    :cond_11
    :goto_8
    :try_start_c
    iput-boolean p2, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->rateLimited:Z

    .line 1928
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Rate limited ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->httpCode:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 1929
    nop

    .line 1971
    if-eqz v3, :cond_12

    .line 1972
    :try_start_d
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_9

    :catchall_6
    move-exception p0

    .line 1929
    :cond_12
    :goto_9
    return-object v2

    .line 1967
    :catchall_7
    move-exception p0

    .line 1968
    :try_start_e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_13

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, ":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_13
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lapp/patches/downloader/DownloadSheetController$FetchResult;->error:Ljava/lang/String;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .line 1969
    nop

    .line 1971
    if-eqz v3, :cond_14

    .line 1972
    :try_start_f
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    goto :goto_a

    :catchall_8
    move-exception p0

    .line 1969
    :cond_14
    :goto_a
    return-object v2

    .line 1971
    :catchall_9
    move-exception p0

    if-eqz v3, :cond_15

    .line 1972
    :try_start_10
    invoke-virtual {v3}, Lokhttp3/Response;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    goto :goto_b

    :catchall_a
    move-exception p1

    .line 1974
    :cond_15
    :goto_b
    throw p0
.end method

.method private static findAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;IJ)Lapp/patches/downloader/DownloadSheetController$VariantData;
    .locals 0

    .line 1791
    if-lez p1, :cond_0

    .line 1792
    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 1793
    if-eqz p0, :cond_0

    invoke-virtual {p0, p2, p3}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result p1

    if-nez p1, :cond_0

    return-object p0

    .line 1795
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findNearestResolution(Ljava/util/List;I)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)I"
        }
    .end annotation

    .line 471
    if-eqz p0, :cond_4

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 472
    :cond_0
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 473
    sub-int v1, v0, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 474
    const/4 v2, 0x1

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 475
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 476
    sub-int v4, v3, p1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 477
    if-lt v4, v1, :cond_1

    if-ne v4, v1, :cond_2

    if-le v3, v0, :cond_2

    .line 478
    :cond_1
    nop

    .line 479
    move v0, v3

    move v1, v4

    .line 474
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 482
    :cond_3
    return v0

    .line 471
    :cond_4
    :goto_1
    return p1
.end method

.method public static findResolutionIndex(Ljava/util/List;I)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;",
            ">;I)I"
        }
    .end annotation

    .line 649
    const/4 v0, -0x1

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 650
    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 651
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;->getResolution()I

    move-result v2

    if-ne v2, p1, :cond_1

    return v1

    .line 650
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 653
    :cond_2
    return v0

    .line 649
    :cond_3
    :goto_1
    return v0
.end method

.method public static findSeason(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)Lcom/transsion/moviedetailapi/bean/ResourcesSeason;
    .locals 4

    .line 596
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSeasons()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSeasons()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 597
    :cond_0
    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSeasons()Ljava/util/List;

    move-result-object p0

    .line 598
    nop

    .line 599
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    .line 600
    if-nez v1, :cond_1

    goto :goto_0

    .line 601
    :cond_1
    invoke-virtual {v1}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getSe()I

    move-result v2

    if-ne v2, p1, :cond_2

    return-object v1

    .line 602
    :cond_2
    if-nez v0, :cond_4

    move-object v0, v1

    .line 603
    :cond_4
    goto :goto_0

    .line 604
    :cond_5
    return-object v0

    .line 596
    :cond_6
    :goto_1
    return-object v0
.end method

.method private static finishDownloadButtonUi(Lpy/a0;Ljava/lang/Runnable;)V
    .locals 3

    .line 2278
    if-eqz p0, :cond_3

    .line 2279
    iget-object v0, p0, Lpy/a0;->y:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    iget-object v0, p0, Lpy/a0;->y:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2280
    :cond_0
    iget-object v0, p0, Lpy/a0;->i:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lpy/a0;->i:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 2281
    :cond_1
    iget-object v0, p0, Lpy/a0;->q:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lpy/a0;->q:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 2282
    :cond_2
    iget-object v0, p0, Lpy/a0;->o:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2284
    :cond_3
    if-eqz p1, :cond_4

    .line 2286
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2287
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 2289
    :cond_4
    :goto_1
    return-void
.end method

.method private static flushRowUiRefresh(JLjava/lang/String;)V
    .locals 18

    .line 2027
    move-wide/from16 v0, p0

    move-object/from16 v2, p2

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long v3, v0, v3

    if-nez v3, :cond_12

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_5

    .line 2031
    :cond_0
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 2032
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 2033
    if-eqz v3, :cond_11

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 2038
    :cond_1
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    monitor-enter v4

    .line 2039
    :try_start_0
    sget-object v5, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Integer;

    invoke-interface {v5, v7}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/Integer;

    .line 2040
    sget-object v7, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    invoke-interface {v7}, Ljava/util/Set;->clear()V

    .line 2041
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2042
    invoke-virtual {v3}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v4

    .line 2043
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 2044
    sget v9, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    .line 2045
    nop

    .line 2047
    array-length v10, v5

    move v11, v6

    move v12, v11

    :goto_0
    if-ge v11, v10, :cond_b

    aget-object v13, v5, v11

    .line 2048
    iget-object v14, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->epToIndex:Ljava/util/Map;

    invoke-interface {v14, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    .line 2049
    if-nez v14, :cond_2

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move v4, v6

    goto/16 :goto_2

    .line 2050
    :cond_2
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 2051
    if-ltz v14, :cond_a

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v15

    if-lt v14, v15, :cond_3

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move v4, v6

    goto/16 :goto_2

    .line 2052
    :cond_3
    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 2053
    iget-object v6, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v13}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 2054
    if-eqz v15, :cond_9

    if-nez v6, :cond_4

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    const/4 v4, 0x0

    goto :goto_2

    .line 2056
    :cond_4
    invoke-virtual {v15}, Lcom/transsion/baselib/db/download/DownloadBean;->isCheck()Z

    move-result v13

    .line 2057
    move-object/from16 v16, v4

    iget-object v4, v6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v17, v5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 2058
    if-eqz v4, :cond_5

    invoke-virtual {v4, v7, v8}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v5

    if-nez v5, :cond_5

    .line 2059
    invoke-static {v15, v4, v6}, Lapp/patches/downloader/DownloadSheetController;->applyVariantToBean(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    sget-boolean v4, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    if-eqz v4, :cond_flush_variant_applied

    sget-boolean v4, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-nez v4, :cond_flush_variant_applied

    invoke-static {v3, v15}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v4

    if-eqz v4, :cond_flush_variant_applied

    const/4 v4, 0x1

    invoke-virtual {v15, v4}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    :cond_flush_variant_applied
    const/4 v4, 0x0

    goto :goto_1

    .line 2061
    :cond_5
    if-nez v4, :cond_flush_keep_chk

    iget-boolean v4, v6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v4, :cond_flush_keep_chk

    const/4 v4, 0x0

    invoke-virtual {v15, v4}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    :cond_flush_keep_chk
    iget-object v4, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v5, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-static {v15, v4, v5, v9}, Lapp/patches/downloader/DownloadSheetController;->clearBeanLinkKeepingMeta(Lcom/transsion/baselib/db/download/DownloadBean;Ljava/lang/String;II)V

    const/4 v4, 0x0

    .line 2066
    :goto_1
    const/4 v5, 0x1

    move v12, v5

    .line 2069
    invoke-static {v3, v14}, Lapp/patches/downloader/DownloadSheetController;->safeNotifyItemChanged(Lcom/transsnet/downloader/adapter/g;I)V

    goto :goto_2

    .line 2054
    :cond_9
    move-object/from16 v16, v4

    move-object/from16 v17, v5

    const/4 v4, 0x0

    goto :goto_2

    .line 2051
    :cond_a
    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move v4, v6

    .line 2047
    :goto_2
    add-int/lit8 v11, v11, 0x1

    move v6, v4

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    goto/16 :goto_0

    .line 2073
    :cond_b
    move-object/from16 v16, v4

    move v4, v6

    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->syncQualityTabsForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->maybeLogReadyTimings(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 2075
    if-eqz v12, :cond_c

    .line 2076
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    .line 2080
    :cond_c
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_10

    .line 2081
    nop

    .line 2082
    nop

    .line 2083
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v6, v4

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 2084
    if-nez v1, :cond_d

    goto :goto_3

    .line 2085
    :cond_d
    iget-object v3, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 2086
    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->isFullyResolved()Z

    move-result v3

    if-eqz v3, :cond_e

    .line 2087
    add-int/lit8 v6, v6, 0x1

    .line 2088
    iget-object v1, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    add-int/lit8 v4, v4, 0x1

    .line 2090
    :cond_e
    goto :goto_3

    .line 2091
    :cond_f
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v0

    if-ne v6, v0, :cond_10

    if-nez v4, :cond_10

    .line 2092
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeGroupBinding:Lpy/z;

    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSheetController;->hideMainAndGroupOverlays(Lpy/a0;Lpy/z;)V

    .line 2095
    :cond_10
    return-void

    .line 2041
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 2034
    :cond_11
    :goto_4
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 2035
    return-void

    .line 2028
    :cond_12
    :goto_5
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 2029
    return-void
.end method

.method public static getCachedSeasonList(Ljava/lang/String;)Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;
    .locals 2

    .line 2424
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2425
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SEASON_LIST_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "|lang="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

    return-object p0

    .line 2424
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getGeneration()J
    .locals 2

    .line 355
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getDubGeneration()J
    .locals 2

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->DUB_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getOrCreateSession(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;II)Lapp/patches/downloader/DownloadSheetController$SeasonSession;
    .locals 7

    .line 658
    invoke-static {p0, p3}, Lapp/patches/downloader/DownloadSheetController;->makeSessionKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 659
    invoke-static {p1}, Lapp/patches/downloader/DownloadSheetController;->extractSeasonEpisodeNumbers(Lcom/transsion/moviedetailapi/bean/ResourcesSeason;)Ljava/util/List;

    move-result-object v5

    .line 660
    sget-object p4, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 661
    if-eqz p4, :cond_1

    iget-object v0, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_1

    iget-object v0, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    .line 662
    invoke-interface {v0, v5}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 663
    if-eqz p2, :cond_0

    iput-object p2, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subject:Lcom/transsion/moviedetailapi/bean/Subject;

    .line 664
    :cond_0
    return-object p4

    .line 666
    :cond_1
    new-instance v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    .line 668
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getVipInfo()Lcom/transsion/baselib/db/download/VipInfo;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    move-object v6, v2

    move-object v2, p0

    move v3, p3

    invoke-direct/range {v0 .. v6}, Lapp/patches/downloader/DownloadSheetController$SeasonSession;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Lcom/transsion/baselib/db/download/VipInfo;)V

    .line 669
    iput-object p2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subject:Lcom/transsion/moviedetailapi/bean/Subject;

    .line 670
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getResolutions()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 671
    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getResolutions()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsion/moviedetailapi/bean/ResolutionItem;

    .line 672
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getResolution()I

    move-result p2

    if-lez p2, :cond_3

    .line 673
    iget-object p2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->seasonInfoResolutions:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getResolution()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 675
    :cond_3
    goto :goto_1

    .line 677
    :cond_4
    if-eqz p4, :cond_7

    .line 678
    iget-object p0, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 679
    iget-object p2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 680
    if-eqz p2, :cond_5

    .line 681
    iget-object p3, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putAll(Ljava/util/Map;)V

    .line 682
    iget-object p3, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Qualities:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Qualities:Ljava/util/Set;

    invoke-interface {p3, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 683
    iget-object p3, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceQualities:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceQualities:Ljava/util/Set;

    invoke-interface {p3, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 684
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-boolean p3, p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    iput-boolean p3, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 685
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-boolean p3, p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    iput-boolean p3, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    .line 686
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-boolean p3, p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    iput-boolean p3, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    .line 687
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-boolean p3, p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceSucceeded:Z

    iput-boolean p3, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceSucceeded:Z

    .line 688
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget-wide v2, p3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    iput-wide v2, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    .line 689
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    iget p1, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    iput p1, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 691
    :cond_5
    goto :goto_2

    .line 692
    :cond_6
    iget-object p0, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    iput-object p0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    .line 694
    :cond_7
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    return-object v0
.end method

.method public static handleEmptySeasonList(Lpy/a0;Lpy/z;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;ZLandroid/view/View$OnClickListener;)V
    .locals 0

    .line 2504
    if-nez p2, :cond_1

    .line 2505
    nop

    .line 2507
    if-eqz p3, :cond_0

    const-string p2, "Couldn\'t load episode list. Tap Retry."

    goto :goto_0

    :cond_0
    const-string p2, "No internet connection. Tap Retry."

    .line 2505
    :goto_0
    invoke-static {p0, p1, p2, p4}, Lapp/patches/downloader/DownloadSheetController;->showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 2510
    :cond_1
    const-string p2, "No downloadable episodes found. Tap Retry."

    invoke-static {p0, p1, p2, p4}, Lapp/patches/downloader/DownloadSheetController;->showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 2512
    :goto_1
    return-void
.end method

.method public static harvestResourceBean(Ljava/lang/String;ILcom/transsnet/downloader/bean/DownloadListBean;)V
    .locals 26

    .line 1608
    if-eqz p0, :cond_10

    if-eqz p2, :cond_10

    invoke-virtual/range {p2 .. p2}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_8

    .line 1609
    :cond_0
    invoke-static/range {p0 .. p1}, Lapp/patches/downloader/DownloadSheetController;->makeSessionKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 1610
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 1611
    if-nez v1, :cond_1

    return-void

    .line 1613
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1614
    invoke-virtual/range {p2 .. p2}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object v4

    .line 1615
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 1616
    const/16 v20, 0x0

    move/from16 v6, v20

    :goto_0
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_e

    .line 1617
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/moviedetailapi/DownloadItem;

    .line 1618
    if-nez v7, :cond_2

    move-object/from16 v23, v0

    move-object/from16 p0, v1

    move-wide/from16 v16, v2

    move-object/from16 p2, v4

    move-object v1, v5

    move/from16 v21, v6

    goto/16 :goto_6

    .line 1619
    :cond_2
    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getEp()I

    move-result v8

    .line 1620
    if-gtz v8, :cond_3

    move-object/from16 v23, v0

    move-object/from16 p0, v1

    move-wide/from16 v16, v2

    move-object/from16 p2, v4

    move-object v1, v5

    move/from16 v21, v6

    goto/16 :goto_6

    .line 1621
    :cond_3
    iget-object v9, v1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1622
    if-nez v9, :cond_4

    move-object/from16 v23, v0

    move-object/from16 p0, v1

    move-wide/from16 v16, v2

    move-object/from16 p2, v4

    move-object v1, v5

    move/from16 v21, v6

    goto/16 :goto_6

    .line 1624
    :cond_4
    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getDuration()Ljava/lang/Long;

    move-result-object v10

    const-wide/16 v11, 0x0

    if-eqz v10, :cond_5

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getDuration()Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    goto :goto_1

    :cond_5
    move-wide v13, v11

    .line 1625
    :goto_1
    cmp-long v10, v13, v11

    if-lez v10, :cond_6

    move-wide/from16 p0, v11

    iget-wide v11, v9, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    cmp-long v10, v11, p0

    if-gtz v10, :cond_7

    .line 1626
    iput-wide v13, v9, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    .line 1627
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1625
    :cond_6
    move-wide/from16 p0, v11

    .line 1629
    :cond_7
    :goto_2
    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getResolution()Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_8

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getResolution()Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_3

    :cond_8
    move/from16 v10, v20

    .line 1630
    :goto_3
    move-object v11, v4

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getUrl()Ljava/lang/String;

    move-result-object v4

    .line 1631
    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getSize()Ljava/lang/Long;

    move-result-object v12

    if-eqz v12, :cond_9

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getSize()Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    move-object/from16 p2, v5

    move v12, v6

    move-wide v5, v15

    goto :goto_4

    :cond_9
    move-object/from16 p2, v5

    move v12, v6

    move-wide/from16 v5, p0

    .line 1632
    :goto_4
    if-lez v10, :cond_d

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_d

    .line 1633
    invoke-static {v4, v13, v14, v5, v6}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v15

    if-nez v15, :cond_c

    .line 1634
    iget-object v15, v9, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceQualities:Ljava/util/Set;

    move-object/from16 p0, v1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1635
    const/4 v1, 0x1

    iput-boolean v1, v9, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceSucceeded:Z

    .line 1636
    invoke-static {v4, v2, v3}, Lapp/patches/downloader/DownloadSheetController;->parseUrlExpiryMs(Ljava/lang/String;J)J

    move-result-wide v18

    .line 1637
    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getResourceId()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_a

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getResourceId()Ljava/lang/String;

    move-result-object v15

    goto :goto_5

    :cond_a
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v1, "_"

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 1638
    :goto_5
    move-wide/from16 v16, v2

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 1640
    move-object v1, v11

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getName()Ljava/lang/String;

    move-result-object v11

    move v3, v12

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getPostId()Ljava/lang/String;

    move-result-object v12

    move/from16 v21, v3

    move v3, v10

    move-wide/from16 v24, v13

    move-object v14, v9

    move-wide/from16 v9, v24

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getSourceUrl()Ljava/lang/String;

    move-result-object v13

    .line 1641
    move-object/from16 v22, v14

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getVipInfo()Lcom/transsion/baselib/db/download/VipInfo;

    move-result-object v14

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/DownloadItem;->getExtSubtitle()Ljava/util/List;

    move-result-object v7

    move-object/from16 v23, v15

    move-object v15, v7

    move-wide/from16 v24, v5

    move v6, v8

    move-wide/from16 v7, v24

    move-object v5, v4

    move-object/from16 v24, v1

    move-object/from16 v1, p2

    move-object/from16 p2, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v0

    move-object/from16 v0, v22

    move/from16 v22, v6

    move-object/from16 v6, v24

    invoke-direct/range {v2 .. v19}, Lapp/patches/downloader/DownloadSheetController$VariantData;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/transsion/baselib/db/download/VipInfo;Ljava/util/List;JJ)V

    .line 1642
    iget-object v4, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1643
    iget v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    if-nez v2, :cond_b

    .line 1644
    const/4 v2, 0x1

    iput v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 1646
    :cond_b
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1633
    :cond_c
    move-object/from16 v23, v0

    move-object/from16 p0, v1

    move-wide/from16 v16, v2

    move/from16 v21, v12

    move-object/from16 v1, p2

    move-object/from16 p2, v11

    goto :goto_6

    .line 1632
    :cond_d
    move-object/from16 v23, v0

    move-object/from16 p0, v1

    move-wide/from16 v16, v2

    move/from16 v21, v12

    move-object/from16 v1, p2

    move-object/from16 p2, v11

    .line 1616
    :goto_6
    add-int/lit8 v6, v21, 0x1

    move-object/from16 v4, p2

    move-object v5, v1

    move-wide/from16 v2, v16

    move-object/from16 v0, v23

    move-object/from16 v1, p0

    goto/16 :goto_0

    .line 1649
    :cond_e
    move-object/from16 v23, v0

    move-object v1, v5

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    move-object/from16 v2, v23

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1650
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    .line 1651
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1652
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v3, v4, v2, v1}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V

    .line 1653
    goto :goto_7

    .line 1655
    :cond_f
    return-void

    .line 1608
    :cond_10
    :goto_8
    return-void
.end method

.method private static hasAnyActiveWorkForSession(Lapp/patches/downloader/DownloadSheetController$SeasonSession;J)Z
    .locals 6

    .line 450
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    cmp-long v1, p1, v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 451
    :cond_0
    iget-wide v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    cmp-long v1, v1, p1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    return v2

    .line 452
    :cond_1
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->H5_QUEUE:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/PriorityBlockingQueue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 453
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->H5_QUEUE:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/PriorityBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Runnable;

    .line 454
    instance-of v4, v3, Lapp/patches/downloader/DownloadSheetController$FetchTask;

    if-eqz v4, :cond_2

    .line 455
    check-cast v3, Lapp/patches/downloader/DownloadSheetController$FetchTask;

    .line 456
    iget-wide v4, v3, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    cmp-long v4, v4, p1

    if-nez v4, :cond_2

    iget-object v4, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget-object v3, v3, Lapp/patches/downloader/DownloadSheetController$FetchTask;->session:Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    iget-object v3, v3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 457
    return v2

    .line 460
    :cond_2
    goto :goto_0

    .line 462
    :cond_3
    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 463
    if-eqz p1, :cond_4

    iget-object p1, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 464
    return v2

    .line 466
    :cond_4
    goto :goto_1

    .line 467
    :cond_5
    return v0

    .line 450
    :cond_6
    :goto_2
    return v0
.end method

.method public static hasReliableSeasonEpisodes(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)Z
    .locals 10

    .line 586
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_movie_null

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSubjectType()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_st_done

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_st_done

    :cond_st_done
    move v2, v0

    :goto_st_done
    invoke-static {p0, p1}, Lapp/patches/downloader/DownloadSheetController;->findSeason(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    move-result-object v7

    if-eqz v7, :cond_se_done

    invoke-virtual {v7}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getSe()I

    move-result v0

    :cond_se_done
    invoke-static {v7}, Lapp/patches/downloader/DownloadSheetController;->extractSeasonEpisodeNumbers(Lcom/transsion/moviedetailapi/bean/ResourcesSeason;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x1

    if-lez v7, :cond_rel_false

    # Non-episodic types: MOVIE(1), AUDIO(4), MUSIC(6), SPORT(9) must always use legacy movie path (se=0, ep=0)
    if-eq v2, v8, :cond_rel_false

    const/4 v9, 0x4

    if-eq v2, v9, :cond_rel_false

    const/4 v9, 0x6

    if-eq v2, v9, :cond_rel_false

    const/16 v9, 0x9

    if-eq v2, v9, :cond_rel_false

    # Single-entry se<=0 (movie / standalone item) must never run ep=1..N unified loader
    if-gtz v0, :cond_rel_true

    if-gt v7, v8, :cond_rel_true

    goto :cond_rel_false

    :cond_rel_true
    move v1, v8

    :cond_rel_false
    goto :goto_log_check

    :cond_movie_null
    move v2, v0

    move v7, v1

    :goto_log_check
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "se="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, " epSe="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " st="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " reliable="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " epCount="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " isNull="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 589
    const-string p1, "SEASON_CHECK"

    invoke-static {p1, v3, v4, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 592
    return v1
.end method

.method public static hideMainAndGroupOverlays(Lpy/a0;Lpy/z;)V
    .locals 2

    .line 2341
    const/16 v0, 0x8

    if-eqz p0, :cond_1

    .line 2342
    iget-object v1, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    invoke-virtual {v1, v0}, Lcom/noober/background/view/BLFrameLayout;->setVisibility(I)V

    .line 2343
    :cond_0
    iget-object v1, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    iget-object p0, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2345
    :cond_1
    if-eqz p1, :cond_3

    .line 2346
    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_2

    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2347
    :cond_2
    iget-object p0, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_3

    iget-object p0, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2349
    :cond_3
    return-void
.end method

.method private static toProxyUrlForEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Ljava/lang/String;
    .locals 6

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    iget-object v3, p3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v0, p3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    iget v0, p4, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseH5Subtitles(Lorg/json/JSONObject;Ljava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;I)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Lapp/patches/downloader/DownloadSheetController$SeasonSession;",
            "Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;",
            "I)",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/SubtitleBean;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    if-eqz v0, :cond_ret_null

    move-object/from16 v1, p2

    if-eqz v1, :cond_ret_null

    move-object/from16 v2, p3

    if-eqz v2, :cond_ret_null

    :try_start_0
    const-string v3, "captions"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_try_ext

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_have_arr

    :cond_try_ext
    const-string v3, "extCaptions"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    :cond_have_arr
    move-object v0, v3

    if-eqz v0, :cond_ret_null

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_build

    const/4 v0, 0x0

    return-object v0

    :cond_build
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v3, :cond_done

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_check_url

    goto :goto_next

    :cond_check_url
    const-string v5, "url"

    const-string v7, ""

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_next_j

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_make_bean

    :cond_next_j
    goto :goto_next

    :cond_make_bean
    move-object/from16 v6, p1

    const-string v5, "id"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_id_fallback

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_id_ok

    :cond_id_fallback
    move-object/from16 v6, p1

    :cond_id_ok
    const-string v5, "lan"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v5, "lanName"

    invoke-virtual {v4, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_ln_fb

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_ln_ok

    :cond_ln_fb
    const-string v11, "Subtitle"

    :cond_ln_ok
    const-string v5, "size"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lapp/patches/downloader/DownloadSheetController;->parseLongFlexible(Ljava/lang/Object;)J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const-string v5, "delay"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lapp/patches/downloader/DownloadSheetController;->parseLongFlexible(Ljava/lang/Object;)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    new-instance v5, Lcom/transsion/baselib/db/download/SubtitleBean;

    const-string v9, ""

    move-object v12, v11

    const/4 v15, 0x0

    const/16 v16, 0x1

    const-string v17, "UTF-8"

    move-object/from16 v4, p2

    iget-object v4, v4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    move-object/from16 v18, v4

    move-object/from16 v4, p3

    iget v4, v4, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    move/from16 v19, v4

    move-object/from16 v4, p2

    iget v4, v4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    move/from16 v20, v4

    move/from16 v21, p4

    invoke-direct/range {v5 .. v21}, Lcom/transsion/baselib/db/download/SubtitleBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;IILjava/lang/String;Ljava/lang/String;III)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_next
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_done
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ret_list

    const/4 v0, 0x0

    return-object v0

    :cond_ret_list
    return-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_ret_null
    const/4 v0, 0x0

    return-object v0
.end method

.method private static ingestH5Bundle(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;Lorg/json/JSONObject;)I
    .locals 24

    .line 1978
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "downloads"

    move-object/from16 v3, p2

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1979
    const/4 v3, 0x0

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_3

    .line 1980
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v1, v4, v5}, Lapp/patches/downloader/DownloadSheetController;->pruneExpiredVariants(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)V

    .line 1981
    nop

    .line 1982
    move/from16 v23, v3

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_7

    .line 1983
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 1984
    if-nez v6, :cond_1

    move-wide/from16 v19, v4

    goto/16 :goto_2

    .line 1985
    :cond_1
    const-string v7, "url"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1986
    if-eqz v8, :cond_6

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    move-wide/from16 v19, v4

    goto/16 :goto_2

    .line 1987
    :cond_2
    const-string v7, "size"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lapp/patches/downloader/DownloadSheetController;->parseLongFlexible(Ljava/lang/Object;)J

    move-result-wide v10

    .line 1988
    const-string v7, "duration"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lapp/patches/downloader/DownloadSheetController;->parseLongFlexible(Ljava/lang/Object;)J

    move-result-wide v12

    .line 1989
    const-wide/16 v14, 0x0

    cmp-long v7, v12, v14

    if-gtz v7, :cond_3

    iget-wide v12, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->knownDuration:J

    .line 1990
    :cond_3
    invoke-static {v8, v12, v13, v10, v11}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v7

    if-eqz v7, :cond_4

    move-wide/from16 v19, v4

    goto/16 :goto_2

    .line 1992
    :cond_4
    const-string v7, "resolution"

    const/16 v9, 0x1e0

    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 1993
    if-gtz v7, :cond_5

    goto :goto_1

    :cond_5
    move v9, v7

    .line 1994
    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, "_"

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v15, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v15, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v14, "id"

    invoke-virtual {v6, v14, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1995
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v6, v7, v0, v1}, Lapp/patches/downloader/DownloadSheetController;->toProxyUrlForEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Ljava/lang/String;

    move-result-object v7

    .line 1996
    invoke-static {v8, v4, v5}, Lapp/patches/downloader/DownloadSheetController;->parseUrlExpiryMs(Ljava/lang/String;J)J

    move-result-wide v21

    .line 1998
    move-wide/from16 v19, v4

    new-instance v5, Lapp/patches/downloader/DownloadSheetController$VariantData;

    iget-object v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, v7

    move/from16 v17, v9

    move-object v9, v6

    move/from16 v6, v17

    move-object/from16 v17, v4

    move-object/from16 v5, v16

    move-object/from16 v14, p2

    move-object v15, v9

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move/from16 v18, v6

    invoke-static/range {v14 .. v18}, Lapp/patches/downloader/DownloadSheetController;->parseH5Subtitles(Lorg/json/JSONObject;Ljava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;I)Ljava/util/List;

    move-result-object v18

    move-object/from16 v16, v5

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v17, v4

    new-instance v5, Lapp/patches/downloader/DownloadSheetController$VariantData;

    invoke-direct/range {v5 .. v22}, Lapp/patches/downloader/DownloadSheetController$VariantData;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/transsion/baselib/db/download/VipInfo;Ljava/util/List;JJ)V

    .line 2001
    iget-object v4, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2002
    iget-object v4, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Qualities:Ljava/util/Set;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2003
    add-int/lit8 v23, v23, 0x1

    goto :goto_2

    .line 1986
    :cond_6
    move-wide/from16 v19, v4

    .line 1982
    :goto_2
    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v4, v19

    goto/16 :goto_0

    .line 2005
    :cond_7
    return v23

    .line 1979
    :cond_8
    :goto_3
    return v3
.end method

.method public static isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z
    .locals 4

    .line 1068
    const/4 p0, 0x0

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-nez v0, :cond_8

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1071
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 1072
    const/4 v1, 0x1

    if-nez v0, :cond_1

    return v1

    .line 1073
    :cond_1
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 1074
    if-eqz v0, :cond_7

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getSe()I

    move-result v2

    iget v3, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    if-eq v2, v3, :cond_2

    goto :goto_1

    .line 1077
    :cond_2
    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1078
    if-nez v0, :cond_3

    return v1

    .line 1080
    :cond_3
    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v2

    if-lez v2, :cond_4

    invoke-virtual {p1}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result p1

    goto :goto_0

    :cond_4
    sget p1, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    .line 1081
    :goto_0
    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 1082
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1083
    if-eqz p1, :cond_5

    invoke-virtual {p1, v2, v3}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result p1

    if-nez p1, :cond_5

    .line 1084
    return v1

    .line 1087
    :cond_5
    invoke-virtual {v0}, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->isFullyResolved()Z

    move-result p1

    if-nez p1, :cond_sel_false

    iget-boolean p1, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz p1, :cond_6

    :cond_sel_false
    return p0

    .line 1091
    :cond_6
    return v1

    .line 1075
    :cond_7
    :goto_1
    return v1

    .line 1069
    :cond_8
    :goto_2
    return p0
.end method

.method public static isManagedFragment(Ljava/lang/Object;)Z
    .locals 2

    .line 2443
    if-eqz p0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->MANAGED_FRAGMENTS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isUnifiedSessionActive()Z
    .locals 1

    .line 2429
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingSeasonPayload:Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

    if-nez v0, :cond_1

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static logEpisodeSourceComparison(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V
    .locals 4

    .line 1593
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 1594
    :cond_0
    iget v0, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    const/16 v1, 0xa

    if-le v0, v1, :cond_1

    iget v0, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    rem-int/2addr v0, v1

    if-nez v0, :cond_2

    .line 1595
    :cond_1
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "subj="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " se="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget p0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " ep="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " resQ="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceQualities:Ljava/util/Set;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " h5Q="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Qualities:Ljava/util/Set;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " merged="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v2, Ljava/util/TreeSet;

    iget-object p1, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1599
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1595
    const-string p1, "SRC_CMP"

    invoke-static {p1, v0, v1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 1601
    :cond_2
    return-void

    .line 1593
    :cond_3
    :goto_0
    return-void
.end method

.method public static makeSessionKey(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 418
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, ""

    .line 419
    :goto_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v0, "default"

    .line 420
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "|se="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|lang="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static markManagedFragment(Ljava/lang/Object;Z)V
    .locals 1

    .line 2433
    if-eqz p0, :cond_1

    .line 2434
    if-eqz p1, :cond_0

    .line 2435
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->MANAGED_FRAGMENTS:Ljava/util/Map;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2437
    :cond_0
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->MANAGED_FRAGMENTS:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2440
    :cond_1
    :goto_0
    return-void
.end method

.method private static needsH5Fetch(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;IJ)Z
    .locals 2

    .line 1455
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1456
    :cond_0
    iget-object v1, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 1457
    if-eqz p1, :cond_1

    invoke-virtual {p1, p2, p3}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result p2

    if-nez p2, :cond_1

    return v0

    .line 1458
    :cond_1
    iget-boolean p0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz p0, :cond_2

    if-nez p1, :cond_2

    return v0

    .line 1459
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static onManagedFragmentReady(Ljava/lang/Object;Lqy/a;Lpy/a0;Lpy/z;Lcom/transsnet/downloader/adapter/g;Landroidx/recyclerview/widget/RecyclerView;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Ljava/lang/Runnable;)Z
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lqy/a;",
            "Lpy/a0;",
            "Lpy/z;",
            "Lcom/transsnet/downloader/adapter/g;",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/Runnable;",
            ")Z"
        }
    .end annotation

    .line 2489
    invoke-static/range {p0 .. p0}, Lapp/patches/downloader/DownloadSheetController;->isManagedFragment(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2490
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingSeasonPayload:Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

    .line 2491
    if-eqz v0, :cond_3

    if-nez p4, :cond_1

    goto :goto_1

    .line 2492
    :cond_1
    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->seasonList:Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

    iget-object v3, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->season:Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    iget-object v4, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->subject:Lcom/transsion/moviedetailapi/bean/Subject;

    iget-object v5, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->subjectId:Ljava/lang/String;

    iget v6, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->se:I

    iget v7, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->resolution:I

    iget-object v8, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->groupId:Ljava/lang/String;

    iget-object v9, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->pageFrom:Ljava/lang/String;

    iget-object v10, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->lastPageFrom:Ljava/lang/String;

    iget-object v11, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->ops:Ljava/lang/String;

    invoke-static/range {v2 .. v11}, Lapp/patches/downloader/DownloadSheetController;->buildInstantDownloadBeans(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v25

    .line 2495
    nop

    .line 2496
    iget-object v1, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->mainBinding:Lpy/a0;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->mainBinding:Lpy/a0;

    move-object v13, v1

    goto :goto_0

    :cond_2
    move-object/from16 v13, p2

    :goto_0
    iget-object v1, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->subject:Lcom/transsion/moviedetailapi/bean/Subject;

    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->subjectId:Ljava/lang/String;

    iget v3, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->se:I

    iget v4, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->resolution:I

    iget-object v5, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->groupId:Ljava/lang/String;

    iget-object v6, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->pageFrom:Ljava/lang/String;

    iget-object v7, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->lastPageFrom:Ljava/lang/String;

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->ops:Ljava/lang/String;

    .line 2495
    move-object/from16 v12, p1

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move-object/from16 v16, p5

    move-object/from16 v26, p6

    move-object/from16 v27, p7

    move-object/from16 v28, p8

    move-object/from16 v24, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    invoke-static/range {v12 .. v28}, Lapp/patches/downloader/DownloadSheetController;->activateSeasonList(Lqy/a;Lpy/a0;Lpy/z;Lcom/transsnet/downloader/adapter/g;Landroidx/recyclerview/widget/RecyclerView;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Ljava/lang/Runnable;)V

    .line 2500
    const/4 v0, 0x1

    return v0

    .line 2491
    :cond_3
    :goto_1
    return v1
.end method

.method public static onSheetDestroy()V
    .locals 2

    .line 390
    const-string v0, "onDestroy"

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V

    .line 391
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

    if-eqz v0, :cond_0

    .line 393
    :try_start_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$r;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 394
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 396
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 397
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 398
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    .line 399
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeGroupBinding:Lpy/z;

    .line 400
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSelectListener:Lkotlin/jvm/functions/Function2;

    .line 401
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeFormatSizeListener:Lkotlin/jvm/functions/Function1;

    .line 402
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeScrollListener:Landroidx/recyclerview/widget/RecyclerView$r;

    .line 403
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 404
    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->activeRetryAction:Ljava/lang/Runnable;

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->expectedSeasonSubjectId:Ljava/lang/String;

    .line 405
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 406
    return-void
.end method

.method private static parseEpochGuessMs(Ljava/lang/String;)J
    .locals 6

    .line 2653
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2655
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2656
    const-wide/32 v4, 0x3b9aca00

    cmp-long p0, v2, v4

    if-ltz p0, :cond_1

    const-wide v4, 0x2540be400L

    cmp-long p0, v2, v4

    if-gez p0, :cond_1

    .line 2657
    const-wide/16 v0, 0x3e8

    mul-long/2addr v2, v0

    return-wide v2

    .line 2659
    :cond_1
    const-wide v4, 0xe8d4a51000L

    cmp-long p0, v2, v4

    if-ltz p0, :cond_2

    const-wide v4, 0x9184e72a000L

    cmp-long p0, v2, v4

    if-gez p0, :cond_2

    .line 2660
    return-wide v2

    .line 2662
    :catch_0
    move-exception p0

    :cond_2
    nop

    .line 2663
    return-wide v0

    .line 2653
    :cond_3
    :goto_0
    return-wide v0
.end method

.method private static parseIntFlexible(Ljava/lang/String;I)I
    .locals 1

    .line 2675
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2676
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return p1

    .line 2675
    :cond_1
    :goto_0
    return p1
.end method

.method private static parseLongFlexible(Ljava/lang/Object;)J
    .locals 2

    .line 2667
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 2668
    :cond_0
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 2669
    :try_start_0
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception p0

    .line 2671
    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static parseUrlExpiryMs(Ljava/lang/String;J)J
    .locals 10

    .line 2635
    const-wide/32 v0, 0x2932e0

    add-long v1, p1, v0

    .line 2636
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 2638
    :cond_0
    :try_start_0
    invoke-static {p0}, Lokhttp3/HttpUrl;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object p0

    .line 2639
    if-nez p0, :cond_1

    return-wide v1

    .line 2640
    :cond_1
    const-string v3, "exp"

    const-string v4, "expires"

    const-string v5, "expire"

    const-string v6, "Expires"

    const-string v7, "deadline"

    const-string v8, "validto"

    const-string v9, "e"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 2641
    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x7

    if-ge v3, v4, :cond_3

    aget-object v4, v0, v3

    .line 2642
    invoke-virtual {p0, v4}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2643
    invoke-static {v4}, Lapp/patches/downloader/DownloadSheetController;->parseEpochGuessMs(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2644
    const-wide/32 v6, 0x5265c00

    sub-long v6, p1, v6

    cmp-long v6, v4, v6

    if-lez v6, :cond_2

    const-wide/32 v6, 0x240c8400

    add-long/2addr v6, p1

    cmp-long v6, v4, v6

    if-gez v6, :cond_2

    .line 2645
    return-wide v4

    .line 2641
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2648
    :catchall_0
    move-exception v0

    :cond_3
    nop

    .line 2649
    return-wide v1

    .line 2636
    :cond_4
    :goto_1
    return-wide v1
.end method

.method public static prepareUnifiedSeason(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lpy/a0;)V
    .locals 12

    .line 2469
    invoke-static {p3, p0}, Lapp/patches/downloader/DownloadSheetController;->cacheSeasonList(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)V

    .line 2470
    new-instance v0, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;-><init>(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeason;Lcom/transsion/moviedetailapi/bean/Subject;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lpy/a0;)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingSeasonPayload:Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

    .line 2473
    sput-object p10, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    .line 2474
    sput-object p3, Lapp/patches/downloader/DownloadSheetController;->activeSubjectId:Ljava/lang/String;

    .line 2475
    sput p4, Lapp/patches/downloader/DownloadSheetController;->activeSeason:I

    .line 2476
    sput p5, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    .line 2477
    return-void
.end method

.method private static prioritizeFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V
    .locals 7

    .line 955
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-nez v0, :cond_6

    if-nez p0, :cond_0

    goto :goto_0

    .line 956
    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-nez v0, :cond_1

    return-void

    .line 957
    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object p0

    check-cast p0, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 958
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v0

    .line 959
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result p0

    .line 960
    if-gez v0, :cond_2

    const/4 v0, 0x0

    :cond_2
    move v5, v0

    .line 961
    if-ge p0, v5, :cond_3

    add-int/lit8 p0, v5, 0xc

    :cond_3
    move v6, p0

    .line 962
    sget p0, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    if-ne v5, p0, :cond_4

    sget p0, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    if-ne v6, p0, :cond_4

    return-void

    .line 963
    :cond_4
    sput v5, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    .line 964
    sput v6, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    .line 965
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 966
    if-eqz v3, :cond_5

    .line 967
    sget v4, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    move-wide v1, p2

    invoke-static/range {v1 .. v6}, Lapp/patches/downloader/DownloadSheetController;->enqueueVisibleSlice(JLapp/patches/downloader/DownloadSheetController$SeasonSession;III)V

    .line 969
    :cond_5
    return-void

    .line 955
    :cond_6
    :goto_0
    return-void
.end method

.method private static recomputeSelectionTotals()V
    .locals 11

    .line 1207
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 1208
    if-nez v0, :cond_0

    return-void

    .line 1209
    :cond_0
    invoke-virtual {v0}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v1

    .line 1210
    invoke-virtual {v0}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v2

    .line 1211
    if-eqz v2, :cond_1

    .line 1212
    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 1214
    :cond_1
    nop

    .line 1215
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v4, 0x0

    move-wide v6, v4

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 1216
    if-nez v8, :cond_3

    goto :goto_0

    .line 1217
    :cond_3
    invoke-static {v0, v8}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 1218
    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v9

    if-nez v9, :cond_2

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    goto :goto_0

    .line 1221
    :cond_4
    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->isCheck()Z

    move-result v9

    if-eqz v9, :cond_6

    .line 1222
    if-eqz v2, :cond_5

    invoke-virtual {v2, v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1223
    :cond_5
    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;

    move-result-object v8

    .line 1224
    if-eqz v8, :cond_6

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v9, v9, v4

    if-lez v9, :cond_6

    .line 1225
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v6, v8

    .line 1228
    :cond_6
    goto :goto_0

    .line 1229
    :cond_7
    cmp-long v3, v6, v4

    if-lez v3, :cond_8

    const/4 v3, 0x1

    invoke-static {v6, v7, v3}, Loh/b;->a(JI)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_8
    const-string v3, ""

    .line 1230
    :goto_1
    sget-boolean v4, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    if-eqz v4, :cond_recomp_retry_done

    sget-boolean v4, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-nez v4, :cond_recomp_retry_done

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->refreshAutoRetryFailedCount()I

    :cond_recomp_retry_done
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeFormatSizeListener:Lkotlin/jvm/functions/Function1;

    if-eqz v4, :cond_9

    .line 1231
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeFormatSizeListener:Lkotlin/jvm/functions/Function1;

    invoke-interface {v4, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1233
    :cond_9
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSelectListener:Lkotlin/jvm/functions/Function2;

    if-eqz v3, :cond_b

    .line 1234
    if-eqz v2, :cond_a

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_2

    :cond_a
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    .line 1235
    :goto_2
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeSelectListener:Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSheetController;->areAllSelectableChecked(Lcom/transsnet/downloader/adapter/g;Ljava/util/List;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v4, v3, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1237
    :cond_b
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V

    .line 1238
    return-void
.end method

.method private static reportDownloadFailures(Landroid/content/Context;ILjava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2293
    if-lez p1, :cond_1

    .line 2294
    const-string v1, "Started downloading "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " episode"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2295
    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    const/16 v1, 0x73

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2296
    :cond_0
    const-string v1, ".\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2298
    :cond_1
    const-string v1, "Could not start download.\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2300
    :goto_0
    const-string v1, "Failed ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "):\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2301
    const/16 v1, 0x8

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2302
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    .line 2303
    const-string v3, "\u2022 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2302
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2305
    :cond_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_3

    .line 2306
    const-string v2, "\u2022 ...and "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " more (tap Retry on failed rows)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2308
    :cond_3
    if-eqz p0, :cond_4

    .line 2310
    :try_start_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "Download Status"

    .line 2311
    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 2312
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "OK"

    .line 2313
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 2314
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2315
    return-void

    .line 2316
    :catchall_0
    move-exception p0

    .line 2319
    :cond_4
    :try_start_1
    sget-object p0, Luh/b;->a:Luh/b$a;

    if-lez p1, :cond_5

    .line 2320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Queued "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "; "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " failed \u2014 tap Retry on failed rows"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 2321
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed to resolve "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " episode(s)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2319
    :goto_2
    invoke-virtual {p0, p1}, Luh/b$a;->e(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    .line 2322
    :catchall_1
    move-exception p0

    :goto_3
    nop

    .line 2323
    return-void
.end method

.method public static resolveCheckedAndDownload(Landroid/content/Context;Lpy/a0;Ljava/util/concurrent/CopyOnWriteArrayList;Lcom/transsnet/downloader/manager/g;Lcom/transsnet/downloader/manager/StartDownloadHelper;Ljava/lang/Runnable;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lpy/a0;",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Lcom/transsnet/downloader/manager/g;",
            "Lcom/transsnet/downloader/manager/StartDownloadHelper;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 2146
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    .line 2147
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 2151
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2152
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 2153
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 2154
    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2155
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2157
    :cond_1
    goto :goto_0

    .line 2158
    :cond_2
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 2159
    invoke-static {p1, v0}, Lapp/patches/downloader/DownloadSheetController;->finishDownloadButtonUi(Lpy/a0;Ljava/lang/Runnable;)V

    .line 2160
    return-void

    .line 2162
    :cond_3
    sget-object p2, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 2163
    if-eqz p2, :cond_4

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    :cond_4
    move-object v2, v0

    .line 2164
    sget v4, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    .line 2166
    sget-object p2, Lapp/patches/downloader/DownloadSheetController;->DOWNLOAD_RESOLVE_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/patches/downloader/DownloadSheetController$11;

    move-object v11, p0

    move-object v9, p1

    move-object v7, p3

    move-object/from16 v8, p4

    move-object/from16 v10, p5

    invoke-direct/range {v1 .. v11}, Lapp/patches/downloader/DownloadSheetController$11;-><init>(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Ljava/util/List;IJLcom/transsnet/downloader/manager/g;Lcom/transsnet/downloader/manager/StartDownloadHelper;Lpy/a0;Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-static {v2, v3, v4}, Lapp/patches/downloader/DownloadSheetController;->hasAnyMissingOrExpired(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Ljava/util/List;I)Z

    move-result v0

    invoke-static {v10, v0}, Lapp/patches/downloader/DownloadSheetController;->beginBatchFetchingUi(Ljava/lang/Runnable;Z)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2275
    return-void

    .line 2148
    :cond_5
    :goto_1
    move-object/from16 v10, p5

    invoke-static {p1, v10}, Lapp/patches/downloader/DownloadSheetController;->finishDownloadButtonUi(Lpy/a0;Ljava/lang/Runnable;)V

    .line 2149
    return-void
.end method

.method public static isBatchResolveActive()Z
    .locals 1

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    return v0
.end method

.method public static shouldAllowDownloadTap(Ljava/util/List;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;)Z"
        }
    .end annotation

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    const/4 v1, 0x0

    if-nez v0, :cond_dl_block

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v0, :cond_0

    :cond_dl_block
    return v1

    :cond_0
    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lapp/patches/downloader/DownloadSheetController;->lastDownloadTapMs:J

    sub-long v4, v2, v4

    const-wide/16 v0, 0x384

    cmp-long p0, v4, v0

    if-gez p0, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    sput-wide v2, Lapp/patches/downloader/DownloadSheetController;->lastDownloadTapMs:J

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static getMainDialogViewModel(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;)Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Landroidx/lifecycle/v0;

    invoke-direct {v0, p0}, Landroidx/lifecycle/v0;-><init>(Landroidx/lifecycle/y0;)V

    const-class p0, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/v0;->a(Ljava/lang/Class;)Landroidx/lifecycle/t0;

    move-result-object p0

    check-cast p0, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;

    return-object p0
.end method

.method private static hasAnyMissingOrExpired(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Ljava/util/List;I)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/patches/downloader/DownloadSheetController$SeasonSession;",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;I)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->getResolution()I

    move-result v4

    if-lez v4, :cond_3

    goto :goto_1

    :cond_3
    move v4, p2

    :goto_1
    iget-object v5, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v3, :cond_1

    iget-object v5, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v4, :cond_4

    invoke-virtual {v4, v1, v2}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v5

    if-eqz v5, :cond_1

    :cond_4
    iget-boolean v3, v3, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v3, :cond_5

    if-eqz v4, :cond_1

    :cond_5
    const/4 p0, 0x1

    return p0

    :cond_6
    :goto_2
    return v0
.end method

.method private static beginBatchFetchingUi(Ljava/lang/Runnable;Z)V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    const/4 v0, 0x0

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->batchMainDialogRef:Ljava/lang/ref/WeakReference;

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->batchMainFragRef:Ljava/lang/ref/WeakReference;

    instance-of v0, p0, Lcom/transsnet/downloader/fragment/h2;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/transsnet/downloader/fragment/h2;

    iget-object p0, p0, Lcom/transsnet/downloader/fragment/h2;->a:Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;

    if-eqz p0, :cond_1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->batchMainFragRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    instance-of v1, v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->batchMainDialogRef:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_1

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->getMainDialogViewModel(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;)Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->p()Landroidx/lifecycle/b0;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public static finishBatchFetchingToTips(ILjava/lang/String;Lcom/transsion/baselib/db/download/DownloadBean;)V
    .locals 5

    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->batchMainDialogRef:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    sput-object v2, Lapp/patches/downloader/DownloadSheetController;->batchMainDialogRef:Ljava/lang/ref/WeakReference;

    sput-object v2, Lapp/patches/downloader/DownloadSheetController;->batchMainFragRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->isDetached()Z

    move-result v2

    if-nez v2, :cond_5

    if-lez p0, :cond_4

    if-eqz p2, :cond_4

    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->getMainDialogViewModel(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;)Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->i()Landroidx/lifecycle/b0;

    move-result-object v3

    if-eqz v3, :cond_3

    if-nez p1, :cond_2

    const-string p1, "0 B"

    :cond_2
    new-instance v4, Lcom/transsnet/downloader/viewmodel/b;

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/transsnet/downloader/viewmodel/b;-><init>(ILjava/lang/String;Lcom/transsion/baselib/db/download/DownloadBean;Z)V

    invoke-virtual {v3, v4}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V

    :cond_3
    invoke-virtual {v2}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->m()Landroidx/lifecycle/b0;

    move-result-object p0

    if-eqz p0, :cond_4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V

    :cond_4
    invoke-virtual {v1}, Landroidx/fragment/app/DialogFragment;->dismissAllowingStateLoss()V

    :cond_5
    return-void
.end method

.method public static syncBatchFetchingDialogCancelable(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;I)V
    .locals 1

    if-eqz p0, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    sget-boolean p1, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/DialogFragment;->setCancelable(Z)V

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    :cond_0
    return-void
.end method

.method public static handleFetchingBackKey(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;)Z
    .locals 1

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->dismissAllowingStateLoss()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static onBatchFetchingDismissed(Lcom/transsnet/downloader/fragment/DownloadReDetectorMainDialog;)V
    .locals 1

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->batchMainDialogRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->batchMainDialogRef:Ljava/lang/ref/WeakReference;

    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->batchMainFragRef:Ljava/lang/ref/WeakReference;

    sget-boolean p0, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    sput-boolean p0, Lapp/patches/downloader/DownloadSheetController;->batchResolveActive:Z

    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    :cond_0
    return-void
.end method

.method public static canShowTipsHost(Landroidx/fragment/app/FragmentActivity;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/Lifecycle;->b()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v1

    sget-object v2, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v1, v2}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return v0

    :catchall_0
    move-exception v1

    :cond_1
    invoke-static {}, Lcom/blankj/utilcode/util/a;->b()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_2

    if-eq v1, p0, :cond_2

    return v0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method public static formatByteSize(Landroid/content/Context;J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p0, p1, p2}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    :cond_0
    const-string p0, "0 B"

    return-object p0
.end method

.method private static resolveDetailPathCoalesced(Lapp/patches/downloader/DownloadSheetController$SeasonSession;J)Ljava/lang/String;
    .locals 17

    .line 1815
    move-object/from16 v0, p0

    iget-object v1, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1816
    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    return-object v0

    .line 1818
    :cond_0
    sget-object v1, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1819
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1820
    iput-object v1, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    .line 1821
    return-object v1

    .line 1823
    :cond_1
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->DETAIL_PATH_LOCKS:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1824
    if-nez v1, :cond_2

    .line 1825
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 1826
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->DETAIL_PATH_LOCKS:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v3, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1827
    if-eqz v2, :cond_2

    move-object v1, v2

    .line 1829
    :cond_2
    monitor-enter v1

    .line 1830
    :try_start_0
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v2, p1, v2

    if-eqz v2, :cond_3

    monitor-exit v1

    const/4 v0, 0x0

    return-object v0

    .line 1831
    :cond_3
    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    if-eqz v2, :cond_4

    iget-object v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v0, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    monitor-exit v1

    return-object v0

    .line 1832
    :cond_4
    sget-object v2, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v3, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1833
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1834
    :cond_5
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v3

    if-nez v3, :cond_dp_net_ok

    monitor-exit v1

    const/4 v0, 0x0

    return-object v0

    :cond_dp_net_ok
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v2

    .line 1835
    iget-object v4, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-static {v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->getDetailPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1836
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v5

    sub-long v14, v5, v2

    .line 1837
    const-string v7, "DETAIL_PATH"

    iget-object v10, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v11, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    .line 1838
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    const/16 v2, 0xc8

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    :goto_0
    move v13, v2

    if-eqz v4, :cond_7

    const-string v2, "ok"

    goto :goto_1

    :cond_7
    const-string v2, "miss"

    :goto_1
    move-object/from16 v16, v2

    .line 1837
    const/4 v12, 0x0

    move-wide/from16 v8, p1

    invoke-static/range {v7 .. v16}, Lapp/patches/downloader/DownloadDiagLog;->logH5Worker(Ljava/lang/String;JLjava/lang/String;IIIJLjava/lang/String;)V

    move-object v2, v4

    .line 1840
    :cond_8
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 1841
    iput-object v2, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    .line 1843
    :cond_9
    monitor-exit v1

    return-object v2

    .line 1844
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static resolveInitialResolution(Lcom/transsion/moviedetailapi/bean/ResourcesSeason;II)I
    .locals 3

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getTargetPreferredResolution()I

    move-result v0

    if-gtz v0, :cond_res_target_ok

    if-lez p2, :cond_use_p1

    move v0, p2

    goto :goto_res_target_ok

    :cond_use_p1
    if-lez p1, :cond_use_720

    move v0, p1

    goto :goto_res_target_ok

    :cond_use_720
    const/16 v0, 0x2d0

    :cond_res_target_ok
    :goto_res_target_ok
    if-eqz p0, :cond_empty_res_list

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getResolutions()Ljava/util/List;

    move-result-object p0

    goto :goto_res_list

    :cond_empty_res_list
    const/4 p0, 0x0

    :goto_res_list
    if-eqz p0, :cond_no_season_res

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_no_season_res

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_res_loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_res_loop_done

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/moviedetailapi/bean/ResolutionItem;

    if-eqz v2, :cond_res_skip_item

    invoke-virtual {v2}, Lcom/transsion/moviedetailapi/bean/ResolutionItem;->getResolution()I

    move-result v2

    if-lez v2, :cond_res_skip_item

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_res_skip_item
    goto :goto_res_loop

    :cond_res_loop_done
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_no_season_res

    invoke-static {v1, v0}, Lapp/patches/downloader/DownloadSheetController;->findNearestResolution(Ljava/util/List;I)I

    move-result p0

    if-lez p0, :cond_no_season_res

    return p0

    :cond_no_season_res
    return v0
.end method

.method public static resolveMovieFallbackIfEmpty(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/Subject;Lpy/a0;Lpy/z;Landroidx/lifecycle/b0;Landroid/view/View$OnClickListener;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/transsion/moviedetailapi/bean/Subject;",
            "Lpy/a0;",
            "Lpy/z;",
            "Landroidx/lifecycle/b0<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;",
            "Landroid/view/View$OnClickListener;",
            ")V"
        }
    .end annotation

    .line 2521
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v5, p2

    move-object v6, p3

    move-object v7, p5

    goto :goto_0

    .line 2525
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    .line 2526
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2527
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_ATTEMPTED:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "1"

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2528
    const-string p0, "No downloadable sources found. Tap Retry."

    invoke-static {p2, p3, p0, p5}, Lapp/patches/downloader/DownloadSheetController;->showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 2529
    return-void

    .line 2531
    :cond_1
    invoke-static {p2, p3}, Lapp/patches/downloader/DownloadSheetController;->showLoadingState(Lpy/a0;Lpy/z;)V

    .line 2532
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->DOWNLOAD_RESOLVE_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/patches/downloader/DownloadSheetController$12;

    move-object v2, p0

    move-object v8, p1

    move-object v5, p2

    move-object v6, p3

    move-object v9, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v9}, Lapp/patches/downloader/DownloadSheetController$12;-><init>(Ljava/lang/String;JLpy/a0;Lpy/z;Landroid/view/View$OnClickListener;Lcom/transsion/moviedetailapi/bean/Subject;Landroidx/lifecycle/b0;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2632
    return-void

    .line 2521
    :cond_2
    move-object v5, p2

    move-object v6, p3

    move-object v7, p5

    .line 2522
    :goto_0
    const-string p0, "Failed to load download info. Tap Retry."

    invoke-static {v5, v6, p0, v7}, Lapp/patches/downloader/DownloadSheetController;->showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 2523
    return-void
.end method

.method public static retrySingleEpisode(Ljava/lang/String;I)V
    .locals 8

    .line 1391
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 1392
    if-nez v2, :cond_0

    return-void

    .line 1393
    :cond_0
    iget-object p0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1394
    if-nez p0, :cond_1

    return-void

    .line 1395
    :cond_1
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 1396
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "subj="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " se="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ep="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "EP_RETRY"

    invoke-static {v4, v0, v1, v3}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 1397
    const/4 v3, 0x0

    iput v3, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    .line 1398
    iput-boolean v3, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    .line 1399
    iput-boolean v3, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    iput-boolean v3, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->ERR_STREAK:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v5, 0x0

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    iget-boolean v4, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceSucceeded:Z

    if-nez v4, :cond_2

    .line 1400
    iput-boolean v3, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    .line 1402
    :cond_2
    const/4 v3, 0x0

    iput-object v3, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    .line 1403
    iget-object v3, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    invoke-static {v0, v1, v3, p1}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V

    .line 1404
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v4, 0x0

    move v5, p1

    move v3, p1

    invoke-static/range {v0 .. v7}, Lapp/patches/downloader/DownloadSheetController;->enqueueEpisodeTask(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V

    .line 1406
    iget-boolean p1, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-nez p1, :cond_3

    iget-object p1, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->lastApi:Lqy/a;

    if-eqz p1, :cond_3

    .line 1407
    move-wide v4, v0

    iget-object v1, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->lastApi:Lqy/a;

    .line 1408
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->RESOURCE_PAGE_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$7;

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController$7;-><init>(Lqy/a;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1428
    :cond_3
    return-void
.end method

.method private static scheduleAllVisibleRefresh(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V
    .locals 4

    .line 1584
    if-nez p2, :cond_0

    return-void

    .line 1585
    :cond_0
    const/4 v0, 0x0

    sget v1, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1586
    iget-object v1, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sget v2, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    const/16 v3, 0xe

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1587
    nop

    :goto_0
    if-gt v0, v1, :cond_1

    .line 1588
    iget-object v2, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget-object v3, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {p0, p1, v2, v3}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V

    .line 1587
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1590
    :cond_1
    return-void
.end method

.method private static scheduleRowUiRefresh(JLjava/lang/String;I)V
    .locals 2

    .line 2013
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, p0, v0

    if-nez v0, :cond_2

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2014
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->pendingChangedEps:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2015
    sget-boolean p3, Lapp/patches/downloader/DownloadSheetController;->uiUpdateScheduled:Z

    if-eqz p3, :cond_1

    return-void

    .line 2016
    :cond_1
    const/4 p3, 0x1

    sput-boolean p3, Lapp/patches/downloader/DownloadSheetController;->uiUpdateScheduled:Z

    .line 2017
    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$10;

    invoke-direct {v0, p0, p1, p2}, Lapp/patches/downloader/DownloadSheetController$10;-><init>(JLjava/lang/String;)V

    const-wide/16 p0, 0x3c

    invoke-virtual {p3, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2024
    return-void

    .line 2013
    :cond_2
    :goto_0
    return-void
.end method

.method public static scrollToEpisodeRangeAndPrioritize(I)V
    .locals 6

    .line 972
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 973
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 974
    if-eqz v0, :cond_4

    if-nez v1, :cond_0

    goto :goto_1

    .line 975
    :cond_0
    mul-int/lit8 p0, p0, 0x32

    const/4 v2, 0x0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 976
    invoke-virtual {v0}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 977
    if-le p0, v0, :cond_1

    move p0, v0

    .line 978
    :cond_1
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v3

    instance-of v3, v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v3, :cond_2

    .line 979
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v1, p0, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    goto :goto_0

    .line 981
    :cond_2
    invoke-virtual {v1, p0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 983
    :goto_0
    sput p0, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    .line 984
    add-int/lit8 p0, p0, 0xf

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sput p0, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    .line 985
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 986
    if-eqz v2, :cond_3

    .line 987
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    sget v3, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    sget v4, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    sget v5, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    invoke-static/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController;->enqueueVisibleSlice(JLapp/patches/downloader/DownloadSheetController$SeasonSession;III)V

    .line 989
    :cond_3
    return-void

    .line 974
    :cond_4
    :goto_1
    return-void
.end method

.method public static selectAllInPlace(Lcom/transsnet/downloader/adapter/g;ZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)Z
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsnet/downloader/adapter/g;",
            "Z",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)Z"
        }
    .end annotation

    .line 1151
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1152
    :cond_0
    invoke-virtual {p0}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v1

    .line 1153
    invoke-virtual {p0}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v2

    .line 1154
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 1156
    :cond_1
    nop

    .line 1157
    nop

    .line 1158
    const-wide/16 v3, 0x0

    move v5, v0

    move v8, v5

    move-wide v6, v3

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v5, v9, :cond_7

    .line 1159
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 1160
    if-nez v9, :cond_2

    goto :goto_1

    .line 1161
    :cond_2
    invoke-static {p0, v9}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 1162
    add-int/lit8 v8, v8, 0x1

    .line 1163
    invoke-virtual {v9, p1}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    .line 1164
    if-eqz p1, :cond_6

    .line 1165
    if-eqz v2, :cond_3

    invoke-virtual {v2, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1166
    :cond_3
    invoke-virtual {v9}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;

    move-result-object v9

    .line 1167
    if-eqz v9, :cond_4

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    cmp-long v10, v10, v3

    if-lez v10, :cond_4

    .line 1168
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    add-long/2addr v6, v9

    .line 1170
    :cond_4
    goto :goto_1

    .line 1172
    :cond_5
    invoke-virtual {v9}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v10

    if-nez v10, :cond_6

    .line 1173
    invoke-virtual {v9, v0}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    .line 1158
    :cond_6
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1177
    :cond_7
    invoke-virtual {p0}, Lcom/transsnet/downloader/adapter/g;->notifyDataSetChanged()V

    .line 1179
    cmp-long p0, v6, v3

    const/4 v1, 0x1

    if-lez p0, :cond_8

    invoke-static {v6, v7, v1}, Loh/b;->a(JI)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_8
    const-string p0, ""

    .line 1180
    :goto_2
    if-eqz p3, :cond_9

    .line 1181
    invoke-interface {p3, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1183
    :cond_9
    if-eqz p1, :cond_a

    if-lez v8, :cond_a

    move p0, v1

    goto :goto_3

    :cond_a
    move p0, v0

    .line 1184
    :goto_3
    if-eqz p2, :cond_c

    .line 1185
    if-eqz v2, :cond_b

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_4

    :cond_b
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 1186
    :goto_4
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1188
    :cond_c
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    invoke-static {p1, v2}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V

    .line 1189
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "selectAll="

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, " selectable="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, " count="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1191
    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    :cond_d
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1189
    const-string p3, "SELECT_ALL"

    invoke-static {p3, p1, p2, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 1192
    return v1
.end method

.method public static setActiveLanguageKey(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 409
    const-string v0, ""

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 410
    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 411
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 412
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p0, "default"

    .line 413
    :cond_2
    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    .line 414
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lang="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LANG_SET"

    invoke-static {p1, v0, v1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 415
    return-void
.end method

.method public static shouldRegisterSeasonObserver(Ljava/lang/Object;)Z
    .locals 4

    .line 2447
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 2448
    :cond_0
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->SEASON_OBSERVER_BOUND:Ljava/util/Map;

    monitor-enter v1

    .line 2449
    :try_start_0
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->SEASON_OBSERVER_BOUND:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2450
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 2452
    :cond_1
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->SEASON_OBSERVER_BOUND:Ljava/util/Map;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2453
    monitor-exit v1

    return v0

    .line 2454
    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static createMainRetryListener(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)Landroid/view/View$OnClickListener;
    .locals 1

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$MainRetryClickListener;

    invoke-direct {v0, p0}, Lapp/patches/downloader/DownloadSheetController$MainRetryClickListener;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;)V

    return-object v0
.end method

.method public static showErrorStateWithRetry(Lpy/a0;Lpy/z;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 5

    .line 2352
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "Failed to load episodes. Please try again."

    .line 2353
    :goto_0
    const-string v0, "Retry"

    const v1, -0x33000001    # -1.3421772E8f

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz p0, :cond_4

    iget-object v4, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_4

    .line 2354
    iget-object p1, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    invoke-virtual {p1, v2}, Lcom/noober/background/view/BLFrameLayout;->setVisibility(I)V

    .line 2355
    :cond_1
    iget-object p1, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2356
    iget-object p1, p0, Lpy/a0;->s:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p1, :cond_2

    .line 2357
    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 2358
    invoke-virtual {p1, v1}, Landroidx/appcompat/widget/AppCompatTextView;->setTextColor(I)V

    .line 2360
    :cond_2
    iget-object p0, p0, Lpy/a0;->t:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p0, :cond_3

    .line 2361
    invoke-virtual {p0, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 2362
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 2363
    if-eqz p3, :cond_3

    invoke-virtual {p0, p3}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2365
    :cond_3
    return-void

    .line 2367
    :cond_4
    if-eqz p1, :cond_7

    iget-object p0, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_7

    .line 2368
    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_5

    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2369
    :cond_5
    iget-object p0, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2370
    iget-object p0, p1, Lpy/z;->f:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p0, :cond_6

    .line 2371
    iget-object p0, p1, Lpy/z;->f:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 2372
    iget-object p0, p1, Lpy/z;->f:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, v1}, Landroidx/appcompat/widget/AppCompatTextView;->setTextColor(I)V

    .line 2374
    :cond_6
    iget-object p0, p1, Lpy/z;->g:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p0, :cond_7

    .line 2375
    iget-object p0, p1, Lpy/z;->g:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 2376
    iget-object p0, p1, Lpy/z;->g:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 2377
    if-eqz p3, :cond_7

    iget-object p0, p1, Lpy/z;->g:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, p3}, Landroidx/appcompat/widget/AppCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2380
    :cond_7
    return-void
.end method

.method public static showLoadingState(Lpy/a0;Lpy/z;)V
    .locals 2

    .line 2330
    const/16 v0, 0x8

    if-eqz p0, :cond_1

    .line 2331
    iget-object v1, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2332
    :cond_0
    iget-object v1, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    if-eqz v1, :cond_1

    iget-object p0, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/noober/background/view/BLFrameLayout;->setVisibility(I)V

    .line 2334
    :cond_1
    if-eqz p1, :cond_3

    .line 2335
    iget-object p0, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_2

    iget-object p0, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2336
    :cond_2
    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_3

    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2338
    :cond_3
    return-void
.end method

.method public static showQualityUnavailableState(Lpy/a0;Lpy/z;I)V
    .locals 4

    .line 2383
    if-lez p2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Not available in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "p"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, "Not available in this quality"

    .line 2384
    :goto_0
    const v0, -0x33000001    # -1.3421772E8f

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_4

    iget-object v3, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_4

    .line 2385
    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_1

    iget-object p0, p1, Lpy/z;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2386
    :cond_1
    iget-object p0, p1, Lpy/z;->c:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2387
    iget-object p0, p1, Lpy/z;->f:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p0, :cond_2

    .line 2388
    iget-object p0, p1, Lpy/z;->f:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 2389
    iget-object p0, p1, Lpy/z;->f:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setTextColor(I)V

    .line 2391
    :cond_2
    iget-object p0, p1, Lpy/z;->g:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p0, :cond_3

    .line 2392
    iget-object p0, p1, Lpy/z;->g:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 2394
    :cond_3
    return-void

    .line 2396
    :cond_4
    if-eqz p0, :cond_7

    iget-object p1, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_7

    .line 2397
    iget-object p1, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    invoke-virtual {p1, v2}, Lcom/noober/background/view/BLFrameLayout;->setVisibility(I)V

    .line 2398
    :cond_5
    iget-object p1, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2399
    iget-object p1, p0, Lpy/a0;->s:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p1, :cond_6

    .line 2400
    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 2401
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setTextColor(I)V

    .line 2403
    :cond_6
    iget-object p0, p0, Lpy/a0;->t:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p0, :cond_7

    .line 2404
    invoke-virtual {p0, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setVisibility(I)V

    .line 2407
    :cond_7
    return-void
.end method

.method private static startBackgroundResourceMetadata(JLqy/a;Lapp/patches/downloader/DownloadSheetController$SeasonSession;)V
    .locals 2

    .line 1488
    iget-object v0, p3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 1489
    if-gtz v0, :cond_0

    return-void

    .line 1490
    :cond_0
    if-nez p2, :cond_3

    .line 1491
    iget-object p2, p3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1492
    if-eqz v0, :cond_1

    const/4 v1, 0x1

    iput-boolean v1, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    .line 1493
    :cond_1
    goto :goto_0

    .line 1494
    :cond_2
    invoke-static {p0, p1, p3}, Lapp/patches/downloader/DownloadSheetController;->scheduleAllVisibleRefresh(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 1495
    return-void

    .line 1497
    :cond_3
    iget-wide v0, p3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    cmp-long v0, v0, p0

    if-nez v0, :cond_4

    return-void

    .line 1498
    :cond_4
    iput-wide p0, p3, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 1499
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->RESOURCE_PAGE_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/patches/downloader/DownloadSheetController$8;

    invoke-direct {v1, p3, p0, p1, p2}, Lapp/patches/downloader/DownloadSheetController$8;-><init>(Lapp/patches/downloader/DownloadSheetController$SeasonSession;JLqy/a;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1581
    return-void
.end method

.method public static switchQualityInPlace(I)V
    .locals 20

    .line 996
    move/from16 v3, p0

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 997
    sput v3, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    sget-boolean v2, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v2, :cond_no_sa_cancel

    const-string v2, "quality_switch"

    invoke-static {v2}, Lapp/patches/downloader/DownloadSheetController;->cancelSelectAllLoading(Ljava/lang/String;)V

    :cond_no_sa_cancel
    .line 998
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->pendingSeasonPayload:Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;

    .line 999
    if-eqz v2, :cond_0

    .line 1000
    iput v3, v2, Lapp/patches/downloader/DownloadSheetController$PendingSeasonPayload;->resolution:I

    .line 1002
    :cond_0
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 1003
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 1004
    if-eqz v2, :cond_b

    if-nez v4, :cond_1

    goto/16 :goto_4

    .line 1005
    :cond_1
    sget-object v5, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 1006
    if-nez v2, :cond_2

    return-void

    .line 1008
    :cond_2
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v6

    .line 1009
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1010
    invoke-virtual {v4}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v10

    .line 1011
    nop

    .line 1012
    nop

    .line 1013
    nop

    .line 1015
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_0
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v15

    if-ge v11, v15, :cond_8

    .line 1016
    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 1017
    if-nez v15, :cond_3

    move-object/from16 v17, v4

    move-wide/from16 v18, v6

    const/4 v5, 0x0

    goto :goto_2

    .line 1018
    :cond_3
    iget-object v5, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v15}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v16

    move-object/from16 v17, v4

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 1019
    invoke-virtual {v15, v3}, Lcom/transsion/baselib/db/download/DownloadBean;->setResolution(I)V

    .line 1020
    if-eqz v4, :cond_7

    .line 1021
    iget-object v5, v4, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    move-wide/from16 v18, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 1022
    if-eqz v5, :cond_4

    invoke-virtual {v5, v8, v9}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v6

    if-nez v6, :cond_4

    .line 1023
    invoke-static {v15, v5, v4}, Lapp/patches/downloader/DownloadSheetController;->applyVariantToBean(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    .line 1024
    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x0

    goto :goto_2

    .line 1026
    :cond_4
    iget-object v6, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v7, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-static {v15, v6, v7, v3}, Lapp/patches/downloader/DownloadSheetController;->clearBeanLinkKeepingMeta(Lcom/transsion/baselib/db/download/DownloadBean;Ljava/lang/String;II)V

    .line 1027
    invoke-virtual {v4}, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->isFullyResolved()Z

    move-result v6

    if-eqz v6, :cond_5

    if-nez v5, :cond_5

    .line 1028
    const/4 v4, 0x0

    invoke-virtual {v15, v4}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    .line 1029
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x0

    goto :goto_2

    .line 1031
    :cond_5
    if-eqz v5, :cond_6

    .line 1032
    const/4 v5, 0x0

    iput-boolean v5, v4, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    goto :goto_1

    .line 1031
    :cond_6
    const/4 v5, 0x0

    .line 1034
    :goto_1
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 1020
    :cond_7
    move-wide/from16 v18, v6

    const/4 v5, 0x0

    .line 1015
    :goto_2
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v4, v17

    move-wide/from16 v6, v18

    goto :goto_0

    .line 1040
    :cond_8
    move-object/from16 v17, v4

    move-wide/from16 v18, v6

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    .line 1041
    sget-object v5, Lapp/patches/downloader/DownloadSheetController;->activeGroupBinding:Lpy/z;

    .line 1042
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_9

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v6

    if-ne v12, v6, :cond_9

    if-nez v13, :cond_9

    .line 1043
    invoke-static {v4, v5, v3}, Lapp/patches/downloader/DownloadSheetController;->showQualityUnavailableState(Lpy/a0;Lpy/z;I)V

    goto :goto_3

    .line 1045
    :cond_9
    invoke-static {v4, v5}, Lapp/patches/downloader/DownloadSheetController;->hideMainAndGroupOverlays(Lpy/a0;Lpy/z;)V

    .line 1048
    :goto_3
    invoke-virtual/range {v17 .. v17}, Lcom/transsnet/downloader/adapter/g;->notifyDataSetChanged()V

    .line 1049
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    .line 1050
    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->syncQualityTabsForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSheetController;->maybeLogReadyTimings(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 1052
    if-lez v13, :cond_a

    .line 1053
    sget v4, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    sget v5, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    invoke-static/range {v0 .. v5}, Lapp/patches/downloader/DownloadSheetController;->enqueueMissingForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;III)V

    .line 1056
    :cond_a
    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v4

    sub-long v4, v4, v18

    .line 1057
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "res="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " total="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1058
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " readyCache="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " unavail="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " needFetch="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " durMs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1057
    const-string v3, "QUALITY_SWITCH_INPLACE"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 1061
    return-void

    .line 1004
    :cond_b
    :goto_4
    return-void
.end method

.method public static syncQualityTabsForActiveSession()V
    .locals 3

    .line 486
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    .line 487
    if-nez v0, :cond_0

    return-void

    .line 488
    :cond_0
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    .line 489
    if-nez v0, :cond_1

    return-void

    .line 490
    :cond_1
    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-static {v1, v2, v0}, Lapp/patches/downloader/DownloadSheetController;->syncQualityTabsForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    .line 491
    return-void
.end method

.method private static syncQualityTabsForSession(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V
    .locals 19

    .line 494
    move-wide/from16 v0, p0

    move-object/from16 v2, p2

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long v3, v0, v3

    if-nez v3, :cond_a

    if-eqz v2, :cond_a

    iget-object v3, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 495
    :cond_0
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeMainBinding:Lpy/a0;

    .line 496
    if-eqz v3, :cond_9

    iget-object v4, v3, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    if-nez v4, :cond_1

    goto/16 :goto_2

    .line 498
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 499
    invoke-virtual {v2, v4, v5}, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->computeLiveAvailableResolutions(J)Ljava/util/List;

    move-result-object v4

    .line 500
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_3

    .line 501
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 502
    iget-object v0, v3, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1, v6}, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->setResolutionTabsSilent(Ljava/util/List;I)V

    .line 503
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    .line 504
    sput v6, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabSel:I

    .line 506
    :cond_2
    return-void

    .line 509
    :cond_3
    sget v5, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->getTargetPreferredResolution()I

    move-result v7

    const-string v8, " se="

    const-string v9, "subj="

    if-lez v7, :cond_chk_cur_live

    if-eq v5, v7, :cond_chk_cur_live

    sget-boolean v10, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-nez v10, :cond_chk_cur_live

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_chk_cur_live

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " from="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " toSaved="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " live="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AUTO_SWITCH_SAVED"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    invoke-static {v7}, Lapp/patches/downloader/DownloadSheetController;->switchQualityInPlace(I)V

    return-void

    :cond_chk_cur_live
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    sget-boolean v10, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-nez v10, :cond_4

    if-lez v7, :cond_hint_cur

    move v10, v7

    goto :goto_hint_ready

    :cond_hint_cur
    if-lez v5, :cond_hint_def

    move v10, v5

    goto :goto_hint_ready

    :cond_hint_def
    const/16 v10, 0x2d0

    :goto_hint_ready
    invoke-static {v4, v10}, Lapp/patches/downloader/DownloadSheetController;->findNearestResolution(Ljava/util/List;I)I

    move-result v7

    if-lez v7, :cond_4

    if-eq v7, v5, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v2, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " from="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " to="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " live="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AUTO_SWITCH_NEAREST"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    invoke-static {v7}, Lapp/patches/downloader/DownloadSheetController;->switchQualityInPlace(I)V

    return-void

    .line 525
    :cond_4
    nop

    .line 526
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 527
    const/4 v7, 0x0

    move v10, v7

    :goto_0
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_7

    .line 528
    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 529
    sget v11, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    if-ne v13, v11, :cond_5

    const/4 v11, 0x1

    move/from16 v16, v11

    goto :goto_1

    :cond_5
    move/from16 v16, v7

    .line 530
    :goto_1
    if-eqz v16, :cond_6

    move v6, v10

    .line 531
    :cond_6
    new-instance v12, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    const/16 v17, 0x0

    iget-object v11, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    const-wide/16 v14, 0x0

    move-object/from16 v18, v11

    invoke-direct/range {v12 .. v18}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;-><init>(IJZILcom/transsion/baselib/db/download/VipInfo;)V

    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 527
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 534
    :cond_7
    sget-object v7, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    invoke-interface {v4, v7}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    sget v7, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabSel:I

    if-ne v6, v7, :cond_8

    .line 535
    return-void

    .line 538
    :cond_8
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v7, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabResolutions:Ljava/util/List;

    .line 539
    sput v6, Lapp/patches/downloader/DownloadSheetController;->lastRenderedTabSel:I

    .line 540
    iget-object v3, v3, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    invoke-virtual {v3, v5, v6}, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->setResolutionTabsSilent(Ljava/util/List;I)V

    .line 541
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " lang="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->languageKey:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " tabs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " curRes="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selIdx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TABS_SYNC"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    .line 545
    return-void

    .line 496
    :cond_9
    :goto_2
    return-void

    .line 494
    :cond_a
    :goto_3
    return-void
.end method

.method public static trackVmJob(Ljava/lang/String;Lkotlinx/coroutines/t1;)V
    .locals 4

    .line 359
    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 360
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->ACTIVE_VM_JOBS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/t1;

    .line 361
    if-eqz v0, :cond_1

    if-eq v0, p1, :cond_1

    .line 363
    const/4 p1, 0x0

    :try_start_0
    invoke-interface {v0, p1}, Lkotlinx/coroutines/t1;->cancel(Ljava/util/concurrent/CancellationException;)V

    .line 364
    const-string p1, "CANCEL_VM_JOB"

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "op="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v0, v1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 365
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 367
    :cond_1
    return-void

    .line 359
    :cond_2
    :goto_1
    return-void
.end method

.method public static updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpy/a0;",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;)V"
        }
    .end annotation

    .line 1108
    if-nez p0, :cond_0

    return-void

    .line 1109
    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    .line 1110
    nop

    .line 1111
    nop

    .line 1112
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz p1, :cond_3

    .line 1113
    move-wide v6, v1

    move v4, v3

    move v5, v4

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_4

    .line 1114
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/baselib/db/download/DownloadBean;

    .line 1115
    if-eqz v8, :cond_2

    invoke-static {v0, v8}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v9

    if-nez v9, :cond_1

    goto :goto_1

    .line 1116
    :cond_1
    add-int/lit8 v5, v5, 0x1

    .line 1117
    invoke-virtual {v8}, Lcom/transsion/baselib/db/download/DownloadBean;->getSize()Ljava/lang/Long;

    move-result-object v8

    .line 1118
    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v9, v9, v1

    if-lez v9, :cond_2

    .line 1119
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v6, v8

    .line 1113
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1112
    :cond_3
    move-wide v6, v1

    move v5, v3

    .line 1123
    :cond_4
    sput-object p1, Lapp/patches/downloader/DownloadSheetController;->lastCheckedListRef:Ljava/util/List;

    if-eqz p1, :cond_first_b0

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_first_b0

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/baselib/db/download/DownloadBean;

    goto :goto_first_b

    :cond_first_b0
    const/4 v8, 0x0

    :goto_first_b
    sput-object v8, Lapp/patches/downloader/DownloadSheetController;->lastFirstBeanRef:Lcom/transsion/baselib/db/download/DownloadBean;

    iget-object p1, p0, Lpy/a0;->q:Landroidx/appcompat/widget/AppCompatTextView;

    const/4 v0, 0x1

    if-eqz p1, :cond_7

    .line 1127
    :try_start_0
    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/transsnet/downloader/R$string;->str_download:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    const-string v0, "Download"

    :goto_2
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1138
    :cond_7
    :goto_3
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->lastCheckedListRef:Ljava/util/List;

    invoke-static {p0, v5, v6, v7, p1}, Lapp/patches/downloader/DownloadSheetController;->updateSelectionSummaryUi(Lpy/a0;IJLjava/util/List;)V

    invoke-static {p0, v5}, Lapp/patches/downloader/DownloadSheetController;->updateBottomButtonsStyle(Lpy/a0;I)V

    return-void
.end method

.method public static setActiveSubject(Lcom/transsion/moviedetailapi/bean/Subject;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->activeSubject:Lcom/transsion/moviedetailapi/bean/Subject;

    :cond_0
    return-void
.end method

.method private static formatSpacedSize(J)Ljava/lang/String;
    .locals 5

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Loh/b;->a(JI)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_4

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetter(C)Z

    move-result v2

    if-eqz v2, :cond_3

    if-lez v1, :cond_4

    add-int/lit8 v2, v1, -0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x20

    if-eq v2, v3, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-object p0

    :cond_5
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static updateSelectionSummaryUi(Lpy/a0;IJLjava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpy/a0;",
            "IJ",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lpy/a0;->x:Landroid/widget/LinearLayout;

    if-nez p0, :cond_1

    return-void

    :cond_1
    const-string v0, "miku_selection_summary"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/TextView;

    if-nez v0, :cond_2

    return-void

    :cond_2
    check-cast p0, Landroid/widget/TextView;

    const v0, -0x5c5c5d

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/view/View;->setClickable(Z)V

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v0, :cond_chk_retry_sum

    const-string p1, "Loading links\u2026 tap again to cancel"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_chk_retry_sum
    sget v0, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    if-lez v0, :cond_chk_no_elig

    sget-boolean v1, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    if-eqz v1, :cond_chk_no_elig

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-lez p1, :cond_fail_only_sum

    const/4 v3, 0x1

    if-ne p1, v3, :cond_fail_pl_ep

    const-string p1, "1 ep"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_fail_sz

    :cond_fail_pl_ep
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " eps"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_fail_sz
    invoke-static {p2, p3}, Lapp/patches/downloader/DownloadSheetController;->formatSpacedSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_fail_part_cnt

    const-string p2, " \u00b7 "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_fail_part_cnt
    const-string p1, " \u00b7 "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " failed \u00b7 Retry"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_apply_fail_span

    :cond_fail_only_sum
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " failed to load \u00b7 Tap to Retry"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_apply_fail_span
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Landroid/text/SpannableString;

    invoke-direct {p2, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const-string p3, "Retry"

    invoke-virtual {p1, p3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p3

    if-ltz p3, :cond_set_fail_txt

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance p4, Landroid/text/style/ForegroundColorSpan;

    const v0, -0x1af6ec

    invoke-direct {p4, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v0, 0x21

    invoke-virtual {p2, p4, p3, p1, v0}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance p4, Landroid/text/style/StyleSpan;

    const/4 v1, 0x1

    invoke-direct {p4, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p2, p4, p3, p1, v0}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_set_fail_txt
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    new-instance p1, Lapp/patches/downloader/DownloadSheetController$SelectAllRetryClickListener;

    invoke-direct {p1}, Lapp/patches/downloader/DownloadSheetController$SelectAllRetryClickListener;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_chk_no_elig
    if-gtz p1, :cond_chk_normal_sum

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllNoEligibleNotice:Z

    if-eqz v0, :cond_chk_normal_sum

    const-string p1, "No eligible episodes available"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_chk_normal_sum
    const-string v0, "0"

    const/4 v1, 0x4

    if-gtz p1, :cond_3

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_3
    invoke-static {p2, p3}, Lapp/patches/downloader/DownloadSheetController;->formatSpacedSize(J)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->activeSubject:Lcom/transsion/moviedetailapi/bean/Subject;

    const/4 v2, 0x0

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Lcom/transsion/moviedetailapi/bean/Subject;->isMovieType()Z

    move-result p3

    if-eqz p3, :cond_4

    const/4 p3, 0x1

    goto :goto_0

    :cond_4
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isUnifiedSessionActive()Z

    move-result p3

    if-nez p3, :cond_5

    if-eqz p4, :cond_5

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p3

    const/4 p4, 0x1

    if-ne p3, p4, :cond_5

    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->lastFirstBeanRef:Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Lcom/transsion/baselib/db/download/DownloadBean;->getSe()I

    move-result p4

    if-gtz p4, :cond_5

    invoke-virtual {p3}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result p3

    if-gtz p3, :cond_5

    const/4 p3, 0x1

    goto :goto_0

    :cond_5
    move p3, v2

    :goto_0
    if-eqz p3, :cond_7

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_6
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_7
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 p4, 0x1

    if-ne p1, p4, :cond_8

    const-string p1, "1 episode"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_8
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " episodes"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, " \u00b7 "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static fitBottomButtonTextSizes(Lpy/a0;)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lpy/a0;->g:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lpy/a0;->u:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x42380000    # 46.0f

    invoke-static {v3, v4}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v2, v4

    if-lez v2, :cond_3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    const/4 v5, 0x2

    const/high16 v6, 0x41580000    # 13.5f

    invoke-static {v5, v6, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v4

    new-instance v5, Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    const-string v6, "Deselect All"

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    if-eqz v6, :cond_fit_cur_txt_done

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_fit_cur_txt_done

    new-instance v7, Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v7, v6, v5

    if-lez v7, :cond_fit_cur_txt_done

    move v5, v6

    :cond_fit_cur_txt_done
    int-to-float v2, v2

    cmpl-float v6, v5, v2

    if-lez v6, :cond_2

    div-float/2addr v2, v5

    mul-float/2addr v4, v2

    const/high16 v2, 0x41180000    # 9.5f

    invoke-static {v3, v2}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    cmpg-float v3, v4, v2

    if-gez v3, :cond_1

    move v4, v2

    :cond_1
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_3
    :goto_0
    iget-object v0, p0, Lpy/a0;->b:Landroidx/appcompat/widget/LinearLayoutCompat;

    iget-object p0, p0, Lpy/a0;->q:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v0, :cond_6

    if-eqz p0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x42380000    # 46.0f

    invoke-static {v2, v3}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v1, v3

    if-lez v1, :cond_6

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    const/4 v4, 0x2

    const/high16 v5, 0x41580000    # 13.5f

    invoke-static {v4, v5, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    new-instance v4, Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_4
    const-string v5, "Download"

    :goto_1
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    int-to-float v1, v1

    cmpl-float v5, v4, v1

    if-lez v5, :cond_5

    div-float/2addr v1, v4

    mul-float/2addr v3, v1

    const/high16 v1, 0x41180000    # 9.5f

    invoke-static {v2, v1}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    cmpg-float v2, v3, v1

    if-gez v2, :cond_5

    move v3, v1

    :cond_5
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_6
    return-void
.end method

.method private static dpToPx(Landroid/content/Context;F)I
    .locals 1

    if-nez p0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static updateBottomButtonsStyle(Lpy/a0;I)V
    .locals 10

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lpy/a0;->b:Landroidx/appcompat/widget/LinearLayoutCompat;

    iget-object v1, p0, Lpy/a0;->g:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    :goto_0
    if-nez v2, :cond_2

    return-void

    :cond_2
    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v3

    iget-object v4, p0, Lpy/a0;->x:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_4

    if-eqz v3, :cond_3

    const/high16 v5, -0x1000000

    goto :goto_1

    :cond_3
    const v5, -0xf4f4f1

    :goto_1
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_4
    iget-object v4, p0, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    if-eqz v4, :cond_sync_tab_done

    invoke-static {v4}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V

    :cond_sync_tab_done
    const/4 v5, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    if-lez v4, :cond_5

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->fitBottomButtonTextSizes(Lpy/a0;)V

    :cond_5

    :cond_6
    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    const/4 v6, 0x1

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_9

    move v8, v5

    :goto_2
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_9

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v9, :cond_8

    invoke-static {v4, v9}, Lapp/patches/downloader/DownloadSheetController;->isEpisodeSelectable(Lcom/transsnet/downloader/adapter/g;Lcom/transsion/baselib/db/download/DownloadBean;)Z

    move-result v9

    if-eqz v9, :cond_8

    move v4, v6

    goto :goto_4

    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_9
    move v4, v5

    goto :goto_4

    :cond_a
    iget-object v4, p0, Lpy/a0;->f:Lcom/noober/background/view/BLFrameLayout;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_d

    :cond_b
    iget-object v4, p0, Lpy/a0;->n:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_c

    goto :goto_3

    :cond_c
    move v4, v6

    goto :goto_4

    :cond_d
    :goto_3
    move v4, v5

    :goto_4
    sget-boolean v7, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v7, :cond_sel_btn_not_loading

    const/4 v4, 0x1

    const/4 v8, 0x0

    iget-object v7, p0, Lpy/a0;->j:Landroidx/appcompat/widget/AppCompatImageView;

    goto :goto_5

    :cond_sel_btn_not_loading
    iget-object v7, p0, Lpy/a0;->j:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v4, :cond_e

    if-lez p1, :cond_e

    if-eqz v7, :cond_e

    invoke-virtual {v7}, Landroid/view/View;->isSelected()Z

    move-result v8

    if-eqz v8, :cond_e

    move v8, v6

    goto :goto_5

    :cond_e
    move v8, v5

    :goto_5
    if-eqz v1, :cond_16

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v5, 0x42c80000    # 100.0f

    invoke-static {v2, v5}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-nez v4, :cond_10

    if-eqz v3, :cond_f

    const v5, -0xf4f4f5

    const v6, 0x1cffffff

    goto :goto_6

    :cond_f
    const v5, -0xececed

    const v6, 0x18ffffff

    :goto_6
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v2, v5}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v9, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const v5, 0x3f266666    # 0.65f

    invoke-virtual {v1, v5}, Landroid/view/View;->setAlpha(F)V

    const v5, 0x66f5f5f1

    goto :goto_9

    :cond_10
    if-eqz v8, :cond_12

    if-eqz v3, :cond_11

    const v5, -0xddddde

    const v6, 0x70ffffff

    goto :goto_7

    :cond_11
    const v5, -0xd9d9da

    const v6, 0x66ffffff

    :goto_7
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x3fa00000    # 1.25f

    invoke-static {v2, v5}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v9, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v1, v5}, Landroid/view/View;->setAlpha(F)V

    const/4 v5, -0x1

    goto :goto_9

    :cond_12
    if-eqz v3, :cond_13

    const v5, -0xebebec

    const v6, 0x38ffffff

    goto :goto_8

    :cond_13
    const v5, -0xe5e5e6

    const v6, 0x33ffffff

    :goto_8
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v2, v5}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v6

    if-eqz v3, :cond_14

    const v5, 0x38ffffff

    goto :goto_a

    :cond_14
    const v5, 0x33ffffff

    :goto_a
    invoke-virtual {v9, v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v1, v5}, Landroid/view/View;->setAlpha(F)V

    const v5, -0xa0a0f

    :goto_9
    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v1, v9, v6}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setSelected(Z)V

    iget-object v6, p0, Lpy/a0;->u:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v6, :cond_15

    invoke-virtual {v6, v4}, Landroid/view/View;->setEnabled(Z)V

    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    sget-boolean v5, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v5, :cond_sel_normal_txt

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "Loading "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v9, Lapp/patches/downloader/DownloadSheetController;->selectAllLoadedCount:I

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v9, Lapp/patches/downloader/DownloadSheetController;->selectAllTotalCount:I

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_sel_text_done

    :cond_sel_normal_txt
    if-eqz v8, :cond_sel_all_text

    const-string v5, "Deselect All"

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_sel_text_done

    :cond_sel_all_text
    :try_start_sel
    sget v5, Lcom/transsnet/downloader/R$string;->download_select_all:I

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_sel
    .catchall {:try_start_sel .. :try_end_sel} :catch_sel

    goto :goto_sel_set

    :catch_sel
    const-string v5, "Select All"

    :goto_sel_set
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_sel_text_done
    :cond_15
    if-eqz v7, :cond_16

    sget-boolean v5, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v5, :cond_sel_icon_show

    const/16 v5, 0x8

    invoke-virtual {v7, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_15b_done

    :cond_sel_icon_show
    const/4 v5, 0x0

    invoke-virtual {v7, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v7, v4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v7, v5}, Landroid/view/View;->setClickable(Z)V

    if-eqz v4, :cond_15a

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_15b

    :cond_15a
    const v5, 0x3ed70a3d    # 0.42f

    :goto_15b
    invoke-virtual {v7, v5}, Landroid/view/View;->setAlpha(F)V

    :goto_15b_done
    :cond_16
    if-eqz v0, :cond_1a

    if-lez p1, :cond_17

    sget-boolean v4, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-nez v4, :cond_17

    const/4 v4, 0x1

    goto :goto_18

    :cond_17
    const/4 v4, 0x0

    :goto_18
    invoke-virtual {v0, v4}, Landroidx/appcompat/widget/LinearLayoutCompat;->setEnabled(Z)V

    invoke-virtual {v0, v4}, Landroidx/appcompat/widget/LinearLayoutCompat;->setClickable(Z)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    const/high16 v5, 0x42c80000    # 100.0f

    invoke-static {v2, v5}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    if-eqz v4, :cond_19

    const/4 v3, 0x3

    new-array v3, v3, [I

    const/4 v6, 0x0

    const v7, -0x1af6ec

    aput v7, v3, v6

    const/4 v6, 0x1

    const v7, -0x2ff7ee

    aput v7, v3, v6

    const/4 v6, 0x2

    const v7, -0x47f8f0

    aput v7, v3, v6

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v6, v7, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v6, v5}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V

    iget-object v3, p0, Lpy/a0;->i:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v3, :cond_18

    invoke-virtual {v3}, Landroid/widget/ImageView;->clearColorFilter()V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v5}, Landroid/view/View;->setAlpha(F)V

    :cond_18
    iget-object v3, p0, Lpy/a0;->q:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v3, :cond_1a

    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    :cond_19
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz v3, :cond_dl_off

    const v3, -0xe1f5f3

    goto :goto_dl_fill

    :cond_dl_off
    const v3, -0xd4eeeb

    :goto_dl_fill
    invoke-virtual {v6, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lapp/patches/downloader/DownloadSheetController;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    const v7, 0x3ae50914

    invoke-virtual {v6, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v6, v5}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V

    iget-object v3, p0, Lpy/a0;->i:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v3, :cond_19b

    const v5, -0x77000001

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v3, v5, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_19b
    iget-object v3, p0, Lpy/a0;->q:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v3, :cond_1a

    const v5, -0x77000001

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1a
    :goto_1a
    iget-object v2, p0, Lpy/a0;->x:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_1b

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;

    invoke-direct {v0, p0}, Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;-><init>(Lpy/a0;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :cond_1c

    :cond_1b
    if-eqz v0, :cond_1c

    new-instance v1, Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;

    invoke-direct {v1, p0}, Lapp/patches/downloader/DownloadSheetController$BottomHeightRunnable;-><init>(Lpy/a0;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1c
    return-void
.end method

.method private static waitForSharedBackoff(J)Z
    .locals 6

    .line 1799
    nop

    :goto_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1800
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    .line 1801
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 1802
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 1803
    :cond_0
    const-wide/16 v4, 0x96

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 1805
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1809
    nop

    .line 1810
    goto :goto_0

    .line 1806
    :catch_0
    move-exception p0

    .line 1807
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 1808
    return v1

    .line 1811
    :cond_1
    return v1
.end method

.method public static setExpectedSeasonSubjectId(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lapp/patches/downloader/DownloadSheetController;->expectedSeasonSubjectId:Ljava/lang/String;

    return-void
.end method

.method public static isExpectedSeasonSubject(Ljava/lang/String;J)Z
    .locals 5

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reason=gen subject="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " msgGen="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "STALE_SEASON_DROP"

    invoke-static {p1, v0, v1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_0
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->expectedSeasonSubjectId:Ljava/lang/String;

    if-eqz v2, :cond_2

    if-eqz p0, :cond_1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "reason=subject subject="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " expected="

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "STALE_SEASON_DROP"

    invoke-static {p1, v0, v1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static countSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)I
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSeasons()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static summarizeSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;->getSeasons()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    const/16 v3, 0x18

    if-lt v2, v3, :cond_1

    const-string v3, ",+more("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    if-lez v2, :cond_2

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/ResourcesSeason;->getSe()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_2
    const-string p0, "[]"

    return-object p0
.end method

.method public static clearSelectionsAndCardsForSwitch(Lpy/a0;Ljava/util/List;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpy/a0;",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    const/4 p2, 0x0

    if-eqz p1, :cond_3

    :try_start_1
    invoke-virtual {p1}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    :cond_1
    invoke-virtual {p1}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_2
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :goto_1
    sput-object p2, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    :cond_3
    if-eqz p0, :cond_6

    iget-object p1, p0, Lpy/a0;->g:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_reset_g_done

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    :cond_reset_g_done
    iget-object p1, p0, Lpy/a0;->j:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    sget v0, Lcom/transsnet/downloader/R$drawable;->selector_download_group_check:I

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_4
    iget-object p1, p0, Lpy/a0;->u:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz p1, :cond_5

    :try_start_2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/transsnet/downloader/R$string;->download_select_all:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    :cond_5
    :goto_2
    invoke-static {p0, p2}, Lapp/patches/downloader/DownloadSheetController;->updateDownloadButtonState(Lpy/a0;Ljava/util/List;)V

    :cond_6
    return-void
.end method

.method public static beginDubSwitch(Lpy/a0;Ljava/util/List;Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;Lcom/transsion/moviedetailapi/bean/DubsInfo;)Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpy/a0;",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;",
            "Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;",
            "Lcom/transsion/moviedetailapi/bean/DubsInfo;",
            ")",
            "Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p3}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :cond_1
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->activeSubjectId:Ljava/lang/String;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->y()Landroidx/lifecycle/b0;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

    :cond_2
    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->countSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)I

    move-result v3

    invoke-virtual {p3}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, v2, p3}, Lapp/patches/downloader/DownloadSheetController;->registerDubHintWithActiveSubject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, p3}, Lapp/patches/downloader/DownloadSheetController;->setActiveLanguageKey(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->setExpectedSeasonSubjectId(Ljava/lang/String;)V

    const-string v0, "dub_switch"

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelOldRequests(Ljava/lang/String;)V

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->clearQualityTabs(Lpy/a0;)V

    invoke-static {p0, p1, v0}, Lapp/patches/downloader/DownloadSheetController;->clearSelectionsAndCardsForSwitch(Lpy/a0;Ljava/util/List;Ljava/lang/String;)V

    sput-object v1, Lapp/patches/downloader/DownloadSheetController;->activeSubjectId:Ljava/lang/String;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->g()Landroidx/lifecycle/b0;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, v1}, Landroidx/lifecycle/b0;->q(Ljava/lang/Object;)V

    :cond_3
    invoke-virtual {p2}, Lcom/transsnet/downloader/viewmodel/DownloadResourcesDetectorViewModel;->n()Landroidx/lifecycle/b0;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->f()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsion/moviedetailapi/bean/DubsInfoData;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/DubsInfoData;->getDubs()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/transsion/moviedetailapi/bean/DubsInfo;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p2, v0}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->setSelected(Z)V

    goto :goto_0

    :cond_5
    if-eqz p0, :cond_6

    iget-object p0, p0, Lpy/a0;->A:Lcom/transsnet/downloader/widget/DownloadResolutionTabView;

    if-eqz p0, :cond_6

    if-eqz p3, :cond_6

    invoke-virtual {p0, p3}, Lcom/transsnet/downloader/widget/DownloadResolutionTabView;->updateAudioTrack(Ljava/lang/String;)V

    :cond_6
    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->getCachedSeasonList(Ljava/lang/String;)Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->countSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)I

    move-result p1

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->summarizeSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string p3, "from="

    invoke-direct {v6, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " to="

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " lang="

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " seasonsBefore="

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " cached="

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_7

    const/4 p3, 0x1

    goto :goto_1

    :cond_7
    const/4 p3, 0x0

    :goto_1
    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, " cachedSeasons="

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " seasons="

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DUB_SWITCH"

    invoke-static {p2, v4, v5, p1}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-object p0

    :cond_9
    :goto_2
    return-object v0
.end method

.method public static syncActiveDubFromObserver(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/DubsInfo;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lapp/patches/downloader/DownloadSheetController;->setActiveLanguageKey(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    if-eqz p2, :cond_0

    invoke-static {p0, p2}, Lapp/patches/downloader/DownloadSheetController;->cacheSeasonList(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)V

    :cond_0
    return-void
.end method

.method public static logSeasonRenderState(Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;I)V
    .locals 6

    invoke-static {p1}, Lapp/patches/downloader/DownloadSheetController;->countSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)I

    move-result v0

    invoke-static {p2}, Lapp/patches/downloader/DownloadSheetController;->countSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)I

    move-result v1

    invoke-static {p1}, Lapp/patches/downloader/DownloadSheetController;->summarizeSeasons(Lcom/transsion/moviedetailapi/bean/ResourcesSeasonList;)Ljava/lang/String;

    move-result-object v2

    sget-object p1, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string p1, "subject="

    invoke-direct {v5, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " lang="

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " listSeasons="

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " vmSeasons="

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " activeSe="

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " seasons="

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SEASON_RENDER"

    invoke-static {p1, v3, v4, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static logDubListState(Ljava/lang/String;Ljava/util/List;I)V
    .locals 8

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "subj="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_empty_size

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    goto :goto_size

    :cond_empty_size
    const/4 v3, 0x0

    :goto_size
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " selIdx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " dubs=["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_list_done

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_item
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_list_done

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/transsion/moviedetailapi/bean/DubsInfo;

    if-eqz v5, :cond_next_skip

    if-lez v4, :cond_no_comma

    const-string v6, ", "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_no_comma
    invoke-virtual {v5}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getSubjectId()Ljava/lang/String;

    move-result-object v6

    move-object v7, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7, p0, v5}, Lapp/patches/downloader/DownloadSheetController;->registerDubHintWithActiveSubject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    :cond_next_skip
    goto :goto_item

    :cond_list_done
    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DUB_LIST"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method private static registerDubHintWithActiveSubject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSubject:Lcom/transsion/moviedetailapi/bean/Subject;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/moviedetailapi/bean/Subject;->getTitle()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    invoke-static {p1}, Lcom/mymovie/playbackfix/H5StreamResolver;->getCachedSubjectTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p0, v0, p2}, Lcom/mymovie/playbackfix/H5StreamResolver;->registerDubTitleHint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public static logDubEmptyReceived(Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "subj="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " count=0 selIdx=-1 dubs=[]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DUB_LIST"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    const-string v2, "state=HIDDEN source=P1_empty count=0 selIdx=-1 label="

    const-string v3, "DUB_SELECTOR"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static logDubSelectorState(ZLjava/util/List;ILjava/lang/String;)V
    .locals 6

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    if-eqz p1, :cond_nil_list

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_count_ok

    :cond_nil_list
    const/4 v2, 0x0

    :goto_count_ok
    const-string v3, ""

    if-eqz p1, :cond_label_done

    if-ltz p2, :cond_label_done

    if-ge p2, v2, :cond_label_done

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/moviedetailapi/bean/DubsInfo;

    if-eqz v4, :cond_label_done

    invoke-virtual {v4}, Lcom/transsion/moviedetailapi/bean/DubsInfo;->getLanName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_label_done

    move-object v3, v4

    :cond_label_done
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "state="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_hidden

    const-string v5, "SHOWN"

    goto :goto_state_str

    :cond_hidden
    const-string v5, "HIDDEN"

    :goto_state_str
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " source="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " count="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " selIdx="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " label="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DUB_SELECTOR"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static logDubTrackUpdated(Landroid/view/View;Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    if-eqz p0, :cond_trk_hidden

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_trk_hidden

    const-string v2, "SHOWN"

    goto :goto_trk_state

    :cond_trk_hidden
    const-string v2, "HIDDEN"

    :goto_trk_state
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "state="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " source=updateAudioTrack label="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DUB_SELECTOR"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static initSheetQualityState()V
    .locals 5

    sget-object v0, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;

    invoke-virtual {v0}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    const-string v1, "download_last_resolution"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/tencent/mmkv/MMKV;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lapp/patches/downloader/DownloadSheetController;->savedPreferredResolution:I

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "saved="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "QUALITY_INIT"

    invoke-static {v3, v1, v2, v0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static getTargetPreferredResolution()I
    .locals 3

    sget v0, Lapp/patches/downloader/DownloadSheetController;->savedPreferredResolution:I

    if-gtz v0, :cond_ret_saved

    sget-object v0, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;

    invoke-virtual {v0}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    const-string v1, "download_last_resolution"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/tencent/mmkv/MMKV;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_ret_saved

    sput v0, Lapp/patches/downloader/DownloadSheetController;->savedPreferredResolution:I

    :cond_ret_saved
    return v0
.end method

.method public static onUserSelectedQuality(I)V
    .locals 4

    const-string v0, "quality_switch"

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->cancelSelectAllLoading(Ljava/lang/String;)V

    if-lez p0, :cond_skip_user_q

    sput p0, Lapp/patches/downloader/DownloadSheetController;->savedPreferredResolution:I

    sget-object v0, Lcom/transsion/baselib/report/launch/b;->a:Lcom/transsion/baselib/report/launch/b;

    invoke-virtual {v0}, Lcom/transsion/baselib/report/launch/b;->b()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    const-string v1, "download_last_resolution"

    invoke-virtual {v0, v1, p0}, Lcom/tencent/mmkv/MMKV;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "res="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "QUALITY_USER_PICK"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->switchQualityInPlace(I)V

    :cond_skip_user_q
    return-void
.end method

.method public static pickBestLegacyResolutionIndex(Ljava/util/List;II)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_legacy_ret0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_legacy_ret0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_leg_collect
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_leg_collected

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    if-eqz v3, :cond_leg_skip_item

    invoke-virtual {v3}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;->getResolution()I

    move-result v3

    if-lez v3, :cond_leg_skip_item

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_leg_skip_item
    goto :goto_leg_collect

    :cond_leg_collected
    if-lez p1, :cond_try_server_res

    move v2, p1

    goto :goto_leg_target

    :cond_try_server_res
    if-lez p2, :cond_def_target

    move v2, p2

    goto :goto_leg_target

    :cond_def_target
    const/16 v2, 0x2d0

    :goto_leg_target
    invoke-static {v1, v2}, Lapp/patches/downloader/DownloadSheetController;->findNearestResolution(Ljava/util/List;I)I

    move-result v1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    move v3, v0

    :goto_leg_idx
    if-ge v3, v2, :cond_legacy_ret0

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;

    if-eqz v4, :cond_leg_next

    invoke-virtual {v4}, Lcom/transsion/moviedetailapi/bean/DownloadResolutionItem;->getResolution()I

    move-result v4

    if-ne v4, v1, :cond_leg_next

    return v3

    :cond_leg_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_leg_idx

    :cond_legacy_ret0
    return v0
.end method

.method private static makeGroupMovieFallbackKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_empty

    goto :goto_app

    :cond_empty
    const-string p0, ""

    :goto_app
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static clearGroupMovieFallback(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {p0}, Lapp/patches/downloader/DownloadSheetController;->makeGroupMovieFallbackKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_ATTEMPTED:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_BEAN_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static tryStartGroupMovieFallback(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/Subject;ILandroidx/lifecycle/b0;Z)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;",
            "Ljava/lang/String;",
            "Lcom/transsion/moviedetailapi/bean/Subject;",
            "I",
            "Landroidx/lifecycle/b0<",
            "Lcom/transsnet/downloader/bean/DownloadListBean;",
            ">;Z)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p5, :cond_ret_false

    if-eqz p0, :cond_ret_false

    if-eqz p1, :cond_ret_false

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_ret_false

    if-eqz p4, :cond_ret_false

    if-eqz p2, :cond_type_ok

    invoke-virtual {p2}, Lcom/transsion/moviedetailapi/bean/Subject;->isMovieType()Z

    move-result p5

    if-nez p5, :cond_type_ok

    if-lez p3, :cond_type_ok

    return v0

    :cond_type_ok
    invoke-static {p1}, Lapp/patches/downloader/DownloadSheetController;->makeGroupMovieFallbackKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    sget-object p5, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_BEAN_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p5, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/transsnet/downloader/bean/DownloadListBean;

    const/4 v1, 0x1

    if-eqz p5, :cond_not_cached

    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "subj="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "MOVIE_FALLBACK_CACHE"

    invoke-static {p3, v2, v3, p1}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    invoke-virtual {p4, p5}, Landroidx/lifecycle/b0;->m(Ljava/lang/Object;)V

    return v1

    :cond_not_cached
    sget-object p5, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_ATTEMPTED:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "1"

    invoke-virtual {p5, p3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_launch_h5

    return v0

    :cond_launch_h5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p3

    instance-of p5, p3, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;

    const/4 v0, 0x0

    if-eqz p5, :cond_parent_null

    check-cast p3, Lcom/transsion/baseui/fragment/PageStatusFragment;

    invoke-virtual {p3}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object p3

    instance-of p5, p3, Lpy/a0;

    if-eqz p5, :cond_parent_null

    check-cast p3, Lpy/a0;

    move-object v5, p3

    goto :goto_a0_ready

    :cond_parent_null
    move-object v5, v0

    :goto_a0_ready
    invoke-virtual {p0}, Lcom/transsion/baseui/fragment/PageStatusFragment;->getMViewBinding()Lg4/a;

    move-result-object p3

    instance-of p5, p3, Lpy/z;

    if-eqz p5, :cond_z_null

    check-cast p3, Lpy/z;

    move-object v6, p3

    goto :goto_z_ready

    :cond_z_null
    move-object v6, v0

    :goto_z_ready
    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "subj="

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p5, "MOVIE_FALLBACK_START"

    invoke-static {p5, v3, v4, p3}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    new-instance v7, Lcom/transsnet/downloader/fragment/x1;

    invoke-direct {v7, p0}, Lcom/transsnet/downloader/fragment/x1;-><init>(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;)V

    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->DOWNLOAD_RESOLVE_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lapp/patches/downloader/DownloadSheetController$12;

    move-object v1, p3

    move-object v2, p1

    move-object v8, p2

    move-object v9, p4

    invoke-direct/range {v1 .. v9}, Lapp/patches/downloader/DownloadSheetController$12;-><init>(Ljava/lang/String;JLpy/a0;Lpy/z;Landroid/view/View$OnClickListener;Lcom/transsion/moviedetailapi/bean/Subject;Landroidx/lifecycle/b0;)V

    invoke-interface {p0, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0

    :cond_ret_false
    return v0
.end method

.method public static resolveLegacyMovieLocalizedTitle(Lcom/transsnet/downloader/bean/DownloadListBean;Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-eqz p0, :cond_raw_subj

    invoke-virtual {p0}, Lcom/transsnet/downloader/bean/DownloadListBean;->getSubjectTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_raw_subj

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_raw_subj

    goto :goto_raw_ready

    :cond_raw_subj
    if-eqz p1, :cond_ret_empty

    invoke-virtual {p1}, Lcom/transsion/moviedetailapi/bean/Subject;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_ret_empty

    :goto_raw_ready
    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->stripDubTagsForDisplay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    if-eqz p0, :cond_ret_raw

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_ret_raw

    const-string p1, "default"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_parse_lang

    :cond_ret_raw
    return-object v1

    :cond_ret_empty
    return-object v0

    :cond_parse_lang
    const-string p1, " ["

    :cond_base_done
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_tag_raw

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_tag_raw
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ret_raw

    const-string v0, "Original Audio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ret_raw

    const-string v0, "Original"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fmt_tag

    return-object v1

    :cond_fmt_tag
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " dub"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_append_tag

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x4

    if-le v0, v2, :cond_append_tag

    const/4 v3, 0x0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :cond_append_tag
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_join

    return-object v1

    :cond_join
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onLegacyGroupMovieResult(Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;Lcom/transsnet/downloader/bean/DownloadListBean;Ljava/lang/String;Lcom/transsion/moviedetailapi/bean/Subject;I)V
    .locals 2

    if-eqz p0, :cond_ret

    if-eqz p1, :cond_ret

    invoke-static {p1, p3}, Lapp/patches/downloader/DownloadSheetController;->resolveLegacyMovieLocalizedTitle(Lcom/transsnet/downloader/bean/DownloadListBean;Lcom/transsion/moviedetailapi/bean/Subject;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_title_done

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_title_done

    invoke-virtual {p1, v0}, Lcom/transsnet/downloader/bean/DownloadListBean;->setSubjectTitle(Ljava/lang/String;)V

    :cond_title_done
    if-lez p4, :cond_is_movie

    if-eqz p3, :cond_ret

    invoke-virtual {p3}, Lcom/transsion/moviedetailapi/bean/Subject;->isMovieType()Z

    move-result p3

    if-eqz p3, :cond_ret

    :cond_is_movie
    invoke-virtual {p1}, Lcom/transsnet/downloader/bean/DownloadListBean;->getItems()Ljava/util/List;

    move-result-object p3

    if-eqz p3, :cond_ret

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_ret

    if-eqz p2, :cond_no_cache

    invoke-static {p2}, Lapp/patches/downloader/DownloadSheetController;->makeGroupMovieFallbackKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->MOVIE_FALLBACK_BEAN_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p3, p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_no_cache
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p2

    instance-of p3, p2, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;

    if-eqz p3, :cond_ret

    check-cast p2, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;

    invoke-virtual {p2, p1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupMainFragment;->syncMovieResolutionTabs(Lcom/transsnet/downloader/bean/DownloadListBean;)I

    move-result p1

    if-lez p1, :cond_ret

    invoke-virtual {p0, p1}, Lcom/transsnet/downloader/fragment/DownloadReDetectorGroupFragment;->setResolutionForFallback(I)V

    :cond_ret
    return-void
.end method

.method public static isNetworkOnline()Z
    .locals 1

    :try_start_0
    sget-object v0, Lnh/m;->a:Lnh/m;

    invoke-virtual {v0}, Lnh/m;->e()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    const/4 v0, 0x1

    return v0
.end method

.method public static registerNetworkCallbackIfNeeded(Landroid/content/Context;)V
    .locals 2

    if-eqz p0, :cond_reg_done

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->networkCallbackRegistered:Z

    if-eqz v0, :cond_reg_try

    :cond_reg_done
    return-void

    :cond_reg_try
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->networkCallbackRegistered:Z

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_reg_end

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_reg_end

    check-cast p0, Landroid/net/ConnectivityManager;

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$NetCallback;

    invoke-direct {v0}, Lapp/patches/downloader/DownloadSheetController$NetCallback;-><init>()V

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_reg_end
    goto :goto_reg_ret

    :catchall_0
    move-exception p0

    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/downloader/DownloadSheetController;->networkCallbackRegistered:Z

    :goto_reg_ret
    return-void
.end method

.method public static onNetworkRestored()V
    .locals 9

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    if-eqz v0, :cond_net_ret

    if-nez v1, :cond_net_go

    :cond_net_ret
    return-void

    :cond_net_go
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    if-nez v2, :cond_net_sess

    return-void

    :cond_net_sess
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->ERR_STREAK:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    invoke-virtual {v1}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_net_ret

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_net_range

    return-void

    :cond_net_range
    sget v3, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    if-gez v3, :cond_net_s_ok

    move v3, v4

    :cond_net_s_ok
    sget v5, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    if-ge v5, v3, :cond_net_e_ok

    add-int/lit8 v5, v3, 0xe

    :cond_net_e_ok
    sget-object v6, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v6, :cond_net_lm_done

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v6

    instance-of v7, v6, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v7, :cond_net_lm_done

    check-cast v6, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v7

    invoke-virtual {v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v6

    if-ltz v7, :cond_net_lm_done

    move v3, v7

    if-lt v6, v7, :cond_net_lm_done

    move v5, v6

    :cond_net_lm_done
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, 0x0

    :goto_net_loop
    if-gt v3, v5, :cond_net_done_loop

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v6, :cond_net_next

    invoke-virtual {v6}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v6

    iget-object v7, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v7, :cond_net_next

    iget-boolean v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    if-eqz v8, :cond_net_next

    iget-boolean v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    if-nez v8, :cond_net_next

    iget-object v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v8}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_net_next

    const/4 v8, 0x0

    iput-boolean v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    invoke-static {v0, v6}, Lapp/patches/downloader/DownloadSheetController;->retrySingleEpisode(Ljava/lang/String;I)V

    add-int/lit8 v4, v4, 0x1

    :cond_net_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_net_loop

    :cond_net_done_loop
    if-lez v4, :cond_net_fin

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "retriedVisible="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "OFFLINE_AUTO_RETRY"

    invoke-static {v3, v0, v1, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    :cond_net_fin
    return-void
.end method

.method public static forcePrioritizeFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V
    .locals 2

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-nez v0, :cond_fp_done

    const/4 v0, -0x1

    sput v0, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    sput v0, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    invoke-static {p0, p1, p2, p3}, Lapp/patches/downloader/DownloadSheetController;->prioritizeFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/String;J)V

    :cond_fp_done
    return-void
.end method

.method public static hasAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_fv_go

    return v0

    :cond_fv_go
    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_fv_loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_fv_ret

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v1, :cond_fv_loop

    invoke-virtual {v1, p1, p2}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v2

    if-nez v2, :cond_fv_loop

    const/4 p0, 0x1

    return p0

    :cond_fv_ret
    return v0
.end method

.method public static isConfirmedNoSources(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_ns_ret

    iget-boolean v1, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-eqz v1, :cond_ns_ret

    iget v1, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastHttpCode:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_ns_ret

    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    const-string v1, "No streams"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ns_yes

    const-string v1, "No downloads in response"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_ns_ret

    :cond_ns_yes
    const/4 v0, 0x1

    :cond_ns_ret
    return v0
.end method

.method private static ensureEpisodeTaskQueued(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;Z)V
    .locals 8

    if-eqz p0, :cond_eq_ret

    if-nez p1, :cond_eq_go

    :cond_eq_ret
    return-void

    :cond_eq_go
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iget-object v2, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_eq_sess

    return-void

    :cond_eq_sess
    iget-object v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_eq_enqueue

    return-void

    :cond_eq_enqueue
    if-eqz p2, :cond_eq_reset_flag

    const/4 v2, 0x0

    iput v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    iput-boolean v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    iput-boolean v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    iput-boolean v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    const/4 v2, 0x0

    iput-object v2, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    :cond_eq_reset_flag
    iget v3, p1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->ep:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move v6, p2

    invoke-static/range {v0 .. v7}, Lapp/patches/downloader/DownloadSheetController;->enqueueEpisodeTask(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V

    return-void
.end method

.method private static pruneExpiredVariants(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)V
    .locals 2

    if-nez p0, :cond_pe_go

    return-void

    :cond_pe_go
    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_pe_loop
    :goto_pe_loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_pe_ret

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v0, :cond_pe_loop

    invoke-virtual {v0, p1, p2}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v0

    if-eqz v0, :cond_pe_loop

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_pe_loop

    :cond_pe_ret
    return-void
.end method

.method private static safeNotifyItemChanged(Lcom/transsnet/downloader/adapter/g;I)V
    .locals 2

    if-nez p0, :cond_sn_go

    return-void

    :cond_sn_go
    :try_start_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_sn_done

    :catch_0
    move-exception v0

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    if-eqz v0, :cond_sn_done

    new-instance v1, Lapp/patches/downloader/DownloadSheetController$SafeNotifyRunnable;

    invoke-direct {v1, p0, p1}, Lapp/patches/downloader/DownloadSheetController$SafeNotifyRunnable;-><init>(Lcom/transsnet/downloader/adapter/g;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_sn_done
    :goto_sn_done
    return-void
.end method

.method private static maybeLogReadyTimings(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V
    .locals 13

    if-nez p2, :cond_ml_go

    return-void

    :cond_ml_go
    iget-boolean v0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->firstReadyLogged:Z

    if-eqz v0, :cond_ml_chk

    iget-boolean v0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->allVisibleReadyLogged:Z

    if-eqz v0, :cond_ml_chk

    return-void

    :cond_ml_chk
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    if-nez v0, :cond_ml_list

    return-void

    :cond_ml_list
    invoke-virtual {v0}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_ml_empty

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_ml_calc

    :cond_ml_empty
    return-void

    :cond_ml_calc
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lapp/patches/downloader/DownloadDiagLog;->nowMs()J

    move-result-wide v3

    iget-wide v5, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->sessionStartMs:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_ml_zero_el

    sub-long v7, v3, v5

    :cond_ml_zero_el
    sget v3, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    iget-boolean v4, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->firstReadyLogged:Z

    const-string v5, " elapsedMs="

    const-string v6, " se="

    const-string v9, "subj="

    if-nez v4, :cond_ml_vis_check

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_ml_first_loop
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_ml_vis_check

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v10, :cond_ml_first_loop

    iget-object v11, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v10}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v11, :cond_ml_first_loop

    iget-object v11, v11, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v11, :cond_ml_first_loop

    invoke-virtual {v11, v1, v2}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v11

    if-nez v11, :cond_ml_first_loop

    const/4 v4, 0x1

    iput-boolean v4, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->firstReadyLogged:Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, " ep="

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v10, "FIRST_READY_CARD"

    invoke-static {v10, p0, p1, v4}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    :cond_ml_vis_check
    iget-boolean v4, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->allVisibleReadyLogged:Z

    if-eqz v4, :cond_ml_vis_start

    return-void

    :cond_ml_vis_start
    sget v4, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    const/4 v10, 0x0

    if-gez v4, :cond_ml_vs_ok

    move v4, v10

    :cond_ml_vs_ok
    sget v10, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    if-ge v10, v4, :cond_ml_ve_ok

    move v10, v4

    :cond_ml_ve_ok
    sget-object v11, Lapp/patches/downloader/DownloadSheetController;->activeRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v11, :cond_ml_clamp

    invoke-virtual {v11}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v11

    instance-of v12, v11, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v12, :cond_ml_clamp

    check-cast v11, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v12

    invoke-virtual {v11}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v11

    if-ltz v12, :cond_ml_clamp

    move v4, v12

    if-lt v11, v12, :cond_ml_clamp

    move v10, v11

    :cond_ml_clamp
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    add-int/lit8 v11, v11, -0x1

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-le v4, v10, :cond_ml_loop_setup

    return-void

    :cond_ml_loop_setup
    const/4 v11, 0x0

    move v12, v4

    :goto_ml_vis
    if-gt v12, v10, :cond_ml_all_done

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v1, :cond_ml_vis_next

    iget-object v2, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v1, :cond_ml_vis_next

    iget-boolean v2, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-nez v2, :cond_ml_chk_ready

    return-void

    :cond_ml_chk_ready
    iget-object v1, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v1, :cond_ml_vis_next

    add-int/lit8 v11, v11, 0x1

    :cond_ml_vis_next
    add-int/lit8 v12, v12, 0x1

    goto :goto_ml_vis

    :cond_ml_all_done
    const/4 v0, 0x1

    iput-boolean v0, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->allVisibleReadyLogged:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " vis="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ".."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " ready="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ALL_VISIBLE_READY"

    invoke-static {v0, p0, p1, p2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method private static handleOfflineFastFail(Lapp/patches/downloader/DownloadSheetController$FetchTask;Lapp/patches/downloader/DownloadSheetController$SeasonSession;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V
    .locals 10

    if-eqz p0, :cond_hff_ret

    if-nez p1, :cond_hff_go

    :cond_hff_ret
    return-void

    :cond_hff_go
    const-string v0, "FAIL_OFFLINE"

    iget-wide v1, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v3, p1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v4, p1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    iget v5, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const-string v9, "err=Offline"

    invoke-static/range {v0 .. v9}, Lapp/patches/downloader/DownloadDiagLog;->logH5Worker(Ljava/lang/String;JLjava/lang/String;IIIJLjava/lang/String;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p2, :cond_hff_ext

    iput-boolean v0, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    iput-boolean v1, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    iput-boolean v0, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    const-string v0, "Offline"

    iput-object v0, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    iput v1, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastHttpCode:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {p2, v3, v4}, Lapp/patches/downloader/DownloadSheetController;->hasAnyFreshVariant(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;J)Z

    move-result v0

    if-nez v0, :cond_hff_st

    const/4 v0, 0x2

    iput v0, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    :cond_hff_st
    iget-wide v3, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    iget-object v0, p1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    iget v5, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v3, v4, v0, v5}, Lapp/patches/downloader/DownloadSheetController;->scheduleRowUiRefresh(JLjava/lang/String;I)V

    iget-object v0, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    iget v3, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->ep:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_hff_ext

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    iput-object v2, p2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->activeWaiter:Ljava/util/concurrent/CompletableFuture;

    :cond_hff_ext
    iget-object p2, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->externalWaiter:Ljava/util/concurrent/CompletableFuture;

    if-eqz p2, :cond_hff_post

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    :cond_hff_post
    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object p2, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-nez p2, :cond_hff_ret

    iget-object p2, p1, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_hff_ret

    iget-wide v0, p0, Lapp/patches/downloader/DownloadSheetController$FetchTask;->generation:J

    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    new-instance p2, Lapp/patches/downloader/DownloadSheetController$9;

    invoke-direct {p2, v0, v1, p1}, Lapp/patches/downloader/DownloadSheetController$9;-><init>(JLapp/patches/downloader/DownloadSheetController$SeasonSession;)V

    invoke-virtual {p0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static cleanCardTitleView(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/transsnet/downloader/R$id;->tv_title:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-nez v1, :cond_1

    return-void

    :cond_1
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->stripDubTagsForDisplay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method public static stripDubTagsForDisplay(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    if-eqz p0, :cond_ret

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_check_bracket

    :cond_ret
    return-object p0

    :cond_check_bracket
    const/16 v0, 0x5b

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_build

    return-object p0

    :cond_build
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    :goto_loop
    if-ge v1, v2, :cond_loop_end

    const/16 v3, 0x5b

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-gez v3, :cond_found_open

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :cond_loop_end

    :cond_found_open
    const/16 v4, 0x5d

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-gez v4, :cond_found_close

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :cond_loop_end

    :cond_found_close
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v3, v4}, Lapp/patches/downloader/DownloadSheetController;->isDubTagContent(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v6

    if-nez v6, :cond_skip_tag

    add-int/lit8 v7, v4, 0x1

    invoke-virtual {p0, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_skip_tag
    add-int/lit8 v1, v4, 0x1

    goto :goto_loop

    :cond_loop_end
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_spaces
    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_spaces_done

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_spaces

    :cond_spaces_done
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, " \u00b7"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_empty

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_check_empty

    const/4 v3, 0x0

    sub-int/2addr v1, v2

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_check_empty
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_return_clean

    return-object p0

    :cond_return_clean
    return-object v0
.end method

.method private static isDubTagContent(Ljava/lang/String;Ljava/lang/String;II)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "dub"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_true

    const-string v3, "audio"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_true

    const-string v3, "original"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_true

    const-string v3, "sub"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_true

    const-string v3, "subbed"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_true

    const-string v3, "subtitled"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_true

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "|"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string p1, "|hindi|english|tamil|telugu|malayalam|kannada|bengali|punjabi|marathi|gujarati|urdu|japanese|korean|chinese|mandarin|cantonese|spanish|french|german|italian|portuguese|russian|arabic|turkish|indonesian|thai|vietnamese|tagalog|filipino|malay|persian|farsi|khmer|burmese|sinhala|nepali|swahili|eng|hi|jpn|kor|sub|"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_check_active

    :cond_true
    return v4

    :cond_check_active
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->activeLanguageKey:Ljava/lang/String;

    if-eqz v3, :cond_check_dup

    const/16 p1, 0x3a

    invoke-virtual {v3, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-ltz p1, :cond_act_raw

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    :cond_act_raw
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_check_dup

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_check_dup

    return v4

    :cond_check_dup
    if-eqz p0, :cond_ret_false

    add-int/lit8 v2, p3, 0x1

    invoke-virtual {p0, p2, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    if-ltz v3, :cond_check_prev

    return v4

    :cond_check_prev
    if-lez p2, :cond_ret_false

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p0, v2, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_ret_false

    return v4

    :cond_ret_false
    return v0
.end method

.method public static isSelectAllLoading()Z
    .locals 1

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    return v0
.end method

.method private static isSelectAllTokenValid(JJLjava/lang/String;I)Z
    .locals 4

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, p0, v2

    if-eqz v0, :cond_1

    return v1

    :cond_1
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SELECT_ALL_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, p2, v2

    if-eqz v0, :cond_2

    return v1

    :cond_2
    if-eqz p4, :cond_4

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget v0, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    if-eq v0, p5, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    :goto_0
    return v1
.end method

.method public static applySelectAllRowDisabledIfActive(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V
    .locals 2

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v0, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->itemView:Landroid/view/View;

    if-eqz v0, :cond_1

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_1
    sget v0, Lcom/transsnet/downloader/R$id;->iv_check:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    :cond_2
    sget v0, Lcom/transsnet/downloader/R$id;->tv_time:I

    invoke-virtual {p0, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static cancelSelectAllLoading(Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SELECT_ALL_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    const/4 v1, 0x0

    sput-boolean v1, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    sput v1, Lapp/patches/downloader/DownloadSheetController;->selectAllLoadedCount:I

    sput v1, Lapp/patches/downloader/DownloadSheetController;->selectAllTotalCount:I

    sput-boolean v1, Lapp/patches/downloader/DownloadSheetController;->selectAllNoEligibleNotice:Z

    const-string v2, "keep_retry"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    sput-boolean v1, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    sput v1, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    :cond_0
    if-eqz v0, :cond_2

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reason="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "SELECT_ALL_CANCEL"

    invoke-static {v2, v0, v1, p0}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne p0, v0, :cond_1

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->refreshAllVisibleAndTotalsUi()V

    return-void

    :cond_1
    sget-object p0, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    if-eqz p0, :cond_2

    new-instance v0, Lapp/patches/downloader/DownloadSheetController$SelectAllCancelUiRunnable;

    invoke-direct {v0}, Lapp/patches/downloader/DownloadSheetController$SelectAllCancelUiRunnable;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method public static refreshAllVisibleAndTotalsUi()V
    .locals 1

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    return-void
.end method

.method private static refreshAutoRetryFailedCount()I
    .locals 9

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v3, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    if-nez v0, :cond_1

    sput v2, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    sput-boolean v2, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    return v2

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget v5, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    invoke-virtual {v1}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v6, v2

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v8

    if-nez v8, :cond_2

    iget-object v8, v0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v7}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v7, :cond_2

    iget-object v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/patches/downloader/DownloadSheetController$VariantData;

    sget v5, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    if-eqz v8, :cond_3

    invoke-virtual {v8, v3, v4}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_3
    iget-boolean v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v8, :cond_2

    iget-boolean v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    if-nez v8, :cond_2

    invoke-static {v7}, Lapp/patches/downloader/DownloadSheetController;->isConfirmedNoSources(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Z

    move-result v7

    if-nez v7, :cond_2

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    sput v6, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    if-gtz v6, :cond_5

    sput-boolean v2, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    :cond_5
    return v6

    :cond_6
    :goto_1
    sput v2, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    sput-boolean v2, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    return v2
.end method

.method public static handleSelectAllTap()Z
    .locals 5

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isUnifiedSessionActive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    sget-boolean v4, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v4, :cond_3

    const-string v2, "toggle_cancel"

    invoke-static {v2}, Lapp/patches/downloader/DownloadSheetController;->cancelSelectAllLoading(Ljava/lang/String;)V

    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->activeSelectListener:Lkotlin/jvm/functions/Function2;

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeFormatSizeListener:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v2, v4}, Lapp/patches/downloader/DownloadSheetController;->selectAllInPlace(Lcom/transsnet/downloader/adapter/g;ZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)Z

    return v3

    :cond_3
    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSheetController;->areAllSelectableChecked(Lcom/transsnet/downloader/adapter/g;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_4

    sput-boolean v1, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    sput v1, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    sput-boolean v1, Lapp/patches/downloader/DownloadSheetController;->selectAllNoEligibleNotice:Z

    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->activeSelectListener:Lkotlin/jvm/functions/Function2;

    sget-object v4, Lapp/patches/downloader/DownloadSheetController;->activeFormatSizeListener:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v2, v4}, Lapp/patches/downloader/DownloadSheetController;->selectAllInPlace(Lcom/transsnet/downloader/adapter/g;ZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)Z

    return v3

    :cond_4
    invoke-static {v1}, Lapp/patches/downloader/DownloadSheetController;->startSelectAllBatch(Z)V

    return v3

    :cond_5
    :goto_0
    return v3
.end method

.method public static retryFailedSelectAll()V
    .locals 2

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isUnifiedSessionActive()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Luh/b;->a:Luh/b$a;

    sget v1, Lcom/tn/lib/widget/R$string;->no_network_toast:I

    invoke-virtual {v0, v1}, Luh/b$a;->d(I)V

    return-void

    :cond_1
    const/4 v0, 0x1

    invoke-static {v0}, Lapp/patches/downloader/DownloadSheetController;->startSelectAllBatch(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static countSelectAllDone(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Ljava/util/List;IJJ)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/patches/downloader/DownloadSheetController$SeasonSession;",
            "Ljava/util/List<",
            "Lcom/transsion/baselib/db/download/DownloadBean;",
            ">;IJJ)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-nez v1, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    iget-object v2, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v2, :cond_3

    invoke-virtual {v2, p5, p6}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v2

    if-nez v2, :cond_3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    iget-boolean v2, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v2, :cond_1

    iget-boolean v1, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-nez v1, :cond_3a

    iget-wide v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    cmp-long v1, v1, p3

    if-eqz v1, :cond_1

    :cond_3a
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v0
.end method

.method private static hasPendingResourceForRes(Lapp/patches/downloader/DownloadSheetController$SeasonSession;IJ)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    iget-wide v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    cmp-long v1, v1, p2

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iget-object p0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->resourceResolved:Z

    if-nez v2, :cond_1

    iget-boolean v2, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v2, :cond_1

    iget-object v1, v1, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v1, :cond_2

    invoke-virtual {v1, p2, p3}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_1
    return v0
.end method

.method private static startSelectAllBatch(Z)V
    .locals 17

    move/from16 v16, p0

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    if-eqz v0, :cond_b

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    if-nez v9, :cond_1

    return-void

    :cond_1
    invoke-virtual {v1}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v10

    if-eqz v10, :cond_b

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_4

    :cond_2
    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->CURRENT_GEN:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    sget v11, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->isNetworkOnline()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->ERR_STREAK:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    sget-object v2, Lapp/patches/downloader/DownloadSheetController;->BACKOFF_UNTIL_MS:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    :cond_3
    move v2, v3

    :goto_0
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v6

    if-ge v2, v6, :cond_8

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v6, :cond_7

    iget-object v7, v9, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v6, :cond_7

    iget-object v7, v6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v7, :cond_4

    invoke-virtual {v7, v12, v13}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_1

    :cond_4
    iget-boolean v7, v6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-nez v7, :cond_5

    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    iget-boolean v7, v6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    if-nez v7, :cond_6

    invoke-static {v6}, Lapp/patches/downloader/DownloadSheetController;->isConfirmedNoSources(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Z

    move-result v6

    if-nez v6, :cond_6

    const/4 v2, 0x1

    goto :goto_2

    :cond_6
    invoke-static {v9, v11, v4, v5}, Lapp/patches/downloader/DownloadSheetController;->hasPendingResourceForRes(Lapp/patches/downloader/DownloadSheetController$SeasonSession;IJ)Z

    move-result v6

    if-eqz v6, :cond_7

    const/4 v2, 0x1

    goto :goto_2

    :cond_7
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_8
    move v2, v3

    :goto_2
    sget-object v6, Lapp/patches/downloader/DownloadSheetController;->SELECT_ALL_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v6

    move-wide/from16 v14, v6

    if-nez v2, :cond_9

    const/4 v2, 0x1

    sput-boolean v2, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    move-object v8, v0

    move v9, v11

    invoke-static/range {v4 .. v9}, Lapp/patches/downloader/DownloadSheetController;->finalizeSelectAllBatchUi(JJLjava/lang/String;I)V

    return-void

    :cond_9
    sput-boolean v3, Lapp/patches/downloader/DownloadSheetController;->selectAllNoEligibleNotice:Z

    if-nez v16, :cond_a

    sput-boolean v3, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    sput v3, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    :cond_a
    invoke-virtual {v1}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v2

    if-eqz v2, :cond_clear_chk_done

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    :cond_clear_chk_done
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_clear_chk
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_clear_chk_fin

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/baselib/db/download/DownloadBean;

    if-eqz v6, :goto_clear_chk

    invoke-virtual {v6, v3}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    goto :goto_clear_chk

    :cond_clear_chk_fin
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    sput v2, Lapp/patches/downloader/DownloadSheetController;->selectAllTotalCount:I

    move-object v2, v9

    move-object v3, v10

    move-wide v7, v12

    move-wide v12, v4

    move-wide v5, v12

    move v4, v11

    invoke-static/range {v2 .. v8}, Lapp/patches/downloader/DownloadSheetController;->countSelectAllDone(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Ljava/util/List;IJJ)I

    move-result v2

    sput v2, Lapp/patches/downloader/DownloadSheetController;->selectAllLoadedCount:I

    const/4 v3, 0x1

    sput-boolean v3, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "total="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lapp/patches/downloader/DownloadSheetController;->selectAllTotalCount:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " initialDone="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " res="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v1, "SELECT_ALL_START"

    invoke-static {v1, v12, v13, v2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->DOWNLOAD_RESOLVE_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;

    move-wide v3, v12

    move-wide v5, v14

    move-object v7, v0

    move-object v8, v9

    move v9, v11

    invoke-direct/range {v2 .. v9}, Lapp/patches/downloader/DownloadSheetController$SelectAllBatchRunnable;-><init>(JJLjava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_b
    :goto_4
    return-void
.end method

.method public static runSelectAllBatchWorker(JJLjava/lang/String;Lapp/patches/downloader/DownloadSheetController$SeasonSession;I)V
    .locals 22

    move-wide/from16 v14, p0

    move-wide/from16 v16, p2

    move-object/from16 v18, p4

    move/from16 v19, p6

    invoke-static/range {v14 .. v19}, Lapp/patches/downloader/DownloadSheetController;->isSelectAllTokenValid(JJLjava/lang/String;I)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    :cond_0
    move-object/from16 v2, p5

    move/from16 v11, p6
    iget-object v12, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-gtz v13, :cond_1

    return-void

    :cond_1
    sget v3, Lapp/patches/downloader/DownloadSheetController;->visibleStartIdx:I

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v5, v13, -0x1

    sget v6, Lapp/patches/downloader/DownloadSheetController;->visibleEndIdx:I

    if-ge v6, v3, :cond_2

    add-int/lit8 v6, v3, 0xe

    :cond_2
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v14

    add-int/lit8 v6, v14, 0x8

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v15

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v13}, Ljava/util/ArrayList;-><init>(I)V

    move v5, v3

    :goto_0
    if-gt v5, v14, :cond_3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    add-int/lit8 v5, v14, 0x1

    :goto_1
    if-gt v5, v15, :cond_4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    move v5, v4

    :goto_2
    if-ge v5, v13, :cond_7

    if-lt v5, v3, :cond_5

    if-le v5, v15, :cond_6

    :cond_5
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v4, v3

    const/4 v3, 0x0

    :goto_3
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    if-ge v3, v8, :cond_e

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-interface {v12, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v0, v2, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v0, :cond_d

    iget-object v1, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/patches/downloader/DownloadSheetController$VariantData;

    move-object/from16 v18, v7

    move v10, v8

    move-wide/from16 v7, v20

    if-eqz v1, :cond_8

    invoke-virtual {v1, v7, v8}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v16

    if-nez v16, :cond_8

    goto :goto_7

    :cond_8
    iget-boolean v11, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-eqz v11, :cond_9

    iget-boolean v11, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    if-eqz v11, :cond_9

    if-nez v1, :cond_9

    goto :goto_7

    :cond_9
    if-gt v10, v14, :cond_a

    if-lt v10, v4, :cond_a

    const/4 v11, 0x1

    goto :goto_4

    :cond_a
    if-gt v10, v15, :cond_b

    if-le v10, v14, :cond_b

    const/4 v11, 0x2

    goto :goto_4

    :cond_b
    const/4 v11, 0x3

    :goto_4
    const/4 v1, 0x1

    const/4 v2, 0x0

    iput v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->state:I

    iput-boolean v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    iput-boolean v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    iput-boolean v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->offlineFailed:Z

    const/4 v2, 0x0

    iput-object v2, v0, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->lastError:Ljava/lang/String;

    new-instance v2, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v2}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sub-int v0, v10, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v10

    move-object/from16 v16, v2

    move-wide/from16 v0, p0

    move-object/from16 v2, p5

    move/from16 v19, v3

    move v3, v9

    move/from16 v17, v4

    move v4, v11

    move-object v11, v5

    move v5, v10

    move-object v10, v6

    const/4 v6, 0x1

    move-object/from16 v7, v16

    invoke-static/range {v0 .. v7}, Lapp/patches/downloader/DownloadSheetController;->enqueueEpisodeTask(JLapp/patches/downloader/DownloadSheetController$SeasonSession;IIIZLjava/util/concurrent/CompletableFuture;)V

    goto :goto_8

    :cond_d
    move-object/from16 v18, v7

    :goto_7
    move/from16 v19, v3

    move/from16 v17, v4

    move-object v11, v5

    move-object v10, v6

    :goto_8
    add-int/lit8 v3, v19, 0x1

    move-wide/from16 v0, p0

    move-wide/from16 v8, p2

    move-object v6, v10

    move-object v5, v11

    move/from16 v4, v17

    move-object/from16 v7, v18

    move-object/from16 v10, p4

    move-object/from16 v2, p5

    move/from16 v11, p6

    goto/16 :goto_3

    :cond_e
    move-object v11, v5

    move-object v10, v6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0x927c0

    add-long/2addr v2, v0

    const-wide/16 v4, -0x1

    const/4 v6, -0x1

    :goto_9
    move-wide/from16 v14, p0

    move-wide/from16 v16, p2

    move-object/from16 v18, p4

    move/from16 v19, p6

    invoke-static/range {v14 .. v19}, Lapp/patches/downloader/DownloadSheetController;->isSelectAllTokenValid(JJLjava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    :cond_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sget-object v7, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    if-eqz v7, :cond_10

    invoke-virtual {v7}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v16

    move-object/from16 v14, p5

    move/from16 v15, p6

    move-wide/from16 v17, p0

    invoke-static/range {v14 .. v20}, Lapp/patches/downloader/DownloadSheetController;->countSelectAllDoneHelper(Lapp/patches/downloader/DownloadSheetController$SeasonSession;ILjava/util/List;JJ)I

    move-result v0

    goto :goto_a

    :cond_10
    move v0, v13

    :goto_a
    if-eq v0, v6, :cond_11

    move v6, v0

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    if-eqz v1, :cond_11

    new-instance v14, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;

    move-wide/from16 v15, p0

    move-wide/from16 v17, p2

    move/from16 v19, v0

    move/from16 v20, v13

    invoke-direct/range {v14 .. v20}, Lapp/patches/downloader/DownloadSheetController$SelectAllProgressRunnable;-><init>(JJII)V

    invoke-virtual {v1, v14}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_11
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_b
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v7

    if-ge v1, v7, :cond_13

    invoke-interface {v11, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v7, :cond_12

    iget-boolean v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Resolved:Z

    if-nez v8, :cond_12

    iget-object v7, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->inflight:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v7}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_12

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/CompletableFuture;

    goto :goto_c

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_13
    :goto_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    cmp-long v1, v7, v2

    if-ltz v1, :cond_14

    goto :goto_e

    :cond_14
    if-nez v0, :cond_17

    move-object/from16 v1, p5

    move/from16 v9, p6

    move-wide/from16 v14, p0

    invoke-static {v1, v9, v14, v15}, Lapp/patches/downloader/DownloadSheetController;->hasPendingResourceForRes(Lapp/patches/downloader/DownloadSheetController$SeasonSession;IJ)Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_e

    :cond_15
    const-wide/16 v16, 0x0

    cmp-long v1, v4, v16

    if-gez v1, :cond_16

    const-wide/16 v4, 0x2ee0

    add-long/2addr v4, v7

    goto :goto_d

    :cond_16
    cmp-long v1, v7, v4

    if-ltz v1, :cond_17

    goto :goto_e

    :cond_17
    :goto_d
    if-eqz v0, :cond_18

    :try_start_sa_wait
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0xb4

    invoke-virtual {v0, v7, v8, v1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_sa_wait
    .catchall {:try_start_sa_wait .. :try_end_sa_wait} :catch_sa_wait

    goto :goto_9

    :catch_sa_wait
    move-exception v0

    goto/16 :goto_9

    :cond_18
    const-wide/16 v0, 0x96

    :try_start_sa_sleep
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_sa_sleep
    .catchall {:try_start_sa_sleep .. :try_end_sa_sleep} :catch_sa_sleep

    goto/16 :goto_9

    :catch_sa_sleep
    move-exception v0

    goto/16 :goto_9

    :goto_e
    move-wide/from16 v14, p0

    move-wide/from16 v16, p2

    move-object/from16 v18, p4

    move/from16 v19, p6

    invoke-static/range {v14 .. v19}, Lapp/patches/downloader/DownloadSheetController;->isSelectAllTokenValid(JJLjava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_19

    return-void

    :cond_19
    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->MAIN:Landroid/os/Handler;

    if-eqz v0, :cond_1a

    new-instance v1, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;

    move-wide/from16 v2, p0

    move-wide/from16 v4, p2

    move-object/from16 v6, p4

    move/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lapp/patches/downloader/DownloadSheetController$SelectAllFinalizeRunnable;-><init>(JJLjava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1a
    return-void
.end method

.method private static countSelectAllDoneHelper(Lapp/patches/downloader/DownloadSheetController$SeasonSession;ILjava/util/List;JJ)I
    .locals 7

    sget-object v1, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {v1}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v1

    move-object v0, p0

    move v2, p1

    move-wide v3, p3

    move-wide v5, p5

    invoke-static/range {v0 .. v6}, Lapp/patches/downloader/DownloadSheetController;->countSelectAllDone(Lapp/patches/downloader/DownloadSheetController$SeasonSession;Ljava/util/List;IJJ)I

    move-result p0

    return p0
.end method

.method public static applySelectAllProgressUi(JJII)V
    .locals 8

    sget-object v6, Lapp/patches/downloader/DownloadSheetController;->activeSessionKey:Ljava/lang/String;

    sget v7, Lapp/patches/downloader/DownloadSheetController;->activeResolution:I

    move-wide v2, p0

    move-wide v4, p2

    invoke-static/range {v2 .. v7}, Lapp/patches/downloader/DownloadSheetController;->isSelectAllTokenValid(JJLjava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    sput p4, Lapp/patches/downloader/DownloadSheetController;->selectAllLoadedCount:I

    sput p5, Lapp/patches/downloader/DownloadSheetController;->selectAllTotalCount:I

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    return-void
.end method

.method public static finalizeSelectAllBatchUi(JJLjava/lang/String;I)V
    .locals 10

    invoke-static/range {p0 .. p5}, Lapp/patches/downloader/DownloadSheetController;->isSelectAllTokenValid(JJLjava/lang/String;I)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    sput-boolean p2, Lapp/patches/downloader/DownloadSheetController;->selectAllLoading:Z

    sput p2, Lapp/patches/downloader/DownloadSheetController;->selectAllLoadedCount:I

    sput p2, Lapp/patches/downloader/DownloadSheetController;->selectAllTotalCount:I

    sget-object p3, Lapp/patches/downloader/DownloadSheetController;->activeAdapter:Lcom/transsnet/downloader/adapter/g;

    sget-object v0, Lapp/patches/downloader/DownloadSheetController;->SESSIONS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;

    if-eqz p3, :cond_9

    if-nez p4, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->F1()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p3}, Lcom/transsnet/downloader/adapter/g;->getData()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, p2

    move v5, p2

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/baselib/db/download/DownloadBean;

    if-nez v6, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v6, p5}, Lcom/transsion/baselib/db/download/DownloadBean;->setResolution(I)V

    iget-object v7, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6}, Lcom/transsion/baselib/db/download/DownloadBean;->getEp()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    if-eqz v7, :cond_5

    iget-object v8, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/patches/downloader/DownloadSheetController$VariantData;

    if-eqz v8, :cond_4

    invoke-virtual {v8, v1, v2}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v9

    if-nez v9, :cond_4

    invoke-static {v6, v8, v7}, Lapp/patches/downloader/DownloadSheetController;->applyVariantToBean(Lcom/transsion/baselib/db/download/DownloadBean;Lapp/patches/downloader/DownloadSheetController$VariantData;Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)V

    invoke-virtual {v6}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v7

    if-nez v7, :cond_6

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    if-eqz v0, :cond_3b

    invoke-virtual {v0, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_3b
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    iget-object v8, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    iget v9, p4, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    invoke-static {v6, v8, v9, p5}, Lapp/patches/downloader/DownloadSheetController;->clearBeanLinkKeepingMeta(Lcom/transsion/baselib/db/download/DownloadBean;Ljava/lang/String;II)V

    const/4 p2, 0x0

    invoke-virtual {v6, p2}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    invoke-virtual {v6}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v6

    if-nez v6, :cond_6

    iget-boolean v6, v7, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->h5Succeeded:Z

    if-nez v6, :cond_6

    invoke-static {v7}, Lapp/patches/downloader/DownloadSheetController;->isConfirmedNoSources(Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;)Z

    move-result v6

    if-nez v6, :cond_6

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {v6, p2}, Lcom/transsion/baselib/db/download/DownloadBean;->setCheck(Z)V

    invoke-virtual {v6}, Lcom/transsion/baselib/db/download/DownloadBean;->isUnable()Z

    move-result v6

    if-nez v6, :cond_6

    add-int/lit8 v5, v5, 0x1

    :cond_6
    :goto_0_next
    goto :goto_0

    :cond_7
    sput v5, Lapp/patches/downloader/DownloadSheetController;->selectAllFailedCount:I

    if-lez v5, :cond_no_r

    const/4 p2, 0x1

    goto :goto_r_done

    :cond_no_r
    const/4 p2, 0x0

    :goto_r_done
    sput-boolean p2, Lapp/patches/downloader/DownloadSheetController;->selectAllAutoRetry:Z

    if-nez v4, :cond_no_e

    if-nez v5, :cond_no_e

    const/4 p2, 0x1

    goto :goto_e_done

    :cond_no_e
    const/4 p2, 0x0

    :goto_e_done
    sput-boolean p2, Lapp/patches/downloader/DownloadSheetController;->selectAllNoEligibleNotice:Z

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "selected="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " failed="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "SELECT_ALL_DONE"

    invoke-static {p3, p0, p1, p2}, Lapp/patches/downloader/DownloadDiagLog;->logSheetEvent(Ljava/lang/String;JLjava/lang/String;)V

    return-void

    :cond_9
    :goto_4
    invoke-static {}, Lapp/patches/downloader/DownloadSheetController;->recomputeSelectionTotals()V

    return-void
.end method
