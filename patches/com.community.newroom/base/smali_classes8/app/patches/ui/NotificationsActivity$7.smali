.class Lapp/patches/ui/NotificationsActivity$7;
.super Ljava/lang/Object;
.source "NotificationsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/NotificationsActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/patches/ui/NotificationsActivity;


# direct methods
.method constructor <init>(Lapp/patches/ui/NotificationsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 387
    iput-object p1, p0, Lapp/patches/ui/NotificationsActivity$7;->this$0:Lapp/patches/ui/NotificationsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 390
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$7;->this$0:Lapp/patches/ui/NotificationsActivity;

    invoke-static {v0, p1}, Lapp/patches/ui/NotificationsActivity;->-$$Nest$mtriggerHaptic(Lapp/patches/ui/NotificationsActivity;Landroid/view/View;)V

    .line 391
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity$7;->this$0:Lapp/patches/ui/NotificationsActivity;

    const-string v0, "isMasterNotificationsEnabled"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lapp/patches/ui/NotificationsActivity;->-$$Nest$mcallPermBool(Lapp/patches/ui/NotificationsActivity;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 392
    :cond_0
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity$7;->this$0:Lapp/patches/ui/NotificationsActivity;

    const-string v0, "isNotificationWidgetEnabled"

    invoke-static {p1, v0, v1}, Lapp/patches/ui/NotificationsActivity;->-$$Nest$mcallPermBool(Lapp/patches/ui/NotificationsActivity;Ljava/lang/String;Z)Z

    move-result p1

    .line 393
    xor-int/2addr p1, v1

    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$7;->this$0:Lapp/patches/ui/NotificationsActivity;

    const-string v2, "setNotificationWidgetEnabled"

    invoke-static {v0, v2, p1}, Lapp/patches/ui/NotificationsActivity;->-$$Nest$mcallPermSetBool(Lapp/patches/ui/NotificationsActivity;Ljava/lang/String;Z)V

    .line 394
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity$7;->this$0:Lapp/patches/ui/NotificationsActivity;

    invoke-static {p1, v1}, Lapp/patches/ui/NotificationsActivity;->-$$Nest$mrefreshAllStates(Lapp/patches/ui/NotificationsActivity;Z)V

    .line 395
    return-void
.end method
