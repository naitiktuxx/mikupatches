.class Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;
.super Ljava/lang/Object;
.source "PlaybackStartupOptimizer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->onRequest(Lokhttp3/Request;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ep:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$se:Ljava/lang/String;

.field final synthetic val$subjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$subjectId:Ljava/lang/String;

    iput-object p2, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$se:Ljava/lang/String;

    iput-object p4, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$ep:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 168
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 169
    iget-object v2, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$subjectId:Ljava/lang/String;

    invoke-static {v2}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->resolveDetailPathDedup(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 170
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$key:Ljava/lang/String;

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 172
    :cond_0
    iget-object v2, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$subjectId:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 173
    iget-object v3, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$subjectId:Ljava/lang/String;

    iget-object v5, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$se:Ljava/lang/String;

    iget-object v6, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$ep:Ljava/lang/String;

    iget-object v8, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$key:Ljava/lang/String;

    invoke-static/range {v3 .. v8}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->access$200(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 174
    if-eqz v2, :cond_4

    .line 175
    const-string v3, "streams"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 176
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 177
    iget-object v3, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$subjectId:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->access$300(Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v3

    .line 178
    invoke-static {}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->access$400()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;

    .line 179
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 180
    if-eqz v5, :cond_1

    iget-wide v10, v5, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    const-wide/16 v12, 0x0

    cmp-long v6, v10, v12

    if-lez v6, :cond_2

    iget-wide v5, v5, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->finishedAt:J

    sub-long/2addr v8, v5

    const-wide/32 v5, 0xea60

    cmp-long v5, v8, v5

    if-ltz v5, :cond_2

    .line 181
    :cond_1
    iget-object v5, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$subjectId:Ljava/lang/String;

    invoke-static {v2, v5, v4, v7, v3}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;->access$500(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    .line 184
    :cond_2
    const-string v2, "MikuPlayOpt"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "prefetch ready key="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$2;->val$key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ms="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 170
    :cond_3
    :goto_0
    return-void

    .line 186
    :catchall_0
    move-exception v0

    :cond_4
    :goto_1
    nop

    .line 187
    return-void
.end method
