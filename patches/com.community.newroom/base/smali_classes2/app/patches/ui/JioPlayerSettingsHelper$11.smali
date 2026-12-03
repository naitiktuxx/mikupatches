.class Lapp/patches/ui/JioPlayerSettingsHelper$11;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->showLandscapeOverlay(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$overlay:Landroid/widget/FrameLayout;

.field final synthetic val$rootGroup:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1046
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$11;->val$rootGroup:Landroid/view/ViewGroup;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$11;->val$overlay:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1048
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$11;->val$rootGroup:Landroid/view/ViewGroup;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$11;->val$overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1049
    return-void
.end method
