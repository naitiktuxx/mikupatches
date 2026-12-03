.class Lapp/patches/cache/CacheManagerHelper$4;
.super Ljava/lang/Object;
.source "CacheManagerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/cache/CacheManagerHelper;->refreshSettingCacheSize(Landroid/app/Activity;)V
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

    .line 155
    iput-object p1, p0, Lapp/patches/cache/CacheManagerHelper$4;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lapp/patches/cache/CacheManagerHelper$4;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 158
    iget-object v0, p0, Lapp/patches/cache/CacheManagerHelper$4;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lapp/patches/cache/CacheManagerHelper;->getCacheSizeBytes(Landroid/content/Context;)J

    move-result-wide v0

    .line 159
    invoke-static {}, Lapp/patches/cache/CacheManagerHelper;->-$$Nest$sfgetMAIN_HANDLER()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lapp/patches/cache/CacheManagerHelper$4$1;

    invoke-direct {v3, p0, v0, v1}, Lapp/patches/cache/CacheManagerHelper$4$1;-><init>(Lapp/patches/cache/CacheManagerHelper$4;J)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 172
    return-void
.end method
