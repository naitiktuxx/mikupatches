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
    .locals 4

    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$15;->mScope:Landroid/view/View;

    if-nez v0, :cond_have_scope

    return-void

    :cond_have_scope
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_have_ctx

    return-void

    :cond_have_ctx
    const-string v2, "flDownloadingContainer"

    const-string v3, "id"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_find_fl

    return-void

    :cond_find_fl
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_find_transfer

    return-void

    :cond_find_transfer
    const-string v2, "tv_transfer"

    invoke-static {v1, v2, v3}, Lapp/patches/ui/DownloadsUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_click

    return-void

    :cond_click
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_done

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_done
    return-void
.end method
