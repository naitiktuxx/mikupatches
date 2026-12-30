.class public final Lcom/mymovie/playbackfix/PlaybackRequestPatch;
.super Ljava/lang/Object;
.source "PlaybackRequestPatch.java"


# static fields
.field private static final PLAY_ADVERTISING:Ljava/lang/String;

.field private static final PLAY_DEVICE:Ljava/lang/String;

.field private static final PLAY_INFO_PATH:Ljava/lang/String; = "/wefeed-mobile-bff/subject-api/play-info"

.field private static final RANDOM:Ljava/security/SecureRandom;

.field private static final RESOURCE_ADVERTISING:Ljava/lang/String;

.field private static final RESOURCE_PATH:Ljava/lang/String; = "/wefeed-mobile-bff/subject-api/resource"

.field private static final RESOURCE_POSITION_PATH:Ljava/lang/String; = "/wefeed-mobile-bff/subject-api/resource-position"

.field private static final VERSION_TWO_SUFFIX:Ljava/lang/String; = "/v2"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->PLAY_DEVICE:Ljava/lang/String;

    .line 22
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->PLAY_ADVERTISING:Ljava/lang/String;

    .line 23
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->RESOURCE_ADVERTISING:Ljava/lang/String;

    .line 24
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->RANDOM:Ljava/security/SecureRandom;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    return-void
.end method

