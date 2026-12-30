.class public final Lcom/mymovie/playbackfix/H5ProxyWorker;
.super Ljava/lang/Object;
.source "H5ProxyWorker.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"


# instance fields
.field private final client:Lokhttp3/OkHttpClient;

.field private final socket:Ljava/net/Socket;


# direct methods
.method public constructor <init>(Ljava/net/Socket;Lokhttp3/OkHttpClient;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    .line 26
    iput-object p2, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->client:Lokhttp3/OkHttpClient;

    .line 27
    return-void
.end method

.method private executeUpstream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_try
    const/4 v2, 0x2

    if-ge v1, v2, :cond_ret_null

    .line 140
    :try_start_0
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 141
    invoke-virtual {v2, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    .line 142
    invoke-virtual {v2, v3, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 143
    if-eqz p3, :cond_0

    .line 144
    const-string v3, "Referer"

    invoke-virtual {v2, v3, p3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 146
    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 147
    const-string v3, "Range"

    invoke-virtual {v2, v3, p2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 149
    :cond_1
    iget-object v3, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v3, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v6, v3, v5

    move-object v3, p1

    move-object v4, p3

    move v5, v2

    move-object v8, p2

    invoke-static/range {v3 .. v8}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->recordProxyResult(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V

    const/16 v3, 0x1ad

    if-eq v2, v3, :cond_retry_resp

    const/16 v3, 0x1f4

    if-lt v2, v3, :cond_ret_resp

    const/16 v3, 0x1f8

    if-gt v2, v3, :cond_ret_resp

    :cond_retry_resp
    const/4 v3, 0x1

    if-ge v1, v3, :cond_ret_resp

    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    const/4 v0, 0x0

    goto :goto_sleep

    :cond_ret_resp
    return-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    :catchall_0
    move-exception v2

    if-eqz v0, :cond_skip_close

    :try_start_c
    invoke-virtual {v0}, Lokhttp3/Response;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    :catchall_c
    const/4 v0, 0x0

    :cond_skip_close
    :goto_sleep
    const/4 v2, 0x1

    if-ge v1, v2, :cond_next_try

    add-int/lit8 v2, v1, 0x1

    mul-int/lit16 v2, v2, 0x64

    int-to-long v2, v2

    :try_start_s
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_s
    .catch Ljava/lang/InterruptedException; {:try_start_s .. :try_end_s} :catch_int

    goto :goto_next_try

    :catch_int
    move-exception p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    return-object v0

    :cond_next_try
    :goto_next_try
    add-int/lit8 v1, v1, 0x1

    goto :goto_try

    :cond_ret_null
    return-object v0
.end method

.method private static extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/16 v0, 0x3f

    const/4 v1, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_3

    aget-object v2, p0, v0

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-static {p0, p1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    :cond_3
    :goto_1
    return-object v1
.end method

.method private executeWithRefresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;
    .locals 6

    invoke-static {p2}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->getPreferredReferer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p2, p3, v5}, Lcom/mymovie/playbackfix/H5ProxyWorker;->executeUpstream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    const/16 v1, 0x193

    const/16 v2, 0x1ad

    if-eqz v0, :cond_try_ref2

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v3

    if-eq v3, v2, :cond_ref2

    if-ne v3, v1, :cond_check_ref3

    :cond_ref2
    if-eqz v0, :cond_skip_c1

    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    :cond_skip_c1
    invoke-static {v5}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->getFallbackReferer1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, p3, v0}, Lcom/mymovie/playbackfix/H5ProxyWorker;->executeUpstream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    :cond_try_ref2
    :cond_check_ref3
    if-eqz v0, :cond_try_refresh

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v3

    if-eq v3, v2, :cond_ref3

    if-ne v3, v1, :cond_check_expired

    :cond_ref3
    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    const/4 v0, 0x0

    invoke-direct {p0, p2, p3, v0}, Lcom/mymovie/playbackfix/H5ProxyWorker;->executeUpstream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v0

    :cond_check_expired
    if-eqz v0, :cond_try_refresh

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v2

    if-eq v2, v1, :cond_try_refresh

    const/16 v1, 0x194

    if-eq v2, v1, :cond_try_refresh

    const/16 v1, 0x19a

    if-ne v2, v1, :cond_done

    :cond_try_refresh
    const-string v1, "sid"

    invoke-static {p1, v1}, Lcom/mymovie/playbackfix/H5ProxyWorker;->extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_done

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_done

    const-string v2, "se"

    invoke-static {p1, v2}, Lcom/mymovie/playbackfix/H5ProxyWorker;->extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ep"

    invoke-static {p1, v3}, Lcom/mymovie/playbackfix/H5ProxyWorker;->extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "r"

    invoke-static {p1, v4}, Lcom/mymovie/playbackfix/H5ProxyWorker;->extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, v3, p1}, Lcom/mymovie/playbackfix/H5StreamResolver;->refreshDownloadUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_done

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_done

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_done

    if-eqz v0, :cond_skip_c2

    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    :cond_skip_c2
    const-string p2, "https://h5.aoneroom.com/"

    invoke-direct {p0, p1, p3, p2}, Lcom/mymovie/playbackfix/H5ProxyWorker;->executeUpstream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object p2

    if-eqz p2, :cond_retry_ref1

    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v1, 0x193

    if-ne v0, v1, :cond_return_new

    invoke-virtual {p2}, Lokhttp3/Response;->close()V

    :cond_retry_ref1
    const-string p2, "https://123movienow.cc/"

    invoke-direct {p0, p1, p3, p2}, Lcom/mymovie/playbackfix/H5ProxyWorker;->executeUpstream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object p2

    :cond_return_new
    return-object p2

    :cond_done
    return-object v0
.end method

.method private static extractTargetUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 157
    const/16 v0, 0x3f

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 158
    if-gez v0, :cond_0

    .line 159
    return-object v1

    .line 161
    :cond_0
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 162
    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 163
    const/4 v0, 0x0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_2

    .line 164
    aget-object v2, p0, v0

    .line 165
    const-string v3, "u="

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 166
    const/4 p0, 0x2

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 163
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 170
    :cond_2
    goto :goto_1

    .line 169
    :catchall_0
    move-exception p0

    .line 171
    :goto_1
    return-object v1
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 175
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 177
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    .line 178
    const/16 v3, 0xa

    if-ne v1, v3, :cond_1

    .line 179
    goto :goto_1

    .line 181
    :cond_1
    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 182
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 185
    :cond_2
    :goto_1
    if-ne v1, v2, :cond_3

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-nez p0, :cond_3

    .line 186
    const/4 p0, 0x0

    return-object p0

    .line 188
    :cond_3
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0
.end method

.method private static writeError(Ljava/io/OutputStream;ILjava/lang/String;)V
    .locals 2

    .line 193
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\r\nContent-Length: 0\r\nConnection: close\r\n\r\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 194
    sget-object p2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 195
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    goto :goto_0

    .line 196
    :catchall_0
    move-exception p0

    .line 198
    :goto_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 32
    const-string v0, "\r\n"

    :try_start_0
    iget-object v1, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    const/16 v2, 0x7530

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 33
    new-instance v1, Ljava/io/BufferedInputStream;

    iget-object v2, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/16 v3, 0x2000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 34
    iget-object v2, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 36
    invoke-static {v1}, Lcom/mymovie/playbackfix/H5ProxyWorker;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    .line 37
    if-eqz v3, :cond_15

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_8

    .line 41
    :cond_0
    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 42
    array-length v4, v3

    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    .line 43
    const-string v0, "Bad Request"

    const/16 v1, 0x190

    invoke-static {v2, v1, v0}, Lcom/mymovie/playbackfix/H5ProxyWorker;->writeError(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 132
    :try_start_1
    iget-object v0, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 134
    goto :goto_0

    .line 133
    :catchall_0
    move-exception v0

    .line 44
    :goto_0
    return-void

    .line 46
    :cond_1
    const/4 v4, 0x0

    :try_start_2
    aget-object v5, v3, v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 47
    const/4 v6, 0x1

    aget-object v3, v3, v6

    .line 49
    const/4 v6, 0x0

    move-object v7, v6

    .line 51
    :goto_1
    invoke-static {v1}, Lcom/mymovie/playbackfix/H5ProxyWorker;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v8

    .line 52
    if-eqz v8, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 53
    goto :goto_2

    .line 55
    :cond_2
    const/16 v9, 0x3a

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 56
    if-lez v9, :cond_3

    .line 57
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 58
    const-string v11, "range"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 59
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 62
    :cond_3
    goto :goto_1

    .line 64
    :cond_4
    :goto_2
    move-object v6, v3

    invoke-static {v3}, Lcom/mymovie/playbackfix/H5ProxyWorker;->extractTargetUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 65
    if-eqz v1, :cond_14

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    goto/16 :goto_6

    .line 70
    :cond_5
    const-string v3, "HEAD"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 71
    invoke-direct {p0, v6, v1, v7}, Lcom/mymovie/playbackfix/H5ProxyWorker;->executeWithRefresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response;

    move-result-object v5

    .line 81
    if-nez v5, :cond_a

    .line 82
    const-string v0, "Bad Gateway"

    const/16 v1, 0x1f6

    invoke-static {v2, v1, v0}, Lcom/mymovie/playbackfix/H5ProxyWorker;->writeError(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 132
    :try_start_3
    iget-object v0, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 134
    goto :goto_3

    .line 133
    :catchall_1
    move-exception v0

    .line 83
    :goto_3
    return-void

    .line 87
    :cond_a
    :try_start_4
    invoke-virtual {v5}, Lokhttp3/Response;->code()I

    move-result v1

    .line 88
    invoke-virtual {v5}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v6

    .line 89
    if-eqz v6, :cond_b

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_d

    .line 90
    :cond_b
    const/16 v6, 0xce

    if-ne v1, v6, :cond_c

    const-string v6, "Partial Content"

    goto :goto_4

    :cond_c
    const-string v6, "OK"

    .line 92
    :cond_d
    :goto_4
    const-string v7, "Content-Type"

    invoke-virtual {v5, v7}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 93
    if-eqz v7, :cond_e

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_f

    .line 94
    :cond_e
    const-string v7, "video/mp4"

    .line 96
    :cond_f
    const-string v8, "Content-Range"

    invoke-virtual {v5, v8}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 97
    const-string v9, "Content-Length"

    invoke-virtual {v5, v9}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 99
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 100
    const-string v11, "HTTP/1.1 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v11, 0x20

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    const-string v1, "Content-Type: "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v1, "Accept-Ranges: bytes\r\n"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    if-eqz v8, :cond_10

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10

    .line 104
    const-string v1, "Content-Range: "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    :cond_10
    if-eqz v9, :cond_11

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    .line 107
    const-string v1, "Content-Length: "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    :cond_11
    const-string v0, "Connection: close\r\n\r\n"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 112
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 114
    if-nez v3, :cond_13

    .line 115
    invoke-virtual {v5}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    .line 116
    if-eqz v0, :cond_13

    .line 117
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    .line 118
    const/high16 v1, 0x20000

    new-array v1, v1, [B

    .line 120
    :goto_5
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v6, -0x1

    if-eq v3, v6, :cond_12

    .line 121
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_5

    .line 123
    :cond_12
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 127
    :cond_13
    :try_start_5
    invoke-virtual {v5}, Lokhttp3/Response;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 128
    nop

    .line 132
    :try_start_6
    iget-object v0, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_a

    .line 127
    :catchall_2
    move-exception v0

    :try_start_7
    invoke-virtual {v5}, Lokhttp3/Response;->close()V

    .line 128
    throw v0

    .line 66
    :cond_14
    :goto_6
    const-string v0, "Not Found"

    const/16 v1, 0x194

    invoke-static {v2, v1, v0}, Lcom/mymovie/playbackfix/H5ProxyWorker;->writeError(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 132
    :try_start_8
    iget-object v0, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 134
    goto :goto_7

    .line 133
    :catchall_3
    move-exception v0

    .line 67
    :goto_7
    return-void

    .line 132
    :cond_15
    :goto_8
    :try_start_9
    iget-object v0, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 134
    goto :goto_9

    .line 133
    :catchall_4
    move-exception v0

    .line 38
    :goto_9
    return-void

    .line 129
    :catchall_5
    move-exception v0

    .line 132
    :try_start_a
    iget-object v0, p0, Lcom/mymovie/playbackfix/H5ProxyWorker;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 134
    :goto_a
    goto :goto_b

    .line 133
    :catchall_6
    move-exception v0

    .line 135
    nop

    .line 136
    :goto_b
    return-void
.end method
