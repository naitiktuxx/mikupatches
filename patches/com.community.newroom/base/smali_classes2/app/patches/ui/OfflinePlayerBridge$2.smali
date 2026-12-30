.class Lapp/patches/ui/OfflinePlayerBridge$2;
.super Ljava/lang/Object;
.source "OfflinePlayerBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/OfflinePlayerBridge;->attachLand(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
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

    .line 41
    iput-object p1, p0, Lapp/patches/ui/OfflinePlayerBridge$2;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 44
    iget-object p1, p0, Lapp/patches/ui/OfflinePlayerBridge$2;->val$root:Landroid/view/View;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->showLandscapeOverlay(Landroid/view/View;I)V

    .line 45
    return-void
.end method
