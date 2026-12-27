.class Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;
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
    name = "AssetUiRunnable"
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final iv:Landroid/widget/ImageView;

.field private final key:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->iv:Landroid/widget/ImageView;

    iput-object p2, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->key:Ljava/lang/String;

    iput-object p3, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->bmp:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->iv:Landroid/widget/ImageView;

    const v1, 0x5f4d4c41

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->iv:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$AssetUiRunnable;->iv:Landroid/widget/ImageView;

    sget v1, Lcom/transsion/baseui/R$mipmap;->ic_default_video:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method
