.class Lapp/patches/ui/PermissionsActivity$6;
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

    .line 348
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$6;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 351
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$6;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result p1

    .line 352
    xor-int/lit8 v0, p1, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$6;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isSystemNotificationsEnabled(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 353
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$6;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/16 v1, 0x1006

    invoke-static {p1, v1}, Lapp/patches/ui/PermissionsHelper;->requestOrOpenNotifications(Landroid/app/Activity;I)V

    .line 355
    :cond_0
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$6;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {p1, v0}, Lapp/patches/ui/PermissionsHelper;->setMasterNotificationsEnabled(Landroid/content/Context;Z)V

    .line 356
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$6;->this$0:Lapp/patches/ui/PermissionsActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lapp/patches/ui/PermissionsActivity;->access$100(Lapp/patches/ui/PermissionsActivity;Z)V

    .line 357
    return-void
.end method
