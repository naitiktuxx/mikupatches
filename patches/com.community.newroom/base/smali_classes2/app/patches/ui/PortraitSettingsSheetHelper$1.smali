.class Lapp/patches/ui/PortraitSettingsSheetHelper$1;
.super Ljava/lang/Object;
.source "PortraitSettingsSheetHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PortraitSettingsSheetHelper;->showPortraitSettings(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$overlay:Landroid/widget/FrameLayout;

.field final synthetic val$playerRoot:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lapp/patches/ui/PortraitSettingsSheetHelper$1;->val$overlay:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lapp/patches/ui/PortraitSettingsSheetHelper$1;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lapp/patches/ui/PortraitSettingsSheetHelper$1;->val$playerRoot:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 61
    iget-object v0, p0, Lapp/patches/ui/PortraitSettingsSheetHelper$1;->val$overlay:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/patches/ui/PortraitSettingsSheetHelper$1;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lapp/patches/ui/PortraitSettingsSheetHelper$1;->val$playerRoot:Landroid/view/View;

    invoke-static {v0, v1, v2}, Lapp/patches/ui/PortraitSettingsSheetHelper;->access$000(Landroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V

    .line 62
    return-void
.end method
