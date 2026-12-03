.class Lapp/patches/cache/CacheManagerHelper$3;
.super Ljava/lang/Object;
.source "CacheManagerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/cache/CacheManagerHelper;->onTrimMemory(Landroid/content/Context;I)V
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

    .line 107
    iput-object p1, p0, Lapp/patches/cache/CacheManagerHelper$3;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 111
    :try_start_0
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lapp/patches/cache/CacheManagerHelper;->getCacheSizeBytes(Landroid/content/Context;)J

    move-result-wide v0

    .line 112
    const-wide/32 v2, 0xc800000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 113
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v0, v2, v3}, Lapp/patches/cache/CacheManagerHelper;->-$$Nest$smpruneToTarget(Landroid/content/Context;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    :cond_0
    goto :goto_0

    .line 115
    :catchall_0
    move-exception v0

    .line 117
    :goto_0
    return-void
.end method
