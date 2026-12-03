.class Lapp/patches/cache/CacheManagerHelper$4$1;
.super Ljava/lang/Object;
.source "CacheManagerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/cache/CacheManagerHelper$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/cache/CacheManagerHelper$4;

.field final synthetic val$size:J


# direct methods
.method constructor <init>(Lapp/patches/cache/CacheManagerHelper$4;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lapp/patches/cache/CacheManagerHelper$4$1;->this$0:Lapp/patches/cache/CacheManagerHelper$4;

    iput-wide p2, p0, Lapp/patches/cache/CacheManagerHelper$4$1;->val$size:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 162
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$4$1;->this$0:Lapp/patches/cache/CacheManagerHelper$4;

    iget-object v0, v0, Lapp/patches/cache/CacheManagerHelper$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$4$1;->this$0:Lapp/patches/cache/CacheManagerHelper$4;

    iget-object v0, v0, Lapp/patches/cache/CacheManagerHelper$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 166
    :cond_0
    :try_start_0
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$4$1;->this$0:Lapp/patches/cache/CacheManagerHelper$4;

    iget-object v0, v0, Lapp/patches/cache/CacheManagerHelper$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "onCacheSizeComputed"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 167
    iget-object v1, p0, Lapp/patches/cache/CacheManagerHelper$4$1;->this$0:Lapp/patches/cache/CacheManagerHelper$4;

    iget-object v1, v1, Lapp/patches/cache/CacheManagerHelper$4;->val$activity:Landroid/app/Activity;

    iget-wide v2, p0, Lapp/patches/cache/CacheManagerHelper$4$1;->val$size:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    goto :goto_0

    .line 168
    :catchall_0
    move-exception v0

    .line 170
    :goto_0
    return-void

    .line 163
    :cond_1
    :goto_1
    return-void
.end method
