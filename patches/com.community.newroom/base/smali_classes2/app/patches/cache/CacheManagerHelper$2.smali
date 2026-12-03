.class Lapp/patches/cache/CacheManagerHelper$2;
.super Ljava/lang/Object;
.source "CacheManagerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/cache/CacheManagerHelper;->initCachePolicy(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lapp/patches/cache/CacheManagerHelper$2;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 80
    const-string v0, "last_prune_ms"

    :try_start_0
    iget-object v1, p0, Lapp/patches/cache/CacheManagerHelper$2;->val$appCtx:Landroid/content/Context;

    const-string v2, "miku_cache_mgr"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 82
    const-wide/16 v4, 0x0

    invoke-interface {v1, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 83
    sub-long v4, v2, v4

    const-wide/32 v6, 0x1499700

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    .line 84
    return-void

    .line 86
    :cond_0
    iget-object v4, p0, Lapp/patches/cache/CacheManagerHelper$2;->val$appCtx:Landroid/content/Context;

    invoke-static {v4}, Lapp/patches/cache/CacheManagerHelper;->getCacheSizeBytes(Landroid/content/Context;)J

    move-result-wide v4

    .line 87
    const-wide/32 v6, 0x19000000

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    .line 88
    iget-object v4, p0, Lapp/patches/cache/CacheManagerHelper$2;->val$appCtx:Landroid/content/Context;

    const-wide/32 v5, 0x10000000

    invoke-static {v4, v5, v6}, Lapp/patches/cache/CacheManagerHelper;->-$$Nest$smpruneToTarget(Landroid/content/Context;J)V

    .line 90
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    goto :goto_0

    .line 91
    :catchall_0
    move-exception v0

    .line 93
    :goto_0
    return-void
.end method
