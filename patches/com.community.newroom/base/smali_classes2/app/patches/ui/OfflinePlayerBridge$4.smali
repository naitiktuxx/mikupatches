.class Lapp/patches/ui/OfflinePlayerBridge$4;
.super Ljava/lang/Object;
.source "OfflinePlayerBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/OfflinePlayerBridge;->attachLand(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$openSpeedClick:Landroid/view/View$OnClickListener;

.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$speedBtn:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lapp/patches/ui/OfflinePlayerBridge$4;->val$speedBtn:Landroid/view/View;

    iput-object p2, p0, Lapp/patches/ui/OfflinePlayerBridge$4;->val$openSpeedClick:Landroid/view/View$OnClickListener;

    iput-object p3, p0, Lapp/patches/ui/OfflinePlayerBridge$4;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 64
    iget-object v0, p0, Lapp/patches/ui/OfflinePlayerBridge$4;->val$speedBtn:Landroid/view/View;

    iget-object v1, p0, Lapp/patches/ui/OfflinePlayerBridge$4;->val$openSpeedClick:Landroid/view/View$OnClickListener;

    invoke-static {v0, v1}, Lapp/patches/ui/OfflinePlayerBridge;->access$000(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 65
    iget-object v0, p0, Lapp/patches/ui/OfflinePlayerBridge$4;->val$root:Landroid/view/View;

    iget-object v1, p0, Lapp/patches/ui/OfflinePlayerBridge$4;->val$root:Landroid/view/View;

    invoke-static {v1}, Lapp/patches/ui/OfflinePlayerBridge;->getSpeed(Landroid/view/View;)F

    move-result v1

    invoke-static {v0, v1}, Lapp/patches/ui/OfflinePlayerBridge;->updateSpeedLabel(Landroid/view/View;F)V

    .line 66
    return-void
.end method
