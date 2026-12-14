.class Lapp/patches/ui/PermissionsActivity$5;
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

    .line 333
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$5;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 336
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$5;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/16 v0, 0x1006

    invoke-static {p1, v0}, Lapp/patches/ui/PermissionsHelper;->requestOrOpenNotifications(Landroid/app/Activity;I)V

    .line 337
    return-void
.end method
