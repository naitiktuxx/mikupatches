.class Lapp/patches/ui/PermissionsActivity$1;
.super Ljava/lang/Object;
.source "PermissionsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/PermissionsActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/PermissionsActivity;


# direct methods
.method constructor <init>(Lapp/patches/ui/PermissionsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$1;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 259
    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V

    .line 260
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$1;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {p1}, Lapp/patches/ui/PermissionsActivity;->access$000(Lapp/patches/ui/PermissionsActivity;)V

    .line 261
    return-void
.end method
