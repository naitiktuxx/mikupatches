.class Lapp/patches/ui/DownloadsUiHelper$1;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->injectMainChrome(Landroid/view/ViewGroup;Landroid/app/Activity;ZLandroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$ivBack:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$1;->val$ivBack:Landroid/view/View;

    iput-object p2, p0, Lapp/patches/ui/DownloadsUiHelper$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 238
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$1;->val$ivBack:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$1;->val$ivBack:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 239
    return-void

    .line 241
    :cond_0
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$1;->val$act:Landroid/app/Activity;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$1;->val$act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 242
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$1;->val$act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 244
    :cond_1
    return-void
.end method
