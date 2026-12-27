.class Lapp/patches/ui/DownloadsUiHelper$3;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->setupFileManager(Ljava/lang/Object;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appBar:Landroid/view/View;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$isPanelActivity:Z


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 345
    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$3;->val$appBar:Landroid/view/View;

    iput-object p2, p0, Lapp/patches/ui/DownloadsUiHelper$3;->val$ctx:Landroid/content/Context;

    iput-boolean p3, p0, Lapp/patches/ui/DownloadsUiHelper$3;->val$isPanelActivity:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 349
    invoke-static {}, Lapp/patches/ui/DownloadsPerfHelper;->isScrolling()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$3;->val$appBar:Landroid/view/View;

    iget-object p2, p0, Lapp/patches/ui/DownloadsUiHelper$3;->val$ctx:Landroid/content/Context;

    iget-boolean p3, p0, Lapp/patches/ui/DownloadsUiHelper$3;->val$isPanelActivity:Z

    invoke-static {p1, p2, p3}, Lapp/patches/ui/DownloadsUiHelper;->access$100(Landroid/view/View;Landroid/content/Context;Z)V

    .line 350
    return-void
.end method