.method public static apply(Lokhttp3/Request;)Lokhttp3/Request;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->onRequest(Lokhttp3/Request;)V

    const-string v1, "application/json"

    const-string v2, "host"

    const-string v3, "X-Client-Build"

    const-string v4, ""

    const-string v5, "ps"

    const-string v6, "X-Client-Info"

    const-string v7, "GET"

    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 36
    return-object v0

    .line 38
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v7

    invoke-virtual {v7}, Lokhttp3/HttpUrl;->encodedPath()Ljava/lang/String;

    move-result-object v7

    .line 39
    const-string v8, "/wefeed-mobile-bff/subject-api/play-info"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, "/wefeed-mobile-bff/subject-api/play-info/v2"

    const/4 v10, 0x0

    if-nez v8, :cond_2

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_0

    :cond_1
    move v8, v10

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v8, 0x1

    .line 40
    :goto_1
    const-string v12, "/wefeed-mobile-bff/subject-api/resource"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 41
    const-string v13, "/wefeed-mobile-bff/subject-api/resource-position"

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "/wefeed-mobile-bff/subject-api/resource-position/v2"

    if-nez v13, :cond_4

    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_3
    move v7, v10

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v7, 0x1

    .line 43
    :goto_3
    if-nez v8, :cond_5

    if-nez v12, :cond_5

    if-nez v7, :cond_5

    .line 44
    return-object v0

    .line 46
    :cond_5
    invoke-static {}, Lcom/mymovie/playbackfix/H5StreamResolver;->ensureProxyStarted()I

    .line 47
    if-eqz v7, :cond_6

    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v12

    const-string v13, "resourceId"

    invoke-virtual {v12, v13}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_6

    .line 48
    return-object v0

    .line 52
    :cond_6
    :try_start_0
    invoke-virtual {v0, v6}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 53
    if-eqz v12, :cond_f

    .line 56
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 57
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 58
    const-string v15, "package_name"

    const-string v11, "com.community.oneroom"

    invoke-virtual {v12, v15, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 59
    const-string v11, "version_name"

    const-string v15, "4.0.04.1127.03"

    invoke-virtual {v12, v11, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 60
    const-string v11, "version_code"

    const v15, 0x2fb3f2b

    invoke-virtual {v12, v11, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 62
    const/4 v11, 0x7

    new-array v15, v11, [Ljava/lang/String;

    const-string v17, "os"

    aput-object v17, v15, v10

    const-string v17, "os_version"

    const/16 v16, 0x1

    aput-object v17, v15, v16

    const-string v17, "model"

    const/16 v18, 0x2

    aput-object v17, v15, v18

    const-string v17, "system_language"

    const/16 v19, 0x3

    aput-object v17, v15, v19

    const-string v17, "net"

    const/4 v10, 0x4

    aput-object v17, v15, v10

    const-string v17, "region"

    const/16 v20, 0x5

    aput-object v17, v15, v20

    const-string v17, "timezone"

    const/16 v20, 0x6

    aput-object v17, v15, v20

    .line 65
    const/4 v10, 0x0

    :goto_4
    if-ge v10, v11, :cond_7

    .line 66
    aget-object v11, v15, v10

    .line 67
    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    add-int/lit8 v10, v10, 0x1

    const/4 v11, 0x7

    move-object/from16 v0, p0

    goto :goto_4

    .line 69
    :cond_7
    const-string v0, "install_ch"

    invoke-virtual {v12, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    const-string v0, "install_store"

    invoke-virtual {v12, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    const-string v0, "device_id"

    if-eqz v8, :cond_8

    sget-object v5, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->PLAY_DEVICE:Ljava/lang/String;

    goto :goto_5

    :cond_8
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_5
    invoke-virtual {v12, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    const-string v0, "gaid"

    if-eqz v8, :cond_9

    sget-object v5, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->PLAY_ADVERTISING:Ljava/lang/String;

    goto :goto_6

    :cond_9
    sget-object v5, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->RESOURCE_ADVERTISING:Ljava/lang/String;

    :goto_6
    invoke-virtual {v12, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 73
    const-string v0, "brand"

    invoke-virtual {v12, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    const-string v0, "sp_code"

    invoke-virtual {v12, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    invoke-static {}, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->createBuild()Ljava/lang/String;

    move-result-object v0

    .line 77
    invoke-virtual {v12, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 79
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;

    move-result-object v4

    .line 80
    invoke-virtual {v4, v2}, Lokhttp3/HttpUrl$Builder;->removeAllQueryParameters(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v4
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    const-string v5, "true"

    const-string v10, "isVip"

    const-string v11, "0"

    if-eqz v8, :cond_a

    .line 83
    :try_start_1
    invoke-virtual {v4, v9}, Lokhttp3/HttpUrl$Builder;->encodedPath(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v2

    .line 84
    invoke-virtual {v2, v10, v5}, Lokhttp3/HttpUrl$Builder;->setQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    goto :goto_7

    .line 85
    :cond_a
    if-eqz v7, :cond_b

    .line 86
    invoke-virtual {v4, v14}, Lokhttp3/HttpUrl$Builder;->encodedPath(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v2

    const-string v9, "failCode"

    const-string v13, "404"

    .line 87
    invoke-virtual {v2, v9, v13}, Lokhttp3/HttpUrl$Builder;->setQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v2

    const-string v9, "resourceNum"

    .line 88
    invoke-virtual {v2, v9, v11}, Lokhttp3/HttpUrl$Builder;->setQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v2

    .line 89
    invoke-virtual {v2, v10, v5}, Lokhttp3/HttpUrl$Builder;->setQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    goto :goto_7

    .line 91
    :cond_b
    const-string v5, "moviebox.ph"

    invoke-virtual {v4, v2, v5}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 94
    :goto_7
    invoke-virtual/range {p0 .. p0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v2

    .line 95
    invoke-virtual {v4}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object v4

    invoke-virtual {v2, v4}, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;

    move-result-object v2

    const-string v4, "User-Agent"

    const-string v5, "okhttp/4.12.0"

    .line 96
    invoke-virtual {v2, v4, v5}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 97
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->ascii(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v6, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 98
    invoke-virtual {v2, v3, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v2, "X-Client-Status"

    .line 99
    invoke-virtual {v0, v2, v11}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v2, "X-Play-Mode"

    const-string v3, "2"

    .line 100
    invoke-virtual {v0, v2, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v2, "X-Family-Mode"

    .line 101
    invoke-virtual {v0, v2, v11}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v2, "X-Idle-Data"

    const-string v3, "1"

    .line 102
    invoke-virtual {v0, v2, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 104
    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/String;

    const-string v2, "X-Content-Mode"

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "X-Child-UID"

    const/4 v5, 0x1

    aput-object v2, v3, v5

    const-string v2, "X-PM-Level"

    aput-object v2, v3, v18

    const-string v2, "X-PM-Active"

    aput-object v2, v3, v19

    .line 107
    move v10, v4

    :goto_8
    const/4 v2, 0x4

    if-ge v10, v2, :cond_c

    .line 108
    aget-object v4, v3, v10

    invoke-virtual {v0, v4}, Lokhttp3/Request$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 107
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    .line 111
    :cond_c
    const-string v2, "Accept"

    invoke-virtual {v0, v2, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 112
    if-nez v8, :cond_d

    if-eqz v7, :cond_e

    .line 113
    :cond_d
    const-string v2, "Content-Type"

    invoke-virtual {v0, v2, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 115
    :cond_e
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    return-object v0

    .line 54
    :cond_f
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "Missing client information"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 116
    :catch_0
    move-exception v0

    goto :goto_9

    :catch_1
    move-exception v0

    .line 117
    :goto_9
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Cannot prepare playback request"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static applyResponse(Lokhttp3/Interceptor$Chain;Lokhttp3/Request;Lokhttp3/Response;)Lokhttp3/Response;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    invoke-virtual {p1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->encodedPath()Ljava/lang/String;

    move-result-object v0

    .line 124
    const-string v1, "/wefeed-mobile-bff/subject-api/play-info/v2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "/wefeed-mobile-bff/subject-api/play-info"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    .line 171
    :cond_0
    const-string p0, "/wefeed-mobile-bff/subject-api/resource"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-wide/32 v1, 0x80000

    if-eqz p0, :cond_res_pos_check

    invoke-virtual {p1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object p0

    const-string v3, "pagerMode"

    invoke-virtual {p0, v3}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "perPage"

    invoke-virtual {p0, v4}, Lokhttp3/HttpUrl;->queryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v4, "0"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_res_not_pm0

    const-string v3, "20"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_res_not_pm0

    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p0

    if-eqz p0, :cond_res_pm0_empty

    :try_start_res_pm0
    invoke-virtual {p2, v1, v2}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestMetadata(Ljava/lang/String;)V
    :try_end_res_pm0
    .catchall {:try_start_res_pm0 .. :try_end_res_pm0} :catch_res_pm0

    goto :goto_res_pm0_body

    :catch_res_pm0
    move-exception p0

    const-string p0, ""

    :goto_res_pm0_body
    invoke-static {p1, p2, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->repairDownloadResponse(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object p0

    return-object p0

    :cond_res_pm0_empty
    const-string p0, ""

    invoke-static {p1, p2, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->repairDownloadResponse(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object p0

    return-object p0

    :cond_res_not_pm0
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0_harvest

    :goto_0_harvest
    goto :cond_2

    :cond_res_pos_check
    const-string p0, "/wefeed-mobile-bff/subject-api/resource-position/v2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "/wefeed-mobile-bff/subject-api/resource-position"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    .line 176
    :cond_1
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p0

    if-eqz p0, :cond_3

    if-eqz v0, :cond_3

    const-string p0, "/wefeed-mobile-bff/"

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 177
    const-string p0, "Content-Type"

    invoke-virtual {p2, p0}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 178
    if-eqz p0, :cond_2

    const-string p1, "json"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 180
    :cond_2
    :try_start_0
    invoke-virtual {p2, v1, v2}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0

    .line 181
    invoke-static {p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->harvestMetadata(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    goto :goto_0

    .line 182
    :catchall_0
    move-exception p0

    .line 187
    :cond_3
    :goto_0
    return-object p2

    .line 172
    :cond_4
    :goto_1
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {p2, v1, v2}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_5
    const-string p0, ""

    .line 173
    :goto_2
    invoke-static {p1, p2, p0}, Lcom/mymovie/playbackfix/H5StreamResolver;->repairDownloadResponse(Lokhttp3/Request;Lokhttp3/Response;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object p0

    return-object p0

    .line 125
    :cond_6
    :goto_3
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_7

    .line 126
    invoke-static {p1, p2}, Lcom/mymovie/playbackfix/H5StreamResolver;->resolvePlayInfoResponse(Lokhttp3/Request;Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object p0

    return-object p0

    .line 128
    :cond_7
    const-wide/32 v0, 0x40000

    invoke-virtual {p2, v0, v1}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v2

    .line 129
    invoke-static {v2}, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->streamKind(Ljava/lang/String;)I

    move-result v3

    .line 130
    const-string v4, "Edge-Cache-Cookie="

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_c

    if-gtz v3, :cond_8

    invoke-static {v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->hasValidPlayStreams(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 131
    :cond_8
    const-string v4, "api4.aoneroom.com"

    const-string v5, "api3.aoneroom.com"

    const-string v6, "api4sg.aoneroom.com"

    const-string v7, "api5.aoneroom.com"

    filled-new-array {v6, v7, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 137
    const/4 v5, 0x0

    :goto_4
    const/4 v6, 0x4

    if-ge v5, v6, :cond_c

    .line 138
    aget-object v6, v4, v5

    .line 139
    invoke-virtual {p1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v7

    invoke-virtual {v7}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 140
    goto :goto_5

    .line 142
    :cond_9
    invoke-virtual {p1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v7

    invoke-virtual {v7}, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;

    move-result-object v7

    invoke-virtual {v7, v6}, Lokhttp3/HttpUrl$Builder;->host(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object v6

    invoke-virtual {v6}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object v6

    .line 143
    invoke-virtual {p1}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v7

    invoke-virtual {v7, v6}, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;

    move-result-object v6

    invoke-virtual {v6}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v6

    .line 145
    :try_start_1
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v8, 0x2

    invoke-interface {p0, v8, v7}, Lokhttp3/Interceptor$Chain;->withConnectTimeout(ILjava/util/concurrent/TimeUnit;)Lokhttp3/Interceptor$Chain;

    move-result-object v7

    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 146
    invoke-interface {v7, v8, v9}, Lokhttp3/Interceptor$Chain;->withReadTimeout(ILjava/util/concurrent/TimeUnit;)Lokhttp3/Interceptor$Chain;

    move-result-object v7

    .line 147
    invoke-interface {v7, v6}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v6

    .line 148
    nop

    .line 149
    invoke-virtual {v6}, Lokhttp3/Response;->isSuccessful()Z

    move-result v7

    if-eqz v7, :cond_b

    .line 150
    invoke-virtual {v6, v0, v1}, Lokhttp3/Response;->peekBody(J)Lokhttp3/ResponseBody;

    move-result-object v7

    invoke-virtual {v7}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v7

    .line 151
    invoke-static {v7}, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->streamKind(Ljava/lang/String;)I

    move-result v9

    .line 152
    if-eq v9, v8, :cond_a

    if-nez v3, :cond_b

    const/4 v8, 0x1

    if-ne v9, v8, :cond_b

    .line 153
    :cond_a
    invoke-virtual {p2}, Lokhttp3/Response;->close()V

    .line 154
    nop

    .line 155
    nop

    .line 156
    move-object p2, v6

    move-object v2, v7

    goto :goto_6

    .line 159
    :cond_b
    invoke-virtual {v6}, Lokhttp3/Response;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 161
    goto :goto_5

    .line 160
    :catch_0
    move-exception v6

    .line 137
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 165
    :cond_c
    :goto_6
    invoke-static {v2}, Lcom/mymovie/playbackfix/H5StreamResolver;->hasValidPlayStreams(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_d

    .line 166
    invoke-static {p1, p2}, Lcom/mymovie/playbackfix/H5StreamResolver;->resolvePlayInfoResponse(Lokhttp3/Request;Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object p0

    return-object p0

    .line 168
    :cond_d
    return-object p2
.end method

.method private static ascii(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 238
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 239
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 240
    const/16 v3, 0x80

    if-ge v2, v3, :cond_0

    .line 241
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 243
    :cond_0
    const-string v3, "\\u"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    const/16 v3, 0xc

    :goto_1
    if-ltz v3, :cond_1

    .line 245
    ushr-int v4, v2, v3

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 244
    add-int/lit8 v3, v3, -0x4

    goto :goto_1

    .line 238
    :cond_1
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 249
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createBuild()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    sget-object v2, Lcom/mymovie/playbackfix/PlaybackRequestPatch;->RANDOM:Ljava/security/SecureRandom;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v0, v4

    .line 224
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2, v3}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 225
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 226
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "03d4b741632d136bc23e2de4c6adcdb7712f1980b619c183221801730bbd0410oneroom"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    .line 227
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x2e

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 228
    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 229
    aget-byte v3, v1, v2

    .line 230
    ushr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 231
    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 228
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 233
    :cond_0
    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static streamKind(Ljava/lang/String;)I
    .locals 6

    .line 191
    nop

    .line 193
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 194
    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 195
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v1, "streams"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 196
    :goto_0
    if-nez p0, :cond_1

    .line 197
    return v0

    .line 199
    :cond_1
    move v1, v0

    move v2, v1

    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_7

    .line 200
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 201
    if-eqz v3, :cond_6

    const-string v4, "DASH"

    const-string v5, "format"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 202
    goto :goto_3

    .line 204
    :cond_2
    const-string v4, "url"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 205
    const-string v5, "signCookie"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 206
    const-string v5, ".mpd"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 207
    goto :goto_3

    .line 209
    :cond_3
    invoke-static {v4}, Lokhttp3/HttpUrl;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v3

    .line 210
    if-nez v3, :cond_4

    .line 211
    goto :goto_3

    .line 213
    :cond_4
    const-string v4, "sacdn.hakunaymatata.com"

    invoke-virtual {v3}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v3, 0x2

    goto :goto_2

    :cond_5
    const/4 v3, 0x1

    .line 214
    :goto_2
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 199
    :cond_6
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 216
    :cond_7
    return v2

    .line 217
    :catch_0
    move-exception p0

    .line 218
    return v0
.end method
