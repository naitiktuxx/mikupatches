.class Lapp/patches/cache/CacheManagerHelper$5;
.super Ljava/lang/Object;
.source "CacheManagerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/cache/CacheManagerHelper;->clearSettingCaches(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lapp/patches/cache/CacheManagerHelper$5;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lapp/patches/cache/CacheManagerHelper$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 188
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$5;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lapp/patches/cache/CacheManagerHelper;->-$$Nest$smclearAllCachesSync(Landroid/content/Context;)V

    .line 189
    invoke-static {}, Lapp/patches/cache/CacheManagerHelper;->-$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lapp/patches/cache/CacheManagerHelper$5$1;

    invoke-direct {v1, p0}, Lapp/patches/cache/CacheManagerHelper$5$1;-><init>(Lapp/patches/cache/CacheManagerHelper$5;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 202
    return-void
.end method
