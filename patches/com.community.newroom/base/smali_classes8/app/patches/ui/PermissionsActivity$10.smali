.class Lapp/patches/ui/PermissionsActivity$10;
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

    .line 422
    iput-object p1, p0, Lapp/patches/ui/PermissionsActivity$10;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 425
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$10;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {p1}, Lapp/patches/ui/PermissionsHelper;->isNotificationWidgetEnabled(Landroid/content/Context;)Z

    move-result p1

    .line 426
    const/4 v0, 0x1

    xor-int/2addr p1, v0

    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity$10;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {v1, p1}, Lapp/patches/ui/PermissionsHelper;->setNotificationWidgetEnabled(Landroid/content/Context;Z)V

    .line 427
    iget-object p1, p0, Lapp/patches/ui/PermissionsActivity$10;->this$0:Lapp/patches/ui/PermissionsActivity;

    invoke-static {p1, v0}, Lapp/patches/ui/PermissionsActivity;->access$100(Lapp/patches/ui/PermissionsActivity;Z)V

    .line 428
    return-void
.end method
