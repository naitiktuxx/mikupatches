.class public final Lcom/mymovie/playbackfix/H5StreamResolver;
.super Ljava/lang/Object;
.source "H5StreamResolver.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final API_CLIENT:Lokhttp3/OkHttpClient;

.field public static final DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DUB_HINT_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final H5_API_BASE:Ljava/lang/String; = "https://h5-api.aoneroom.com"

.field private static final H5_BASE:Ljava/lang/String; = "https://h5.aoneroom.com"

.field private static final PROXY_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final STREAM_CLIENT:Lokhttp3/OkHttpClient;

.field private static final SUBJECT_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

.field private static volatile lastHomeIndexAt:J

.field private static volatile proxyPort:I

.field private static volatile proxySocket:Ljava/net/ServerSocket;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 33
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 34
    const-wide/16 v2, 0xc

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 35
    const-wide/16 v2, 0x19

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 36
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v2, Lokhttp3/Dispatcher;

    invoke-direct {v2}, Lokhttp3/Dispatcher;-><init>()V

    const/16 v3, 0x40

    invoke-virtual {v2, v3}, Lokhttp3/Dispatcher;->setMaxRequests(I)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lokhttp3/Dispatcher;->setMaxRequestsPerHost(I)V

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->dispatcher(Lokhttp3/Dispatcher;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v2, Lokhttp3/ConnectionPool;

    const/16 v3, 0x10

    const-wide/16 v4, 0x5

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-direct {v2, v3, v4, v5, v1}, Lokhttp3/ConnectionPool;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->connectionPool(Lokhttp3/ConnectionPool;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->API_CLIENT:Lokhttp3/OkHttpClient;

    .line 39
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 40
    const-wide/16 v3, 0x14

    invoke-virtual {v0, v3, v4, v2}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 41
    const-wide/16 v3, 0x3c

    invoke-virtual {v0, v3, v4, v2}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1e

    invoke-virtual {v0, v3, v4, v2}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 42
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v2, Lokhttp3/Dispatcher;

    invoke-direct {v2}, Lokhttp3/Dispatcher;-><init>()V

    const/16 v3, 0x40

    invoke-virtual {v2, v3}, Lokhttp3/Dispatcher;->setMaxRequests(I)V

    const/16 v3, 0x18

    invoke-virtual {v2, v3}, Lokhttp3/Dispatcher;->setMaxRequestsPerHost(I)V

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->dispatcher(Lokhttp3/Dispatcher;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v2, Lokhttp3/ConnectionPool;

    const/16 v3, 0x20

    const-wide/16 v4, 0x5

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-direct {v2, v3, v4, v5, v1}, Lokhttp3/ConnectionPool;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->connectionPool(Lokhttp3/ConnectionPool;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->STREAM_CLIENT:Lokhttp3/OkHttpClient;

    .line 45
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 46
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->SUBJECT_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DUB_HINT_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 47
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->PROXY_POOL:Ljava/util/concurrent/ExecutorService;

    .line 50
    const/4 v0, -0x1

    sput v0, Lcom/mymovie/playbackfix/H5StreamResolver;->proxyPort:I

    .line 51
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mymovie/playbackfix/H5StreamResolver;->lastHomeIndexAt:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    return-void
.end method

.method private static buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;
    .locals 3

    .line 933
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 934
    const-string v1, "code"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 935
    const-string v1, "message"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 936
    const-string p1, "data"

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 937
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 940
    goto :goto_0

    .line 938
    :catchall_0
    move-exception p1

    .line 939
    const-string p1, "{\"code\":-1,\"message\":\"Stream unavailable\",\"data\":null}"

    .line 941
    :goto_0
    const-string v0, "application/json; charset=utf-8"

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v1

    invoke-static {v1, p1}, Lokhttp3/ResponseBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/ResponseBody;

    move-result-object p1

    .line 942
    invoke-virtual {p0}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v1

    .line 943
    const/16 v2, 0x1f7

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->code(I)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 944
    const-string v2, "Service Unavailable"

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->message(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 945
    const-string v2, "Content-Encoding"

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 946
    const-string v2, "Content-Length"

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 947
    const-string v2, "Content-Type"

    invoke-virtual {v1, v2, v0}, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 948
    invoke-virtual {v0, p1}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object p1

    .line 949
    invoke-virtual {p0}, Lokhttp3/Response;->close()V

    .line 950
    invoke-virtual {p1}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p0

    return-object p0
.end method

.method private static buildJsonResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;
    .locals 3

    .line 954
    const-string v0, "application/json; charset=utf-8"

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v1

    invoke-static {v1, p1}, Lokhttp3/ResponseBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/ResponseBody;

    move-result-object p1

    .line 955
    invoke-virtual {p0}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v1

    .line 956
    const/16 v2, 0xc8

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->code(I)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 957
    const-string v2, "ok"

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->message(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 958
    const-string v2, "Content-Encoding"

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 959
    const-string v2, "Content-Length"

    invoke-virtual {v1, v2}, Lokhttp3/Response$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v1

    .line 960
    const-string v2, "Content-Type"

    invoke-virtual {v1, v2, v0}, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 961
    invoke-virtual {v0, p1}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object p1

    .line 962
    invoke-virtual {p0}, Lokhttp3/Response;->close()V

    .line 963
    invoke-virtual {p1}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p0

    return-object p0
.end method

.method private static buildSynthesizedDownloadItem(Lorg/json/JSONObject;Ljava/lang/String;IILorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 486
    const-string v0, ""

    const-string v1, "url"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 487
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 488
    const/4 p0, 0x0

    return-object p0

    .line 490
    :cond_0
    const-string v2, "id"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, v2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 491
    const/16 v2, 0x1e0

    const-string v3, "resolution"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 492
    const-string v4, "size"

    invoke-static {p0, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v5

    .line 493
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p3, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 495
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 496
    const-string v7, "resourceId"

    invoke-virtual {v0, v7, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 497
    const-string p3, "resourceLink"

    invoke-virtual {v0, p3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 498
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 499
    const-string p3, "sourceUrl"

    invoke-virtual {v0, p3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 500
    const-string p0, "linkType"

    const/4 p3, 0x1

    invoke-virtual {v0, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 501
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 502
    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 503
    const-string p0, "duration"

    const-wide/16 v3, 0x5dc

    invoke-virtual {v0, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 504
    const/4 p0, 0x0

    invoke-static {p1, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseIntSafe(Ljava/lang/String;I)I

    move-result p0

    const-string p1, "se"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 505
    const-string p0, "ep"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 506
    const-string p0, "P"

    new-instance p1, Ljava/lang/StringBuilder;

    if-lez p2, :cond_1

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Episode "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "P)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "title"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 507
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "name"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 508
    if-eqz p4, :cond_2

    .line 509
    const-string p0, "extCaptions"

    invoke-virtual {v0, p0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 511
    :cond_2
    return-object v0
.end method

.method private static convertH5Captions(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 13

    .line 793
    const-string v0, "delay"

    const-string v1, "size"

    const-string v2, "url"

    const-string v3, "lanName"

    const-string v4, "lan"

    const-string v5, "id"

    const-string v6, ""

    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 794
    if-nez p0, :cond_0

    .line 795
    return-object v7

    .line 797
    :cond_0
    const/4 v8, 0x0

    move v9, v8

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_2

    .line 798
    invoke-virtual {p0, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 799
    if-nez v10, :cond_1

    goto :goto_1

    .line 801
    :cond_1
    :try_start_0
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 802
    invoke-virtual {v10, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 803
    invoke-virtual {v10, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 804
    invoke-virtual {v10, v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 805
    invoke-virtual {v10, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v2, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 806
    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 807
    invoke-virtual {v10, v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-virtual {v11, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 808
    invoke-virtual {v7, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 810
    goto :goto_1

    .line 809
    :catchall_0
    move-exception v10

    .line 797
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 812
    :cond_2
    return-object v7
.end method

.method public static declared-synchronized ensureProxyStarted()I
    .locals 6

    const-class v0, Lcom/mymovie/playbackfix/H5StreamResolver;

    monitor-enter v0

    .line 69
    :try_start_0
    sget v1, Lcom/mymovie/playbackfix/H5StreamResolver;->proxyPort:I

    if-lez v1, :cond_0

    sget-object v1, Lcom/mymovie/playbackfix/H5StreamResolver;->proxySocket:Ljava/net/ServerSocket;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/mymovie/playbackfix/H5StreamResolver;->proxySocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    .line 70
    sget v1, Lcom/mymovie/playbackfix/H5StreamResolver;->proxyPort:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    return v1

    .line 73
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    const-string v2, "127.0.0.1"

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/16 v3, 0x494d

    const/16 v4, 0x4957

    :goto_bind_try
    if-gt v3, v4, :cond_bind_fallback
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_bind
    new-instance v5, Ljava/net/ServerSocket;

    const/16 v1, 0x40

    invoke-direct {v5, v3, v1, v2}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V
    :try_end_bind
    .catch Ljava/io/IOException; {:try_start_bind .. :try_end_bind} :catch_bind_next
    .catchall {:try_start_bind .. :try_end_bind} :catchall_0

    move-object v1, v5

    goto :goto_bind_ok

    :catch_bind_next
    const/4 v1, 0x0

    add-int/lit8 v3, v3, 0x1

    goto :goto_bind_try

    :cond_bind_fallback
    :try_start_2
    new-instance v1, Ljava/net/ServerSocket;

    const/4 v3, 0x0

    const/16 v4, 0x40

    invoke-direct {v1, v3, v4, v2}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    :goto_bind_ok
    sput-object v1, Lcom/mymovie/playbackfix/H5StreamResolver;->proxySocket:Ljava/net/ServerSocket;

    .line 75
    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    sput v1, Lcom/mymovie/playbackfix/H5StreamResolver;->proxyPort:I

    .line 76
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mymovie/playbackfix/H5StreamResolver;

    invoke-direct {v2}, Lcom/mymovie/playbackfix/H5StreamResolver;-><init>()V

    const-string v3, "MikuH5Proxy"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 77
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 78
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 80
    goto :goto_0

    .line 79
    :catchall_0
    move-exception v1

    .line 81
    :goto_0
    :try_start_3
    sget v1, Lcom/mymovie/playbackfix/H5StreamResolver;->proxyPort:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v0

    return v1

    .line 68
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static ensureResolutionMetadata(Lorg/json/JSONObject;Lorg/json/JSONArray;I)V
    .locals 10

    .line 550
    const-string v0, "collectionResolutions"

    :try_start_0
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 551
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_8

    .line 552
    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 553
    nop

    .line 554
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v5, 0x1e0

    const-string v6, "resolution"

    if-ge v3, v4, :cond_5

    .line 555
    :try_start_1
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 556
    if-nez v4, :cond_1

    goto :goto_1

    .line 557
    :cond_1
    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 558
    if-gtz v7, :cond_2

    goto :goto_1

    .line 559
    :cond_2
    const-string v8, "size"

    invoke-static {v4, v8}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v8

    .line 560
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 561
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 562
    const-string v6, "averageSize"

    invoke-virtual {v4, v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 563
    const-string v6, "requireMemberType"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 564
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 565
    if-lez p2, :cond_3

    if-ne v7, v5, :cond_4

    .line 566
    :cond_3
    move p2, v7

    .line 554
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 569
    :cond_5
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_8

    .line 570
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 571
    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-gtz p1, :cond_8

    .line 572
    :cond_6
    if-lez p2, :cond_7

    goto :goto_2

    :cond_7
    move p2, v5

    :goto_2
    invoke-virtual {p0, v6, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 577
    :cond_8
    goto :goto_3

    .line 576
    :catchall_0
    move-exception p0

    .line 578
    :goto_3
    return-void
.end method

.method private static extractItemUrl(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    .line 515
    const-string v0, "resourceLink"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 516
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 517
    return-object v0

    .line 519
    :cond_0
    const-string v0, "url"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 520
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 521
    return-object v0

    .line 523
    :cond_1
    const-string v0, "sourceUrl"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fetchCaptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 817
    const-string v0, "UTF-8"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://h5.aoneroom.com/wefeed-h5-bff/web/subject/caption?format="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 818
    invoke-static {p3, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "&id="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 819
    invoke-static {p2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "&subjectId="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 820
    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "&detail_path="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 821
    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 822
    const/4 v0, 0x1

    invoke-static {p0, p4, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5JsonWithRetry(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 823
    if-nez p0, :cond_0

    .line 824
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0

    .line 826
    :cond_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 827
    const-string p0, "data"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 828
    if-nez p0, :cond_1

    .line 829
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0

    .line 831
    :cond_1
    const-string p1, "captions"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->convertH5Captions(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 832
    :catchall_0
    move-exception p0

    .line 833
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static fetchH5DownloadBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 728
    invoke-static {p0, p1, p2, p3}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5DownloadBundleOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 729
    if-eqz v0, :cond_0

    .line 730
    return-object v0

    .line 732
    :cond_0
    const-string v0, "0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "1"

    if-eqz v1, :cond_1

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 733
    invoke-static {p0, p1, v2, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5DownloadBundleOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 735
    :cond_1
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 736
    :cond_2
    invoke-static {p0, p1, v0, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5DownloadBundleOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 738
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fetchH5DownloadBundleOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 10

    .line 743
    const-string v0, "id"

    const-string v1, "url"

    const-string v2, "size"

    const-string v3, "UTF-8"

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

    .line 744
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "https://h5.aoneroom.com/wefeed-h5-bff/web/subject/download?subjectId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 745
    invoke-static {p0, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "&se="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 746
    invoke-static {p2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "&ep="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 747
    invoke-static {p3, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "&detail_path="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 748
    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 749
    const/4 v5, 0x3

    invoke-static {v3, v4, v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5JsonWithRetry(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 750
    const-string v5, "downloads"

    if-eqz v3, :cond_0

    :try_start_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    .line 751
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 752
    const-string v3, "data"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 753
    if-eqz v3, :cond_0

    .line 754
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 755
    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_0

    .line 756
    return-object v3

    .line 761
    :cond_0
    invoke-static {p0, p1, p2, p3, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 762
    if-eqz p0, :cond_4

    .line 763
    const-string p1, "streams"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 764
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_4

    .line 765
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 766
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p3

    if-ge p2, p3, :cond_3

    .line 767
    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p3

    .line 768
    if-nez p3, :cond_1

    goto :goto_1

    .line 769
    :cond_1
    const-string v3, ""

    invoke-virtual {p3, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 770
    const-string v4, "duration"

    invoke-static {p3, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {p3, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v3, v6, v7, v8, v9}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 771
    goto :goto_1

    .line 773
    :cond_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 774
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p3, v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 775
    invoke-virtual {v4, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 776
    const-string v3, "resolution"

    const-string v6, "resolutions"

    const-string v7, "480"

    invoke-virtual {p3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x1e0

    invoke-static {v6, v7}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseIntSafe(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v4, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 777
    const-string v3, "0"

    invoke-virtual {p3, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v4, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 778
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 766
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 780
    :cond_3
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lez p0, :cond_4

    .line 781
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 782
    invoke-virtual {p0, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 783
    return-object p0

    .line 788
    :cond_4
    goto :goto_2

    .line 787
    :catchall_0
    move-exception p0

    .line 789
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fetchH5Json(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 856
    nop

    .line 858
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 859
    invoke-virtual {v1, p0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    .line 860
    invoke-virtual {p0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string v1, "Accept"

    const-string v2, "application/json"

    .line 861
    invoke-virtual {p0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string v1, "Referer"

    .line 862
    invoke-virtual {p0, v1, p1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    const-string p1, "X-No-High-Risk-Restrict"

    const-string v1, "1"

    .line 863
    invoke-virtual {p0, p1, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p0

    .line 864
    invoke-virtual {p0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    .line 865
    sget-object p1, Lcom/mymovie/playbackfix/H5StreamResolver;->API_CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {p1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 866
    :try_start_1
    invoke-virtual {p0}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 867
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    .line 868
    if-eqz p1, :cond_1

    .line 869
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 877
    if-eqz p0, :cond_0

    .line 879
    :try_start_2
    invoke-virtual {p0}, Lokhttp3/Response;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 881
    goto :goto_0

    .line 880
    :catchall_0
    move-exception p0

    .line 869
    :cond_0
    :goto_0
    return-object p1

    .line 872
    :cond_1
    :try_start_3
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result p1

    const/16 v1, 0x194

    if-eq p1, v1, :cond_3

    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/16 v1, 0x190

    if-ne p1, v1, :cond_2

    goto :goto_1

    .line 877
    :cond_2
    if-eqz p0, :cond_5

    .line 879
    :try_start_4
    invoke-virtual {p0}, Lokhttp3/Response;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    .line 873
    :cond_3
    :goto_1
    :try_start_5
    const-string p1, ""
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 877
    if-eqz p0, :cond_4

    .line 879
    :try_start_6
    invoke-virtual {p0}, Lokhttp3/Response;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 881
    goto :goto_2

    .line 880
    :catchall_1
    move-exception p0

    .line 873
    :cond_4
    :goto_2
    return-object p1

    .line 875
    :catchall_2
    move-exception p1

    goto :goto_3

    :catchall_3
    move-exception p0

    move-object p0, v0

    .line 877
    :goto_3
    if-eqz p0, :cond_5

    .line 879
    :try_start_7
    invoke-virtual {p0}, Lokhttp3/Response;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 881
    :goto_4
    goto :goto_5

    .line 880
    :catchall_4
    move-exception p0

    goto :goto_4

    .line 884
    :cond_5
    :goto_5
    return-object v0
.end method

.method private static fetchH5JsonWithRetry(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 6

    .line 838
    const/4 v0, 0x1

    :goto_0
    const/4 v1, 0x0

    if-gt v0, p2, :cond_3

    .line 839
    invoke-static {p0, p1}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5Json(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 840
    if-eqz v2, :cond_1

    .line 841
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_1

    :cond_0
    move-object v1, v2

    :goto_1
    return-object v1

    .line 843
    :cond_1
    if-ge v0, p2, :cond_2

    .line 845
    const-wide/16 v2, 0x64

    int-to-long v4, v0

    mul-long/2addr v4, v2

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 849
    goto :goto_2

    .line 846
    :catch_0
    move-exception p0

    .line 847
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 848
    goto :goto_3

    .line 838
    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 852
    :cond_3
    :goto_3
    return-object v1
.end method

.method public static fetchH5PlayDataOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 706
    const-string v0, "UTF-8"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://h5.aoneroom.com/wefeed-h5-bff/web/subject/play?subjectId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 707
    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "&se="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 708
    invoke-static {p2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "&ep="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 709
    invoke-static {p3, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "&detail_path="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 710
    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 711
    const/4 p1, 0x2

    invoke-static {p0, p4, p1}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5JsonWithRetry(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 712
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 713
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 714
    const-string p0, "data"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 715
    if-eqz p0, :cond_0

    .line 716
    const-string p1, "streams"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 717
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p1, :cond_0

    .line 718
    return-object p0

    .line 723
    :cond_0
    goto :goto_0

    .line 722
    :catchall_0
    move-exception p0

    .line 724
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static fetchH5PlayDataWithFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 691
    invoke-static {p0, p1, p2, p3, p4}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 692
    if-eqz v0, :cond_0

    .line 693
    return-object v0

    .line 695
    :cond_0
    const-string v0, "0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "1"

    if-eqz v1, :cond_1

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 696
    invoke-static {p0, p1, v2, v2, p4}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 698
    :cond_1
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 699
    :cond_2
    invoke-static {p0, p1, v0, v0, p4}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataOnce(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 701
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDetailPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 581
    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 582
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 583
    return-object v1

    .line 586
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://h5.aoneroom.com/wefeed-h5-bff/web/subject/detail?subjectId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-static {p0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 587
    const-string v2, "https://h5.aoneroom.com/"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5JsonWithRetry(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 588
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 589
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 590
    const-string v1, "data"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 591
    if-eqz v1, :cond_1

    .line 592
    const-string v2, "subject"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 593
    if-eqz v1, :cond_1

    .line 594
    const-string v2, "detailPath"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 595
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 596
    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 597
    return-object v1

    .line 603
    :cond_1
    goto :goto_0

    .line 602
    :catchall_0
    move-exception v0

    .line 606
    :goto_0
    invoke-static {}, Lcom/mymovie/playbackfix/H5StreamResolver;->warmH5HomeIndex()V

    .line 607
    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 608
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 609
    return-object v1

    .line 613
    :cond_2
    sget-object v1, Lcom/mymovie/playbackfix/H5StreamResolver;->SUBJECT_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 614
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 615
    invoke-static {v1, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5ByTitle(Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 617
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    return-object v1

    .line 621
    :cond_3
    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DUB_HINT_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v0, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5ByDubHint(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    return-object p0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static harvestJsonNode(Ljava/lang/Object;)V
    .locals 5

    .line 165
    instance-of v0, p0, Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 166
    check-cast p0, Lorg/json/JSONObject;

    .line 167
    const-string v0, "subjectId"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 169
    const-string v3, "detailPath"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 170
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 171
    sget-object v4, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    :cond_0
    const-string v3, "title"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 174
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 175
    sget-object v4, Lcom/mymovie/playbackfix/H5StreamResolver;->SUBJECT_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    :cond_1
    invoke-virtual {p0}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v0

    .line 179
    if-eqz v0, :cond_8

    .line 180
    nop

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_8

    .line 181
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 182
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 183
    :cond_2
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 184
    instance-of v4, v3, Lorg/json/JSONObject;

    if-nez v4, :cond_3

    instance-of v4, v3, Lorg/json/JSONArray;

    if-eqz v4, :cond_4

    .line 185
    :cond_3
    invoke-static {v3}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestJsonNode(Ljava/lang/Object;)V

    .line 180
    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 189
    :cond_5
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_8

    .line 190
    check-cast p0, Lorg/json/JSONArray;

    .line 191
    nop

    :goto_2
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v1, v0, :cond_9

    .line 192
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v0

    .line 193
    instance-of v2, v0, Lorg/json/JSONObject;

    if-nez v2, :cond_6

    instance-of v2, v0, Lorg/json/JSONArray;

    if-eqz v2, :cond_7

    .line 194
    :cond_6
    invoke-static {v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestJsonNode(Ljava/lang/Object;)V

    .line 191
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 189
    :cond_8
    nop

    .line 198
    :cond_9
    return-void
.end method

.method public static harvestMetadata(Ljava/lang/String;)V
    .locals 1

    .line 150
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "subjectId"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 154
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 155
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 156
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestJsonNode(Ljava/lang/Object;)V

    goto :goto_0

    .line 157
    :cond_1
    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 158
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestJsonNode(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    :cond_2
    :goto_0
    goto :goto_1

    .line 160
    :catchall_0
    move-exception p0

    .line 162
    :goto_1
    return-void

    .line 151
    :cond_3
    :goto_2
    return-void
.end method

.method public static hasValidPlayStreams(Ljava/lang/String;)Z
    .locals 8

    .line 119
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    .line 123
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 124
    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 125
    if-nez p0, :cond_1

    .line 126
    return v0

    .line 128
    :cond_1
    const-string v1, "streams"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 129
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 132
    :cond_2
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 133
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 134
    if-nez v2, :cond_3

    .line 135
    goto :goto_1

    .line 137
    :cond_3
    invoke-static {v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->extractItemUrl(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 138
    const-string v4, "duration"

    invoke-static {v2, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    .line 139
    const-string v6, "size"

    invoke-static {v2, v6}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v6

    .line 140
    invoke-static {v3, v4, v5, v6, v7}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_4

    .line 141
    const/4 p0, 0x1

    return p0

    .line 132
    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 145
    :cond_5
    goto :goto_3

    .line 130
    :cond_6
    :goto_2
    return v0

    .line 144
    :catchall_0
    move-exception p0

    .line 146
    :goto_3
    return v0

    .line 120
    :cond_7
    :goto_4
    return v0
.end method

.method public static isTrapVideoEntry(Ljava/lang/String;JJ)Z
    .locals 7

    .line 103
    const/4 v0, 0x1

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 106
    :cond_0
    const-string v1, "macdn.aoneroom.com/other/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "80da52722ee7de7a4303290af6783424"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 109
    :cond_1
    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    const-wide/32 v4, 0x989680

    if-lez v3, :cond_2

    cmp-long v6, p3, v4

    if-gez v6, :cond_2

    const-string v6, "macdn.aoneroom.com"

    invoke-virtual {p0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 110
    return v0

    .line 112
    :cond_2
    cmp-long p0, p1, v1

    if-lez p0, :cond_4

    const-wide/16 v1, 0x1e

    cmp-long p0, p1, v1

    if-gtz p0, :cond_4

    if-lez v3, :cond_3

    cmp-long p0, p3, v4

    if-gez p0, :cond_4

    .line 113
    :cond_3
    return v0

    .line 115
    :cond_4
    if-lez v3, :cond_not_trap

    const-wide/32 v4, 0x16e360

    cmp-long v1, p3, v4

    if-ltz v1, :cond_trap_ret1

    const-wide/16 v1, 0x3c

    cmp-long v1, p1, v1

    if-lez v1, :cond_not_trap

    const-wide/32 v4, 0x4c4b40

    cmp-long v1, p3, v4

    if-gez v1, :cond_not_trap

    :cond_trap_ret1
    return v0

    :cond_not_trap
    const/4 p0, 0x0

    return p0

    .line 107
    :cond_5
    :goto_0
    return v0

    .line 104
    :cond_6
    :goto_1
    return v0
.end method

.method private static nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 967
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

.method private static optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J
    .locals 1

    .line 527
    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 530
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseLongSafe(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0

    .line 528
    :cond_1
    :goto_0
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private static parseIntSafe(Ljava/lang/String;I)I
    .locals 1

    .line 994
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 996
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 997
    :catchall_0
    move-exception p0

    .line 998
    return p1

    .line 994
    :cond_1
    :goto_0
    return p1
.end method

.method private static parseLongSafe(Ljava/lang/String;)J
    .locals 3

    .line 985
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 987
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 988
    :catchall_0
    move-exception p0

    .line 989
    return-wide v0

    .line 985
    :cond_1
    :goto_0
    return-wide v0
.end method

.method private static pickDownloadByResolution(Lorg/json/JSONArray;I)Lorg/json/JSONObject;
    .locals 4

    .line 534
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 537
    :cond_0
    if-lez p1, :cond_2

    .line 538
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 539
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 540
    if-eqz v2, :cond_1

    const-string v3, "resolution"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v3, p1, :cond_1

    .line 541
    return-object v2

    .line 538
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 545
    :cond_2
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 535
    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static postH5Json(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 888
    const-string v0, "application/json"

    .line 890
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 891
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 892
    const/16 v2, 0x1f40

    :try_start_1
    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 893
    const/16 v2, 0x2710

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 894
    const-string v2, "POST"

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 895
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 896
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    const-string v2, "Accept"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 898
    const-string v2, "Content-Type"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 899
    const-string v0, "Referer"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 900
    const-string p1, "X-No-High-Risk-Restrict"

    const-string v0, "1"

    invoke-virtual {p0, p1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 901
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 902
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 903
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 904
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 905
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 906
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 907
    const/16 p2, 0xc8

    if-lt p1, p2, :cond_2

    const/16 p2, 0x12c

    if-ge p1, p2, :cond_2

    .line 908
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 909
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 910
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 912
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 913
    const/4 v3, 0x0

    invoke-virtual {p2, v0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 915
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 916
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p2, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 920
    if-eqz p0, :cond_1

    .line 922
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 924
    goto :goto_1

    .line 923
    :catchall_0
    move-exception p0

    .line 916
    :cond_1
    :goto_1
    return-object p1

    .line 920
    :cond_2
    if-eqz p0, :cond_3

    .line 922
    :try_start_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_3

    .line 918
    :catchall_1
    move-exception p1

    goto :goto_2

    :catchall_2
    move-exception p0

    move-object p0, v1

    .line 920
    :goto_2
    if-eqz p0, :cond_3

    .line 922
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 924
    :goto_3
    goto :goto_4

    .line 923
    :catchall_3
    move-exception p0

    goto :goto_3

    .line 927
    :cond_3
    :goto_4
    return-object v1
.end method

.method public static repairDownloadResponse(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;
    .locals 35

    .line 293
    move-object/from16 v1, p1

    move-object/from16 v0, p2

    const-string v2, "extCaptions"

    const-string v3, ""

    const-string v4, "url"

    const-string v5, "episode"

    const-string v6, "se"

    const-string v7, "items"

    const-string v8, "data"

    const-string v9, "resolution"

    const-string v10, "list"

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v11

    const-string v12, "subjectId"

    invoke-virtual {v11, v12}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 294
    if-eqz v11, :cond_2f

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_0

    goto/16 :goto_12

    .line 298
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_1

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 299
    :goto_0
    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 300
    const-string v13, "ok"

    const-string v14, "message"

    const-string v15, "code"

    move-object/from16 v16, v2

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 301
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 302
    invoke-virtual {v12, v15, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 303
    invoke-virtual {v12, v14, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 304
    invoke-virtual {v12, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 308
    :cond_2
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    :cond_3
    move-object v7, v10

    goto :goto_1

    :cond_4
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 309
    :goto_1
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 311
    nop

    .line 312
    const-string v10, "duration"

    const-string v2, "size"

    const/16 v17, 0x1

    if-eqz v8, :cond_9

    :try_start_2
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v18

    if-nez v18, :cond_5

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v18, v13

    move-object/from16 v19, v14

    move-object/from16 v20, v15

    goto/16 :goto_4

    .line 315
    :cond_5
    move-object/from16 v18, v13

    const/4 v13, 0x0

    :goto_2
    move-object/from16 v19, v14

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_8

    .line 316
    invoke-virtual {v8, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 317
    if-nez v14, :cond_6

    .line 318
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v20, v15

    goto :goto_3

    .line 320
    :cond_6
    move-object/from16 v20, v15

    invoke-static {v14}, Lcom/mymovie/playbackfix/H5StreamResolver;->extractItemUrl(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v15

    .line 321
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    invoke-static {v14, v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v3

    .line 322
    move-object/from16 v23, v7

    move-object/from16 v24, v8

    invoke-static {v14, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v7

    .line 323
    invoke-static {v15, v3, v4, v7, v8}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 324
    nop

    .line 325
    move/from16 v3, v17

    goto :goto_5

    .line 315
    :cond_7
    :goto_3
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v14, v19

    move-object/from16 v15, v20

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move-object/from16 v7, v23

    move-object/from16 v8, v24

    goto :goto_2

    :cond_8
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v20, v15

    const/4 v3, 0x0

    goto :goto_5

    .line 312
    :cond_9
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v18, v13

    move-object/from16 v19, v14

    move-object/from16 v20, v15

    .line 313
    :goto_4
    move/from16 v3, v17

    .line 330
    :goto_5
    if-nez v3, :cond_a

    .line 331
    return-object v1

    .line 334
    :cond_a
    invoke-static {v11}, Lcom/mymovie/playbackfix/H5StreamResolver;->getDetailPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 335
    if-eqz v3, :cond_2e

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    goto/16 :goto_11

    .line 339
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v4

    invoke-virtual {v4, v6}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    invoke-static {v4, v7}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    .line 340
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v7

    const-string v8, "epFrom"

    invoke-virtual {v7, v8}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v7, v8}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseIntSafe(Ljava/lang/String;I)I

    move-result v7

    .line 341
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v13

    invoke-virtual {v13, v9}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v8}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseIntSafe(Ljava/lang/String;I)I

    move-result v13

    .line 342
    new-instance v8, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v8}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 343
    nop

    .line 344
    const-string v14, "captions"

    const-string v15, "downloads"

    const/16 v25, 0x0

    if-eqz v24, :cond_1f

    :try_start_3
    invoke-virtual/range {v24 .. v24}, Lorg/json/JSONArray;->length()I

    move-result v26
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-lez v26, :cond_1f

    .line 345
    nop

    .line 346
    move-object/from16 v27, v0

    move-object/from16 v26, v12

    move-object/from16 v0, v25

    const/4 v12, 0x0

    const/16 v18, 0x0

    :goto_6
    :try_start_4
    invoke-virtual/range {v24 .. v24}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v12, v1, :cond_1c

    .line 347
    move-object/from16 v1, v24

    move-object/from16 v24, v14

    invoke-virtual {v1, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 348
    if-nez v14, :cond_c

    .line 349
    move-object/from16 v19, v1

    move-object/from16 v30, v8

    move-object/from16 v29, v9

    move-object/from16 v28, v11

    move/from16 v20, v12

    goto :goto_7

    .line 351
    :cond_c
    move-object/from16 v19, v1

    invoke-static {v14}, Lcom/mymovie/playbackfix/H5StreamResolver;->extractItemUrl(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 352
    move/from16 v20, v12

    const-string v12, "http://127.0.0.1:"

    invoke-virtual {v1, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 353
    move-object/from16 v30, v8

    move-object/from16 v29, v9

    move-object/from16 v28, v11

    goto :goto_7

    .line 355
    :cond_d
    move-object/from16 v28, v11

    invoke-static {v14, v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v11

    .line 356
    move-object/from16 v30, v8

    move-object/from16 v29, v9

    invoke-static {v14, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v8

    .line 357
    invoke-static {v1, v11, v12, v8, v9}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v1

    if-nez v1, :cond_e

    .line 358
    nop

    .line 346
    :goto_7
    move-object v1, v0

    move-object/from16 v31, v6

    move/from16 v32, v7

    move-object/from16 v23, v21

    move-object/from16 v8, v22

    move-object/from16 v0, v24

    move-object/from16 v9, v29

    move-object/from16 v21, v30

    move/from16 v30, v4

    move-object/from16 v29, v5

    move-object/from16 v22, v15

    move-object/from16 v4, v28

    move-object/from16 v28, v3

    move-object/from16 v3, v16

    goto/16 :goto_b

    .line 361
    :cond_e
    const/4 v1, 0x0

    invoke-virtual {v14, v6, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 362
    if-gtz v8, :cond_f

    if-lez v4, :cond_f

    .line 363
    move v8, v4

    .line 365
    :cond_f
    const-string v1, "ep"

    const/4 v9, 0x0

    invoke-virtual {v14, v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 366
    if-gtz v1, :cond_10

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 367
    const/4 v1, 0x0

    invoke-virtual {v14, v5, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    move v1, v9

    .line 369
    :cond_10
    if-gtz v1, :cond_11

    if-lez v7, :cond_11

    .line 370
    move v1, v7

    .line 372
    :cond_11
    move-object/from16 v9, v29

    move-object/from16 v29, v5

    invoke-virtual {v14, v9, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 374
    move-object/from16 v31, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    move/from16 v32, v7

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 375
    move-object/from16 v7, v30

    invoke-virtual {v7, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Lorg/json/JSONObject;

    .line 376
    if-nez v23, :cond_13

    .line 377
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    move/from16 v30, v4

    move-object/from16 v4, v28

    invoke-static {v4, v3, v8, v1}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5DownloadBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 378
    if-nez v1, :cond_12

    .line 379
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 381
    :cond_12
    invoke-virtual {v7, v6, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 376
    :cond_13
    move/from16 v30, v4

    move-object/from16 v4, v28

    move-object/from16 v1, v23

    .line 384
    :goto_8
    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 385
    if-nez v0, :cond_14

    if-eqz v6, :cond_14

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_14

    .line 386
    move-object v0, v6

    .line 388
    :cond_14
    invoke-static {v6, v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->pickDownloadByResolution(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v6

    .line 389
    if-eqz v6, :cond_1b

    .line 390
    move-object/from16 p0, v0

    move-object/from16 v0, v21

    move-object/from16 v8, v22

    move-object/from16 v21, v7

    invoke-virtual {v6, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 391
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v22

    if-nez v22, :cond_1a

    .line 392
    move-object/from16 v22, v15

    const-string v15, "id"

    invoke-virtual {v6, v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v23, v0

    const-string v0, "resourceId"

    move-object/from16 v28, v3

    invoke-static/range {v20 .. v20}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    if-lez v5, :cond_15

    goto :goto_9

    :cond_15
    const/16 v5, 0x1e0

    :goto_9
    invoke-virtual {v6, v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 394
    invoke-static {v6, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v5

    .line 395
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v0, v3, v4, v14}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrlForItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    .line 396
    const-string v3, "resourceLink"

    invoke-virtual {v14, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 397
    invoke-virtual {v14, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 398
    const-string v3, "sourceUrl"

    invoke-virtual {v14, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 399
    const-wide/16 v33, 0x0

    cmp-long v0, v5, v33

    if-lez v0, :cond_16

    .line 400
    invoke-virtual {v14, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 402
    :cond_16
    const-wide/16 v5, 0x1e

    cmp-long v0, v11, v5

    if-gtz v0, :cond_17

    .line 403
    const-wide/16 v5, 0x5dc

    invoke-virtual {v14, v10, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 405
    :cond_17
    move-object/from16 v0, v24

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 406
    move-object/from16 v3, v16

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 407
    if-eqz v5, :cond_18

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_19

    :cond_18
    if-eqz v1, :cond_19

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_19

    .line 408
    invoke-static {v1}, Lcom/mymovie/playbackfix/H5StreamResolver;->convertH5Captions(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v14, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 410
    :cond_19
    move-object/from16 v1, p0

    move/from16 v18, v17

    goto :goto_b

    .line 391
    :cond_1a
    move-object/from16 v23, v0

    move-object/from16 v28, v3

    move-object/from16 v22, v15

    move-object/from16 v3, v16

    move-object/from16 v0, v24

    goto :goto_a

    .line 389
    :cond_1b
    move-object/from16 p0, v0

    move-object/from16 v28, v3

    move-object/from16 v3, v16

    move-object/from16 v23, v21

    move-object/from16 v8, v22

    move-object/from16 v0, v24

    move-object/from16 v21, v7

    move-object/from16 v22, v15

    .line 346
    :goto_a
    move-object/from16 v1, p0

    :goto_b
    add-int/lit8 v12, v20, 0x1

    move-object v14, v0

    move-object v0, v1

    move-object/from16 v16, v3

    move-object v11, v4

    move-object/from16 v24, v19

    move-object/from16 v15, v22

    move-object/from16 v3, v28

    move-object/from16 v5, v29

    move/from16 v4, v30

    move-object/from16 v6, v31

    move/from16 v7, v32

    move-object/from16 v1, p1

    move-object/from16 v22, v8

    move-object/from16 v8, v21

    move-object/from16 v21, v23

    goto/16 :goto_6

    .line 414
    :cond_1c
    if-nez v18, :cond_1d

    .line 415
    const-string v0, "Unable to resolve download URL"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v1, p1

    :try_start_5
    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 417
    :cond_1d
    move-object/from16 v1, p1

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_1e

    .line 418
    move-object/from16 v2, v27

    invoke-static {v2, v0, v13}, Lcom/mymovie/playbackfix/H5StreamResolver;->ensureResolutionMetadata(Lorg/json/JSONObject;Lorg/json/JSONArray;I)V

    .line 420
    :cond_1e
    invoke-virtual/range {v26 .. v26}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildJsonResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 480
    :catchall_0
    move-exception v0

    move-object/from16 v1, p1

    goto/16 :goto_13

    .line 344
    :cond_1f
    move-object v2, v0

    move-object/from16 v28, v3

    move/from16 v30, v4

    move/from16 v32, v7

    move-object v4, v11

    move-object/from16 v26, v12

    move-object v0, v14

    move-object/from16 v22, v15

    .line 422
    invoke-static/range {v30 .. v30}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 423
    nop

    .line 424
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v5

    const-string v6, "epTo"

    invoke-virtual {v5, v6}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move/from16 v6, v32

    invoke-static {v5, v6}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseIntSafe(Ljava/lang/String;I)I

    move-result v5

    .line 425
    if-ge v5, v6, :cond_20

    .line 426
    move v5, v6

    .line 428
    :cond_20
    sub-int v7, v5, v6

    const/4 v8, 0x5

    if-le v7, v8, :cond_21

    .line 429
    add-int/lit8 v5, v6, 0x5

    .line 432
    :cond_21
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 433
    move v8, v6

    move-object/from16 v9, v25

    :goto_c
    if-gt v8, v5, :cond_2b

    .line 434
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v11, v28

    invoke-static {v4, v11, v3, v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5DownloadBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 435
    if-nez v10, :cond_22

    .line 436
    move-object/from16 v24, v0

    move-object/from16 v12, v22

    goto :goto_10

    .line 438
    :cond_22
    move-object/from16 v12, v22

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    .line 439
    if-eqz v14, :cond_29

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-nez v15, :cond_23

    .line 440
    move-object/from16 v24, v0

    goto :goto_10

    .line 442
    :cond_23
    if-nez v9, :cond_24

    .line 443
    move-object v9, v14

    .line 445
    :cond_24
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 446
    if-eqz v10, :cond_25

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-lez v15, :cond_25

    invoke-static {v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->convertH5Captions(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v10

    goto :goto_d

    :cond_25
    move-object/from16 v10, v25

    .line 448
    :goto_d
    if-ne v6, v5, :cond_28

    .line 449
    const/4 v15, 0x0

    :goto_e
    move-object/from16 v24, v0

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v15, v0, :cond_2a

    .line 450
    invoke-virtual {v14, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 451
    if-nez v0, :cond_26

    .line 452
    goto :goto_f

    .line 454
    :cond_26
    invoke-static {v0, v3, v8, v15, v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildSynthesizedDownloadItem(Lorg/json/JSONObject;Ljava/lang/String;IILorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v0

    .line 455
    if-eqz v0, :cond_27

    .line 456
    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 449
    :cond_27
    :goto_f
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v24

    goto :goto_e

    .line 460
    :cond_28
    move-object/from16 v24, v0

    invoke-static {v14, v13}, Lcom/mymovie/playbackfix/H5StreamResolver;->pickDownloadByResolution(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 461
    if-eqz v0, :cond_2a

    .line 462
    invoke-static {v0, v3, v8, v8, v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildSynthesizedDownloadItem(Lorg/json/JSONObject;Ljava/lang/String;IILorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v0

    .line 463
    if-eqz v0, :cond_2a

    .line 464
    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_10

    .line 439
    :cond_29
    move-object/from16 v24, v0

    .line 433
    :cond_2a
    :goto_10
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v28, v11

    move-object/from16 v22, v12

    move-object/from16 v0, v24

    goto :goto_c

    .line 469
    :cond_2b
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_2c

    .line 470
    const-string v0, "No download items available"

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 472
    :cond_2c
    move-object/from16 v10, v23

    invoke-virtual {v2, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 473
    if-eqz v9, :cond_2d

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_2d

    .line 474
    invoke-static {v2, v9, v13}, Lcom/mymovie/playbackfix/H5StreamResolver;->ensureResolutionMetadata(Lorg/json/JSONObject;Lorg/json/JSONArray;I)V

    .line 476
    :cond_2d
    move-object/from16 v0, v20

    move-object/from16 v12, v26

    const/4 v2, 0x0

    invoke-virtual {v12, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 477
    move-object/from16 v0, v18

    move-object/from16 v2, v19

    invoke-virtual {v12, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 478
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildJsonResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 336
    :cond_2e
    :goto_11
    const-string v0, "Unable to resolve subject detail"

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    return-object v0

    .line 295
    :cond_2f
    :goto_12
    return-object v1

    .line 480
    :catchall_1
    move-exception v0

    .line 481
    :goto_13
    const-string v0, "Download resolution error"

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0
.end method

.method public static resolvePlayInfoResponse(Lokhttp3/Request;Lokhttp3/Response;)Lokhttp3/Response;
    .locals 23

    .line 202
    move-object/from16 v1, p1

    const-string v0, "null"

    const-string v2, "resolutions"

    const-string v3, "url"

    const-string v4, "streams"

    const-string v5, "size"

    const-string v6, "duration"

    const-string v7, "0"

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v8

    const-string v9, "subjectId"

    invoke-virtual {v8, v9}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 203
    if-eqz v8, :cond_10

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_0

    goto/16 :goto_6

    .line 206
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v9

    const-string v10, "se"

    invoke-virtual {v9, v10}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v7}, Lcom/mymovie/playbackfix/H5StreamResolver;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 207
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v10

    const-string v11, "ep"

    invoke-virtual {v10, v11}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v7}, Lcom/mymovie/playbackfix/H5StreamResolver;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 209
    invoke-static {v8}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->resolveDetailPathDedup(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 210
    if-eqz v11, :cond_f

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_1

    goto/16 :goto_5

    .line 214
    :cond_1
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "https://h5.aoneroom.com/spa/videoPlayPage/movies/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "?id="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "&type=/movie/detail"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 215
    invoke-static {v8, v11, v9, v10, v12}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->getOrFetchPlayData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 216
    const-string v10, "No streams available"

    if-nez v9, :cond_2

    .line 217
    :try_start_1
    invoke-static {v1, v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 219
    :cond_2
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 220
    if-eqz v9, :cond_e

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-nez v13, :cond_3

    goto/16 :goto_4

    .line 224
    :cond_3
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 225
    const/4 v13, 0x0

    invoke-virtual {v9, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 226
    const-string v15, "MP4"

    const-string v13, "format"

    move-object/from16 v16, v7

    const-string v7, "id"

    move-object/from16 v17, v10

    const-string v10, ""

    move-object/from16 v18, v4

    :try_start_2
    invoke-static {v9, v8, v11, v12}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->getOrFetchCaptions(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    :goto_0
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 235
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 236
    const/4 v12, 0x0

    :goto_1
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ge v12, v14, :cond_c

    .line 237
    :try_start_3
    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 238
    if-nez v14, :cond_6

    .line 239
    move-object/from16 v17, v9

    move-object/from16 v22, v15

    goto/16 :goto_3

    .line 241
    :cond_6
    move-object/from16 v17, v9

    invoke-virtual {v14, v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 242
    move-object/from16 v19, v10

    move-object/from16 v20, v11

    invoke-static {v14, v6}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v10

    .line 243
    move-object/from16 v21, v0

    invoke-static {v14, v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->optLongAny(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v0

    .line 244
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v22

    if-nez v22, :cond_b

    invoke-static {v9, v10, v11, v0, v1}, Lcom/mymovie/playbackfix/H5StreamResolver;->isTrapVideoEntry(Ljava/lang/String;JJ)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 245
    move-object/from16 v22, v15

    move-object/from16 v10, v19

    move-object/from16 v11, v20

    move-object/from16 v0, v21

    goto/16 :goto_3

    .line 247
    :cond_7
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 248
    const-string v1, "480"

    invoke-virtual {v14, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-virtual {v14, v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 250
    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 251
    invoke-virtual {v14, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 253
    move-object/from16 v22, v15

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 254
    invoke-virtual {v15, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 255
    invoke-virtual {v15, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 256
    move-object/from16 v10, p0

    invoke-static {v10, v9, v0, v1}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrlFromRequest(Lokhttp3/Request;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 257
    invoke-virtual {v15, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 258
    move-object/from16 v0, v21

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    move-object/from16 v11, v16

    :cond_8
    invoke-virtual {v15, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    move-object/from16 v14, v16

    :cond_9
    invoke-virtual {v15, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 260
    const-string v9, "signCookie"

    move-object/from16 v10, v19

    invoke-virtual {v15, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 261
    const-string v9, "extCaptions"

    invoke-virtual {v15, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 262
    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 264
    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_a

    .line 265
    const/16 v9, 0x2c

    move-object/from16 v11, v20

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 264
    :cond_a
    move-object/from16 v11, v20

    .line 267
    :goto_2
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 244
    :cond_b
    move-object/from16 v22, v15

    move-object/from16 v10, v19

    move-object/from16 v11, v20

    move-object/from16 v0, v21

    .line 236
    :goto_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    move-object/from16 v9, v17

    move-object/from16 v15, v22

    goto/16 :goto_1

    .line 270
    :cond_c
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_d

    .line 271
    const-string v0, "No valid streams found"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v1, p1

    :try_start_4
    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 274
    :cond_d
    move-object/from16 v1, p1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 275
    move-object/from16 v2, v18

    invoke-virtual {v0, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 276
    const-string v2, "title"

    invoke-virtual {v0, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 277
    const-string v2, "displayResolutions"

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 278
    const-string v2, "cdnThrottleLevel"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 280
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 281
    const-string v3, "code"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 282
    const-string v3, "message"

    const-string v4, "ok"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 283
    const-string v3, "data"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildJsonResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 286
    :catchall_0
    move-exception v0

    move-object/from16 v1, p1

    goto :goto_7

    .line 221
    :cond_e
    :goto_4
    invoke-static {v1, v10}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 211
    :cond_f
    :goto_5
    const-string v0, "Unable to resolve subject detail"

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 204
    :cond_10
    :goto_6
    const-string v0, "Missing subjectId"

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-object v0

    .line 286
    :catchall_1
    move-exception v0

    .line 287
    :goto_7
    const-string v0, "Stream resolution error"

    invoke-static {v1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->buildBlockedTrapResponse(Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    return-object v0
.end method

.method private static sanitizeSegment(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 971
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 974
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 975
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 976
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 977
    const/16 v3, 0x61

    if-lt v2, v3, :cond_1

    const/16 v3, 0x7a

    if-le v2, v3, :cond_4

    :cond_1
    const/16 v3, 0x41

    if-lt v2, v3, :cond_2

    const/16 v3, 0x5a

    if-le v2, v3, :cond_4

    :cond_2
    const/16 v3, 0x30

    if-lt v2, v3, :cond_3

    const/16 v3, 0x39

    if-le v2, v3, :cond_4

    :cond_3
    const/16 v3, 0x2d

    if-eq v2, v3, :cond_4

    const/16 v3, 0x5f

    if-ne v2, v3, :cond_5

    .line 978
    :cond_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 975
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 981
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_7
    return-object p1

    .line 972
    :cond_8
    :goto_1
    return-object p1
.end method

.method private static searchH5ByTitle(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 644
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 648
    :cond_0
    const/4 v0, 0x2

    :try_start_0
    invoke-static {p0, p1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5Keyword(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 649
    return-void

    .line 651
    :cond_1
    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 652
    if-lez v0, :cond_2

    .line 653
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 654
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 655
    const/4 v0, 0x2

    invoke-static {p0, p1, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5Keyword(Ljava/lang/String;Ljava/lang/String;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 659
    :cond_2
    goto :goto_0

    .line 658
    :catchall_0
    move-exception p0

    .line 660
    :goto_0
    return-void

    .line 645
    :cond_3
    :goto_1
    return-void
.end method

.method public static getCachedSubjectTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->SUBJECT_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static registerDubTitleHint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-nez p2, :cond_1

    const-string p2, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->DUB_HINT_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static searchH5ByDubHint(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/16 v0, 0x7c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string p0, ""

    :goto_0
    move-object v0, v2

    const-string v3, "["

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_2

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_2
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, " dub"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_strip_suffix

    const-string v4, " sub"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    :cond_strip_suffix
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x4

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :cond_3
    const-string v4, "original"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5Keyword(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_try_colon

    return-void

    :cond_try_colon
    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-lez v3, :cond_4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5Keyword(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_4

    return-void

    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    const/4 p0, 0x2

    invoke-static {v0, p1, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5Keyword(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {v2, p1, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5Keyword(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_6
    :goto_2
    return-void
.end method

.method private static searchH5Keyword(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 3

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5KeywordForType(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_try_tv

    return v2

    :cond_try_tv
    const/4 v1, 0x2

    invoke-static {p0, p1, p2, v1}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5KeywordForType(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_try_movie

    return v2

    :cond_try_movie
    invoke-static {p0, p1, p2, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->searchH5KeywordForType(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private static searchH5KeywordForType(Ljava/lang/String;Ljava/lang/String;II)Z
    .locals 6

    .line 664
    const/4 v0, 0x1

    move v1, v0

    :goto_0
    if-gt v1, p2, :cond_4

    .line 665
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 666
    const-string v3, "keyword"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 667
    const-string v3, "page"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 668
    const-string v3, "perPage"

    const/16 v4, 0x32

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 669
    const-string v3, "subjectType"

    move v4, p3

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 670
    const-string v3, "https://h5-api.aoneroom.com/wefeed-h5api-bff/subject/search"

    const-string v5, "https://h5.aoneroom.com/"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v5, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->postH5Json(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 671
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 672
    goto :goto_2

    .line 674
    :cond_0
    invoke-static {v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestMetadata(Ljava/lang/String;)V

    .line 675
    sget-object v3, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 676
    return v0

    .line 678
    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 679
    const-string v2, "data"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 680
    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    const-string v3, "pager"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 681
    :goto_1
    if-eqz v2, :cond_4

    const-string v3, "hasMore"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_3

    .line 682
    goto :goto_2

    .line 664
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 685
    :catchall_0
    move-exception p0

    goto :goto_3

    .line 686
    :cond_4
    :goto_2
    nop

    .line 687
    :goto_3
    sget-object p0, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static fetchCaptionsForStreams(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 5

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    const/4 v2, 0x2

    if-ge v1, v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, "id"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "format"

    const-string v0, "MP4"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, p2, v3, v2, p3}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchCaptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_1

    return-object v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    return-object v0
.end method

.method public static refreshDownloadUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->getDetailPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :cond_1
    const-string v2, "0"

    invoke-static {p1, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->nonEmptyOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x1e0

    invoke-static {p3, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    invoke-static {p0, v1, v3, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5DownloadBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    const-string v6, "downloads"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/mymovie/playbackfix/H5StreamResolver;->pickDownloadByResolution(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    const-string v6, "url"

    const-string v1, ""

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    return-object v5

    :cond_2
    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->getDetailPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "https://h5.aoneroom.com/spa/videoPlayPage/movies/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "?id="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "&type=/movie/detail"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v1, v3, v2, v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5PlayDataWithFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_3

    return-object v0

    :cond_3
    const-string v1, "streams"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_5

    const-string v1, "url"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    return-object p0

    :cond_5
    :goto_1
    return-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    :cond_6
    :goto_2
    return-object v0
.end method

.method private static toProxyUrlFromRequest(Lokhttp3/Request;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-nez p0, :cond_0

    invoke-static {p1, p2, p3}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object p0

    const-string v0, "subjectId"

    invoke-virtual {p0, v0}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "se"

    invoke-virtual {p0, v0}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "ep"

    invoke-virtual {p0, v0}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    invoke-static/range {v0 .. v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toProxyUrlForItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 6

    const-string v0, "0"

    if-eqz p4, :cond_1

    const-string v1, "se"

    const/4 v2, 0x0

    invoke-virtual {p4, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "ep"

    invoke-virtual {p4, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-gtz v3, :cond_0

    const-string v3, "episode"

    invoke-virtual {p4, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    :cond_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    move-object v4, v0

    move-object v5, v0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toProxyUrlFromEp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v4, "0"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toProxyUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 85
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "http://127.0.0.1:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 88
    :cond_0
    invoke-static {}, Lcom/mymovie/playbackfix/H5StreamResolver;->ensureProxyStarted()I

    move-result v1

    .line 89
    if-gtz v1, :cond_1

    .line 90
    return-object p0

    .line 93
    :cond_1
    :try_start_0
    const-string v2, "vid"

    invoke-static {p1, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->sanitizeSegment(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 94
    const-string v2, "mp4"

    invoke-static {p2, v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->sanitizeSegment(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 95
    const-string v2, "UTF-8"

    invoke-static {p0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 96
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".mp4?u="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "&sid="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&se="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p4, :cond_2

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_se

    :cond_2
    const-string p4, "0"

    :goto_se
    invoke-static {p4, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&ep="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p5, :cond_3

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_ep

    :cond_3
    const-string p5, "0"

    :goto_ep
    invoke-static {p5, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&r="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 97
    :catchall_0
    move-exception p1

    .line 98
    return-object p0

    .line 86
    :cond_5
    :goto_1
    return-object p0
.end method

.method private static declared-synchronized warmH5HomeIndex()V
    .locals 7

    const-class v0, Lcom/mymovie/playbackfix/H5StreamResolver;

    monitor-enter v0

    .line 625
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 626
    sget-wide v3, Lcom/mymovie/playbackfix/H5StreamResolver;->lastHomeIndexAt:J

    sub-long v3, v1, v3

    const-wide/32 v5, 0x927c0

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    sget-object v3, Lcom/mymovie/playbackfix/H5StreamResolver;->DETAIL_PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 627
    monitor-exit v0

    return-void

    .line 629
    :cond_0
    :try_start_1
    sput-wide v1, Lcom/mymovie/playbackfix/H5StreamResolver;->lastHomeIndexAt:J

    .line 630
    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "https://h5.aoneroom.com/wefeed-h5-bff/web/home"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "https://h5.aoneroom.com/wefeed-h5-bff/web/subject/trending?page=0&perPage=100"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "https://h5-api.aoneroom.com/wefeed-h5api-bff/home?host=moviebox.ph"

    const/4 v5, 0x2

    aput-object v3, v2, v5

    .line 635
    nop

    :goto_0
    if-ge v4, v1, :cond_2

    .line 636
    aget-object v3, v2, v4

    const-string v5, "https://h5.aoneroom.com/"

    invoke-static {v3, v5}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchH5Json(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 637
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 638
    invoke-static {v3}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestMetadata(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 635
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 641
    :cond_2
    monitor-exit v0

    return-void

    .line 624
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 58
    sget-object v0, Lcom/mymovie/playbackfix/H5StreamResolver;->proxySocket:Ljava/net/ServerSocket;

    .line 59
    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    .line 61
    :try_start_0
    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v1

    .line 62
    sget-object v2, Lcom/mymovie/playbackfix/H5StreamResolver;->PROXY_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/mymovie/playbackfix/H5ProxyWorker;

    sget-object v4, Lcom/mymovie/playbackfix/H5StreamResolver;->STREAM_CLIENT:Lokhttp3/OkHttpClient;

    invoke-direct {v3, v1, v4}, Lcom/mymovie/playbackfix/H5ProxyWorker;-><init>(Ljava/net/Socket;Lokhttp3/OkHttpClient;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 63
    :catchall_0
    move-exception v1

    .line 64
    :goto_1
    goto :goto_0

    .line 66
    :cond_0
    return-void
.end method
