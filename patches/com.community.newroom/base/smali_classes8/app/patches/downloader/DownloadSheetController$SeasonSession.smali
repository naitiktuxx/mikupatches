.class final Lapp/patches/downloader/DownloadSheetController$SeasonSession;
.super Ljava/lang/Object;
.source "DownloadSheetController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSheetController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SeasonSession"
.end annotation


# instance fields
.field volatile detailPath:Ljava/lang/String;

.field final epToIndex:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final episodeNumbers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final episodes:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;",
            ">;"
        }
    .end annotation
.end field

.field final key:Ljava/lang/String;

.field final languageKey:Ljava/lang/String;

.field volatile allVisibleReadyLogged:Z

.field volatile firstReadyLogged:Z

.field volatile lastApi:Lqy/a;

.field volatile metaInflightGen:J

.field final se:I

.field volatile sessionStartMs:J

.field final seasonInfoResolutions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field volatile subject:Lcom/transsion/moviedetailapi/bean/Subject;

.field final subjectId:Ljava/lang/String;

.field volatile vipInfo:Lcom/transsion/baselib/db/download/VipInfo;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Lcom/transsion/baselib/db/download/VipInfo;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/transsion/baselib/db/download/VipInfo;",
            ")V"
        }
    .end annotation

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->epToIndex:Ljava/util/Map;

    .line 276
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    .line 277
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->seasonInfoResolutions:Ljava/util/Set;

    .line 278
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->detailPath:Ljava/lang/String;

    .line 279
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->metaInflightGen:J

    .line 280
    iput-wide v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->sessionStartMs:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->firstReadyLogged:Z

    iput-boolean v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->allVisibleReadyLogged:Z

    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->lastApi:Lqy/a;

    .line 281
    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    .line 282
    iput-object v0, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subject:Lcom/transsion/moviedetailapi/bean/Subject;

    .line 285
    iput-object p1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->key:Ljava/lang/String;

    .line 286
    iput-object p2, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->subjectId:Ljava/lang/String;

    .line 287
    iput p3, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->se:I

    .line 288
    iput-object p4, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->languageKey:Ljava/lang/String;

    .line 289
    iput-object p5, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodeNumbers:Ljava/util/List;

    .line 290
    iput-object p6, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->vipInfo:Lcom/transsion/baselib/db/download/VipInfo;

    .line 291
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_0

    .line 292
    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 293
    iget-object p3, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->epToIndex:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-interface {p3, p4, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-object p3, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    new-instance p6, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    invoke-direct {p6, p2}, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;-><init>(I)V

    invoke-virtual {p3, p4, p6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 296
    :cond_0
    return-void
.end method


# virtual methods
.method computeLiveAvailableResolutions(J)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 299
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 300
    iget-object v1, p0, Lapp/patches/downloader/DownloadSheetController$SeasonSession;->episodes:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;

    .line 301
    if-nez v2, :cond_0

    goto :goto_0

    .line 302
    :cond_0
    iget-object v2, v2, Lapp/patches/downloader/DownloadSheetController$EpisodeEntry;->variants:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 303
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/patches/downloader/DownloadSheetController$VariantData;

    .line 304
    if-eqz v3, :cond_1

    invoke-virtual {v3, p1, p2}, Lapp/patches/downloader/DownloadSheetController$VariantData;->isExpired(J)Z

    move-result v4

    if-nez v4, :cond_1

    iget v4, v3, Lapp/patches/downloader/DownloadSheetController$VariantData;->resolution:I

    if-lez v4, :cond_1

    .line 305
    iget v3, v3, Lapp/patches/downloader/DownloadSheetController$VariantData;->resolution:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 307
    :cond_1
    goto :goto_1

    .line 308
    :cond_2
    goto :goto_0

    .line 309
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method
