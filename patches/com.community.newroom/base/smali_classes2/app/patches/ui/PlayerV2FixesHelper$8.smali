.class Lapp/patches/ui/PlayerV2FixesHelper$8;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->attachLocalMiddleControls(Ljava/lang/Object;Landroid/view/View;)V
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

    .line 1514
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$8;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1517
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$8;->val$root:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalHeaderAllButton(Landroid/view/View;)V

    .line 1518
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$8;->val$root:Landroid/view/View;

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$8;->val$root:Landroid/view/View;

    invoke-static {v1}, Lapp/patches/ui/PlayerV2FixesHelper;->access$1200(Landroid/view/View;)Z

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PlayerV2FixesHelper;->syncDimOverlay(Landroid/view/View;ZZ)V

    .line 1519
    return-void
.end method
