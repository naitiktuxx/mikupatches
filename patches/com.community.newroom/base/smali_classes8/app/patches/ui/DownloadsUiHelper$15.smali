.class Lapp/patches/ui/DownloadsUiHelper$15;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final mScope:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$15;->mScope:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$15;->mScope:Landroid/view/View;

    if-eqz v0, :cond_try_p1

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_have_ctx

    :cond_try_p1
    if-eqz p1, :cond_ret

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_have_ctx

    :cond_ret
    return-void

    :cond_have_ctx
    # 1. Try existing flDownloadingContainer -> tv_transfer if it has a click listener
    if-eqz v0, :cond_open_direct

    const-string v2, "flDownloadingContainer"

    const-string v3, "id"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_open_direct

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_open_direct

    const-string v4, "tv_transfer"

    invoke-static {v1, v4, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_open_direct

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_open_direct

    invoke-virtual {v2}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v3

    if-eqz v3, :cond_open_direct

    invoke-virtual {v2}, Landroid/view/View;->performClick()Z

    move-result v2

    if-eqz v2, :cond_open_direct

    return-void

    :cond_open_direct
    # 2. Fallback: open DownloadTaskControlManagerDialog directly (works from Watch/View Downloads too)
    :try_start_dlg
    const/4 v2, 0x0

    invoke-static {v2, v1}, Lapp/patches/ui/DownloadsUiHelper;->resolveFragmentActivity(Ljava/lang/Object;Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    if-nez v2, :cond_have_act

    invoke-static {}, Lcom/blankj/utilcode/util/a;->b()Landroid/app/Activity;

    move-result-object v2

    :cond_have_act
    if-eqz v2, :cond_done

    sget-object v3, Lcom/transsnet/downloader/util/d;->a:Lcom/transsnet/downloader/util/d;

    invoke-virtual {v3, v2}, Lcom/transsnet/downloader/util/d;->j(Landroid/content/Context;)Z

    move-result v3

    new-instance v4, Lcom/transsnet/downloader/dialog/DownloadTaskControlManagerDialog;

    const/4 p1, 0x0

    invoke-direct {v4, v3, p1}, Lcom/transsnet/downloader/dialog/DownloadTaskControlManagerDialog;-><init>(ZZ)V

    const-string v3, "DownloadTaskControlManagerDialog"

    invoke-virtual {v4, v2, v3}, Lcom/transsion/baseui/dialog/BaseDialog;->k0(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_dlg
    .catchall {:try_start_dlg .. :try_end_dlg} :catchall_dlg

    :catchall_dlg
    :cond_done
    return-void
.end method
