.class Lapp/patches/ui/PlayerV2FixesHelper$6;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->styleLocalActionExtension(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1452
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$6;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1455
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$6;->val$root:Landroid/view/View;

    const-string v1, "tv_download"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1456
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 1457
    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "Downloaded"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1459
    :cond_0
    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->access$1100(Landroid/view/View;)V

    .line 1460
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$6;->val$root:Landroid/view/View;

    const-string v1, "tv_share"

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->findByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->access$1100(Landroid/view/View;)V

    .line 1461
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$6;->val$root:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->neutralizeLocalHeaderDescription(Landroid/view/View;)V

    .line 1462
    return-void
.end method
