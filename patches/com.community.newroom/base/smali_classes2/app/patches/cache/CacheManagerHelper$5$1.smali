.class Lapp/patches/cache/CacheManagerHelper$5$1;
.super Ljava/lang/Object;
.source "CacheManagerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/cache/CacheManagerHelper$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/cache/CacheManagerHelper$5;


# direct methods
.method constructor <init>(Lapp/patches/cache/CacheManagerHelper$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lapp/patches/cache/CacheManagerHelper$5$1;->this$0:Lapp/patches/cache/CacheManagerHelper$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 192
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$5$1;->this$0:Lapp/patches/cache/CacheManagerHelper$5;

    iget-object v0, v0, Lapp/patches/cache/CacheManagerHelper$5;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$5$1;->this$0:Lapp/patches/cache/CacheManagerHelper$5;

    iget-object v0, v0, Lapp/patches/cache/CacheManagerHelper$5;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 196
    :cond_0
    :try_start_0
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$5$1;->this$0:Lapp/patches/cache/CacheManagerHelper$5;

    iget-object v0, v0, Lapp/patches/cache/CacheManagerHelper$5;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "onCacheCleared"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 197
    iget-object v1, p0, Lapp/patches/cache/CacheManagerHelper$5$1;->this$0:Lapp/patches/cache/CacheManagerHelper$5;

    iget-object v1, v1, Lapp/patches/cache/CacheManagerHelper$5;->val$activity:Landroid/app/Activity;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    goto :goto_0

    .line 198
    :catchall_0
    move-exception v0

    .line 200
    :goto_0
    return-void

    .line 193
    :cond_1
    :goto_1
    return-void
.end method
