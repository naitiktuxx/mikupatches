.class public final Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;
.super Ljava/lang/Object;
.source "PlaybackStartupOptimizer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;
    }
.end annotation


# static fields
.field private static final ALT_REFERER:Ljava/lang/String; = "https://h5.aoneroom.com/"

.field private static final CACHE_TTL_MS:J = 0xea60L

.field private static final CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry<",
            "Lorg/json/JSONArray;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final CAPTION_WAIT_MS:J = 0x4b0L

.field private static final DEFAULT_REFERER:Ljava/lang/String; = "https://123movienow.cc/"

.field private static final DETAIL_INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final HOST_REFERER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_CACHE_ENTRIES:I = 0x18

.field private static final MOVIE_SUBJECTS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final NONE_REFERER:Ljava/lang/String; = "NONE"

.field private static final PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry<",
            "Lorg/json/JSONObject;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "MikuPlayOpt"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 35
    new-instance v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$1;

    invoke-direct {v0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$1;-><init>()V

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 45
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->DETAIL_INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    .line 46
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 47
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 48
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->MOVIE_SUBJECTS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 49
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->HOST_REFERER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->buildReferer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 20
    invoke-static/range {p0 .. p5}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->fetchPlayInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->captionKey(Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 20
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic access$500(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 0

    .line 20
    invoke-static {p0, p1, p2, p3, p4}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->fetchCaptionsInternal(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method private static buildReferer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://h5.aoneroom.com/spa/videoPlayPage/movies/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "?id="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&type=/movie/detail"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static captionKey(Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;
    .locals 2

    .line 81
    nop

    .line 82
    const-string v0, ""

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 83
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 84
    if-eqz p1, :cond_0

    .line 85
    const-string v1, "id"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 88
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static extractHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 324
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 326
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 327
    if-eqz p0, :cond_1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    .line 328
    :catchall_0
    move-exception p0

    .line 329
    return-object v0
.end method

.method private static fetchCaptionsInternal(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 7

    .line 230
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->trimIfNeeded(Ljava/util/concurrent/ConcurrentHashMap;)V

    .line 231
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 232
    sget-object v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 233
    const-wide/16 v3, 0x0

    if-eqz v2, :cond_0

    iget-wide v5, v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long v5, v5, v3

    if-lez v5, :cond_0

    iget-wide v5, v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long/2addr v0, v5

    const-wide/32 v5, 0xea60

    cmp-long v0, v0, v5

    if-gez v0, :cond_0

    iget-object v0, v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 234
    iget-object p0, v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast p0, Lorg/json/JSONArray;

    return-object p0

    .line 236
    :cond_0
    new-instance v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;-><init>(Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$1;)V

    .line 237
    sget-object v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p4, v0}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 238
    if-eqz v1, :cond_3

    .line 239
    iget-wide p0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long p0, p0, v3

    if-nez p0, :cond_1

    .line 240
    :try_start_0
    iget-object p0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p2, 0x4b0

    invoke-virtual {p0, p2, p3, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 242
    :cond_1
    :goto_0
    iget-object p0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz p0, :cond_2

    iget-object p0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast p0, Lorg/json/JSONArray;

    goto :goto_1

    :cond_2
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    :goto_1
    return-object p0

    .line 245
    :cond_3
    :try_start_1
    invoke-static {p0, p1, p2, p3}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchCaptionsForStreams(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 246
    if-nez p0, :cond_4

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 247
    :cond_4
    iput-object p0, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    .line 248
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 249
    nop

    .line 254
    iget-object p1, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 249
    return-object p0

    .line 250
    :catchall_0
    move-exception p0

    .line 251
    :try_start_2
    sget-object p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p4, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 252
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 254
    iget-object p1, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 252
    return-object p0

    .line 254
    :catchall_1
    move-exception p0

    iget-object p1, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 255
    throw p0
.end method

.method private static fetchPlayInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 11

    .line 194
    move-object/from16 v1, p5

    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->trimIfNeeded(Ljava/util/concurrent/ConcurrentHashMap;)V

    .line 195
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 196
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 197
    const-wide/32 v4, 0xea60

    const-wide/16 v6, 0x0

    if-eqz v0, :cond_0

    iget-wide v8, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long v8, v8, v6

    if-lez v8, :cond_0

    iget-wide v8, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long v8, v2, v8

    cmp-long v8, v8, v4

    if-gez v8, :cond_0

    iget-object v8, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v8, :cond_0

    .line 198
    iget-object p0, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast p0, Lorg/json/JSONObject;

    return-object p0

    .line 200
    :cond_0
    new-instance v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;-><init>(Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$1;)V

    .line 201
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v8}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 202
    if-eqz v10, :cond_3

    .line 203
    iget-wide v8, v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long v0, v8, v6

    if-nez v0, :cond_1

    .line 204
    :try_start_0
    iget-object v0, v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1770

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 205
    :goto_0
    iget-object v0, v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v0, :cond_2

    iget-object p0, v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast p0, Lorg/json/JSONObject;

    return-object p0

    .line 206
    :cond_1
    iget-wide v6, v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    iget-object v0, v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v0, :cond_2

    .line 207
    iget-object p0, v10, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast p0, Lorg/json/JSONObject;

    return-object p0

    .line 209
    :cond_2
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v10}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 210
    invoke-static/range {p0 .. p4}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataWithFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 213
    :cond_3
    :try_start_1
    invoke-static/range {p0 .. p4}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataWithFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 214
    iput-object p0, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    .line 215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    .line 216
    if-nez p0, :cond_4

    .line 217
    sget-object p1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v1, v8}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 219
    :cond_4
    nop

    .line 224
    iget-object p1, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 219
    return-object p0

    .line 220
    :catchall_0
    move-exception v0

    .line 221
    :try_start_2
    sget-object p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v1, v8}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 222
    nop

    .line 224
    iget-object p0, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 222
    return-object v9

    .line 224
    :catchall_1
    move-exception v0

    move-object p0, v0

    iget-object p1, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 225
    throw p0
.end method

.method public static getFallbackReferer1(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 345
    const-string v0, "https://h5.aoneroom.com/"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "https://123movienow.cc/"

    return-object p0

    .line 346
    :cond_0
    return-object v0
.end method

.method public static getOrFetchCaptions(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 19

    .line 275
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 276
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-static {v5, v4}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->captionKey(Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v9

    .line 277
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 278
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 279
    const-string v10, "MikuPlayOpt"

    const-wide/16 v13, 0x0

    if-eqz v0, :cond_0

    const-wide/32 v15, 0xea60

    iget-wide v11, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long v3, v11, v13

    if-lez v3, :cond_1

    iget-wide v11, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long v11, v6, v11

    cmp-long v3, v11, v15

    if-gez v3, :cond_1

    iget-object v3, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v3, :cond_1

    .line 280
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "captions HIT key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " waitMs=0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v0, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONArray;

    return-object v0

    .line 279
    :cond_0
    const-wide/32 v15, 0xea60

    .line 284
    :cond_1
    if-eqz v0, :cond_2

    iget-wide v11, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long v3, v11, v13

    if-nez v3, :cond_2

    .line 285
    const-string v3, "JOIN"

    move-object v8, v0

    move-wide/from16 v17, v13

    goto :goto_0

    .line 287
    :cond_2
    nop

    .line 288
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->trimIfNeeded(Ljava/util/concurrent/ConcurrentHashMap;)V

    .line 289
    new-instance v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    const/4 v0, 0x0

    invoke-direct {v8, v0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;-><init>(Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$1;)V

    .line 290
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v9, v8}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 291
    const-string v11, "BOUNDED"

    if-eqz v0, :cond_4

    move-wide/from16 v17, v13

    iget-wide v13, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long v3, v13, v17

    if-eqz v3, :cond_3

    iget-wide v12, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long/2addr v6, v12

    cmp-long v3, v6, v15

    if-gez v3, :cond_5

    .line 292
    :cond_3
    move-object v8, v0

    move-object v3, v11

    goto :goto_0

    .line 291
    :cond_4
    move-wide/from16 v17, v13

    .line 294
    :cond_5
    if-eqz v0, :cond_6

    .line 295
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->CAPTION_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v9, v8}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    :cond_6
    nop

    .line 298
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    invoke-direct/range {v3 .. v9}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;-><init>(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    move-object v3, v11

    .line 315
    :goto_0
    iget-wide v4, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    cmp-long v0, v4, v17

    if-nez v0, :cond_7

    .line 316
    :try_start_0
    iget-object v0, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x4b0

    invoke-virtual {v0, v5, v6, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 318
    :cond_7
    :goto_1
    iget-object v0, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v0, :cond_8

    iget-object v0, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONArray;

    goto :goto_2

    :cond_8
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 319
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "captions "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " key="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " waitMs="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " count="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    return-object v0
.end method

.method public static getOrFetchPlayData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 16

    .line 260
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 261
    move-object/from16 v2, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-static {v2, v4, v5}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->playKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 262
    sget-object v3, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 263
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 264
    const-string v11, "MikuPlayOpt"

    if-eqz v8, :cond_0

    iget-wide v12, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    const-wide/16 v14, 0x0

    cmp-long v3, v12, v14

    if-lez v3, :cond_0

    iget-wide v12, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long/2addr v9, v12

    const-wide/32 v12, 0xea60

    cmp-long v3, v9, v12

    if-gez v3, :cond_0

    iget-object v3, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v3, :cond_0

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "playData HIT key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " waitMs=0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    iget-object v0, v8, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    return-object v0

    .line 268
    :cond_0
    move-object/from16 v3, p1

    move-object/from16 v6, p4

    invoke-static/range {v2 .. v7}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->fetchPlayInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 269
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "playData "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v8, :cond_1

    const-string v4, "JOIN"

    goto :goto_0

    :cond_1
    const-string v4, "MISS"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " key="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " waitMs="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    return-object v2
.end method

.method public static getPreferredReferer(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 334
    invoke-static {p0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 335
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 336
    sget-object v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->HOST_REFERER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 337
    if-eqz p0, :cond_1

    .line 338
    const-string v0, "NONE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0

    .line 341
    :cond_1
    const-string p0, "https://123movienow.cc/"

    return-object p0
.end method

.method private static nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 54
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method public static onRequest(Lokhttp3/Request;)V
    .locals 11

    .line 113
    const-string v0, "1"

    const-string v1, "0"

    if-nez p0, :cond_0

    return-void

    .line 115
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object p0

    .line 116
    if-nez p0, :cond_1

    return-void

    .line 117
    :cond_1
    invoke-virtual {p0}, Lokhttp3/HttpUrl;->encodedPath()Ljava/lang/String;

    move-result-object v2

    .line 118
    if-nez v2, :cond_2

    return-void

    .line 120
    :cond_2
    const-string v3, "/wefeed-mobile-bff/subject-api/season-info"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 121
    const-string v4, "/wefeed-mobile-bff/subject-api/resource"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 122
    const-string v5, "/wefeed-mobile-bff/subject-api/play-info"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "/wefeed-mobile-bff/subject-api/play-info/v2"

    .line 123
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v2, 0x1

    .line 124
    :goto_1
    if-nez v3, :cond_5

    if-nez v4, :cond_5

    if-nez v2, :cond_5

    return-void

    .line 126
    :cond_5
    const-string v3, "subjectId"

    invoke-virtual {p0, v3}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 127
    if-eqz v3, :cond_10

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_6

    goto/16 :goto_3

    .line 129
    :cond_6
    nop

    .line 130
    nop

    .line 131
    const-string v5, "se"

    const/4 v6, 0x0

    if-eqz v2, :cond_8

    .line 132
    :try_start_1
    invoke-virtual {p0, v5}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 133
    const-string v2, "ep"

    invoke-virtual {p0, v2}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 134
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 135
    sget-object v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->MOVIE_SUBJECTS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x40

    if-le v1, v2, :cond_7

    sget-object v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->MOVIE_SUBJECTS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 136
    :cond_7
    sget-object v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->MOVIE_SUBJECTS:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 138
    :cond_8
    if-eqz v4, :cond_b

    .line 139
    invoke-virtual {p0, v5}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 140
    const-string v2, "epFrom"

    invoke-virtual {p0, v2}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 141
    const-string v4, "epTo"

    invoke-virtual {p0, v4}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 142
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    if-eqz p0, :cond_9

    .line 143
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 145
    :cond_9
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    sget-object p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->MOVIE_SUBJECTS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    .line 146
    :cond_a
    nop

    .line 147
    move-object v0, v1

    move-object p0, v2

    goto :goto_2

    .line 152
    :cond_b
    move-object p0, v6

    move-object v0, p0

    :cond_c
    :goto_2
    nop

    .line 153
    nop

    .line 154
    if-eqz v0, :cond_d

    if-eqz p0, :cond_d

    invoke-static {v3, v0, p0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->playKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 156
    :cond_d
    if-eqz v6, :cond_f

    .line 157
    sget-object v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->PLAY_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 158
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 159
    if-eqz v1, :cond_f

    iget-wide v7, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    const-wide/16 v9, 0x0

    cmp-long v2, v7, v9

    if-eqz v2, :cond_e

    iget-wide v1, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long/2addr v4, v1

    const-wide/32 v1, 0xea60

    cmp-long v1, v4, v1

    if-gez v1, :cond_f

    .line 160
    :cond_e
    return-void

    .line 164
    :cond_f
    sget-object v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;

    invoke-direct {v2, v3, v6, v0, p0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    .line 127
    :cond_10
    :goto_3
    return-void

    .line 189
    :catchall_0
    move-exception p0

    :goto_4
    nop

    .line 190
    return-void
.end method

.method private static playKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "0"

    invoke-static {p1, v1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2, v1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static recordProxyResult(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V
    .locals 4

    .line 350
    invoke-static {p0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 351
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "NONE"

    if-nez v0, :cond_2

    const/16 v0, 0xc8

    if-lt p2, v0, :cond_2

    const/16 v0, 0x12c

    if-ge p2, v0, :cond_2

    .line 352
    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 353
    :goto_0
    sget-object v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->HOST_REFERER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    const/16 v3, 0x40

    if-le v2, v3, :cond_1

    sget-object v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->HOST_REFERER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 354
    :cond_1
    sget-object v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->HOST_REFERER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "host="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " code="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " ttfbMs="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " ref="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 358
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move-object p1, v1

    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " range="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 359
    if-eqz p5, :cond_4

    goto :goto_2

    :cond_4
    const-string p5, "-"

    :goto_2
    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 356
    const-string p1, "MikuProxyDiag"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    return-void
.end method

.method public static resolveDetailPathDedup(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 92
    new-instance v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;-><init>(Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$1;)V

    .line 93
    sget-object v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->DETAIL_INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 94
    if-eqz v1, :cond_1

    .line 95
    :try_start_0
    iget-object v0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1388

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 96
    :goto_0
    iget-object v0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 97
    iget-object p0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 99
    :cond_0
    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->getDetailPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->getDetailPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 103
    iput-object v1, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 105
    nop

    .line 107
    iget-object v2, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 108
    sget-object v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->DETAIL_INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 105
    return-object v1

    .line 107
    :catchall_0
    move-exception v1

    iget-object v2, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 108
    sget-object v2, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->DETAIL_INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 109
    throw v1
.end method

.method private static trimIfNeeded(Ljava/util/concurrent/ConcurrentHashMap;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry<",
            "TT;>;>;)V"
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    const/16 v1, 0x18

    if-gt v0, v1, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 69
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 70
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    iget-wide v5, v5, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    .line 71
    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-lez v7, :cond_1

    sub-long v5, v2, v5

    const-wide/32 v7, 0xea60

    cmp-long v5, v5, v7

    if-lez v5, :cond_1

    .line 72
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 74
    :cond_1
    goto :goto_0

    .line 75
    :cond_2
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    if-le v0, v1, :cond_3

    .line 76
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 78
    :cond_3
    return-void
.end method
