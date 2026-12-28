.class Lapp/patches/ui/NotificationsActivity$2;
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

    .line 283
    iput-object p1, p0, Lapp/patches/ui/NotificationsActivity$2;->this$0:Lapp/patches/ui/NotificationsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 286
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity$2;->this$0:Lapp/patches/ui/NotificationsActivity;

    invoke-static {v0, p1}, Lapp/patches/ui/NotificationsActivity;->-$$Nest$mtriggerHaptic(Lapp/patches/ui/NotificationsActivity;Landroid/view/View;)V

    .line 287
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity$2;->this$0:Lapp/patches/ui/NotificationsActivity;

    invoke-static {p1}, Lapp/patches/ui/NotificationsActivity;->-$$Nest$mopenSystemNotifSettings(Lapp/patches/ui/NotificationsActivity;)V

    .line 288
    return-void
.end method
