.class Lapp/patches/ui/PlayerV2FixesHelper$11;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->refreshLocalEpisodeNav(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$layerObj:Ljava/lang/Object;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1687
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$11;->val$layerObj:Ljava/lang/Object;

    iput-object p2, p0, Lapp/patches/ui/PlayerV2FixesHelper$11;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1690
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$11;->val$layerObj:Ljava/lang/Object;

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$11;->val$root:Landroid/view/View;

    invoke-static {v0, v1}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalEpisodeNav(Ljava/lang/Object;Landroid/view/View;)V

    .line 1691
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$11;->val$root:Landroid/view/View;

    invoke-static {v0}, Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalHeaderAllButton(Landroid/view/View;)V

    .line 1692
    return-void
.end method
