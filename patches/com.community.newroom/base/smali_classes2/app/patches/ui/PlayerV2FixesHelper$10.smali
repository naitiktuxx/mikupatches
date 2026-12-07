.class Lapp/patches/ui/PlayerV2FixesHelper$10;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->syncLocalEpisodeNav(Ljava/lang/Object;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$layerObj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1665
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$10;->val$layerObj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1668
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$10;->val$layerObj:Ljava/lang/Object;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->access$1300(Ljava/lang/Object;I)V

    .line 1669
    return-void
.end method
