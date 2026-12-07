.class Lapp/patches/ui/PlayerV2FixesHelper$7;
.super Ljava/lang/Object;
.source "PlayerV2FixesHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PlayerV2FixesHelper;->attachLocalMiddleControls(Ljava/lang/Object;Landroid/view/View;)V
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

    .line 1501
    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$7;->val$layerObj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1504
    const-string v0, "local_btn_forward"

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1505
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$7;->val$layerObj:Ljava/lang/Object;

    invoke-static {v1, p1, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->onLocalSkipButtonClick(Ljava/lang/Object;Landroid/view/View;Z)V

    .line 1506
    return-void
.end method
