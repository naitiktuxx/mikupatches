.class final Lapp/patches/ui/PermissionsActivity$SwitchRow;
.super Ljava/lang/Object;
.source "PermissionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PermissionsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SwitchRow"
.end annotation


# instance fields
.field final root:Landroid/view/View;

.field final toggle:Lapp/patches/ui/MikuSwitchView;


# direct methods
.method constructor <init>(Landroid/view/View;Lapp/patches/ui/MikuSwitchView;)V
    .locals 0

    .line 839
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 840
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    .line 841
    iput-object p2, p0, Lapp/patches/ui/PermissionsActivity$SwitchRow;->toggle:Lapp/patches/ui/MikuSwitchView;

    .line 842
    return-void
.end method
