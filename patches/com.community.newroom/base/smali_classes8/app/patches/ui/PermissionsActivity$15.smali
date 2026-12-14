.class Lapp/patches/ui/PermissionsActivity$15;
.super Ljava/lang/Object;
.source "PermissionsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PermissionsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$SwitchRow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/PermissionsActivity;

.field final synthetic val$onClick:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Lapp/patches/ui/PermissionsActivity;Landroid/view/View$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 754
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$15;->this$0:Lapp/patches/ui/PermissionsActivity;

    iput-object p2, p0, Lapp/patches/ui/PermissionsActivity$15;->val$onClick:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 757
    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V

    .line 758
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$15;->val$onClick:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 759
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity$15;->val$onClick:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 761
    :cond_0
    return-void
.end method
