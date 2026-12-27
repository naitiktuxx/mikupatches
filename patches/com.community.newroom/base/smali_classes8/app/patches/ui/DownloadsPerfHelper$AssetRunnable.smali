.class Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;
.super Ljava/lang/Object;
.source "DownloadsPerfHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsPerfHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AssetRunnable"
.end annotation


# instance fields
.field private final appCtx:Landroid/content/Context;

.field private final assetPath:Ljava/lang/String;

.field private final iv:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->appCtx:Landroid/content/Context;

    iput-object p2, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->iv:Landroid/widget/ImageView;

    iput-object p3, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->assetPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->assetPath:Ljava/lang/String;

    invoke-static {v0}, Lapp/patches/ui/DownloadsPerfHelper;->getCachedAssetBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->appCtx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    iget-object v3, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->assetPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->assetPath:Ljava/lang/String;

    invoke-static {v2, v0}, Lapp/patches/ui/DownloadsPerfHelper;->putCachedAssetBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_1
    throw v0

    :catch_0
    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    :cond_0
    :goto_1
    new-instance v1, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;

    iget-object v2, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->iv:Landroid/widget/ImageView;

    iget-object v3, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetRunnable;->assetPath:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v0}, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;-><init>(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-static {v1}, Lapp/patches/ui/DownloadsPerfHelper;->postMain(Ljava/lang/Runnable;)V

    return-void
.end method
