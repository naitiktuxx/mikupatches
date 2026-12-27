.class Lapp/patches/ui/DownloadsUiHelper$2;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->injectMainChrome(Landroid/view/ViewGroup;Landroid/app/Activity;ZLandroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isPanelActivity:Z

.field final synthetic val$rootGroup:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 251
    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$2;->val$rootGroup:Landroid/view/ViewGroup;

    iput-boolean p2, p0, Lapp/patches/ui/DownloadsUiHelper$2;->val$isPanelActivity:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 255
    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$2;->val$rootGroup:Landroid/view/ViewGroup;

    iget-boolean p2, p0, Lapp/patches/ui/DownloadsUiHelper$2;->val$isPanelActivity:Z

    invoke-static {p1, p2}, Lapp/patches/ui/DownloadsUiHelper;->access$000(Landroid/view/ViewGroup;Z)V

    .line 256
    return-void
.end method
