.class Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;
.super Ljava/lang/Object;
.source "PlaybackStartupOptimizer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->getOrFetchCaptions(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$capKey:Ljava/lang/String;

.field final synthetic val$detailPath:Ljava/lang/String;

.field final synthetic val$fresh:Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

.field final synthetic val$referer:Ljava/lang/String;

.field final synthetic val$streams:Lorg/json/JSONArray;

.field final synthetic val$subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 298
    iput-object p1, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$streams:Lorg/json/JSONArray;

    iput-object p2, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$subjectId:Ljava/lang/String;

    iput-object p3, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$detailPath:Ljava/lang/String;

    iput-object p4, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$referer:Ljava/lang/String;

    iput-object p5, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$fresh:Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    iput-object p6, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$capKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 302
    :try_start_0
    iget-object v0, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$streams:Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$subjectId:Ljava/lang/String;

    iget-object v2, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$detailPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$referer:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/mymovie/playbackfix/H5StreamResolver;->fetchCaptionsForStreams(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 303
    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 304
    :cond_0
    iget-object v1, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$fresh:Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    iput-object v0, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->value:Ljava/lang/Object;

    .line 305
    iget-object v0, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$fresh:Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 306
    :catchall_0
    move-exception v0

    .line 307
    :try_start_1
    invoke-static {}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$capKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$fresh:Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 309
    :goto_0
    iget-object v0, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$fresh:Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    iget-object v0, v0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 310
    nop

    .line 311
    return-void

    .line 309
    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$3;->val$fresh:Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    iget-object v1, v1, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 310
    throw v0
.end method
