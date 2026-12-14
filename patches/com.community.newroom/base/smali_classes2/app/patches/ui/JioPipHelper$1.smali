.class Lapp/patches/ui/JioPipHelper$1;
.super Landroid/content/BroadcastReceiver;
.source "JioPipHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPipHelper;->registerActivity(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 113
    iput-object p1, p0, Lapp/patches/ui/JioPipHelper$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 116
    if-nez p2, :cond_3

    return-void

    .line 117
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 118
    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 119
    iget-object p1, p0, Lapp/patches/ui/JioPipHelper$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lapp/patches/ui/JioPipHelper;->-$$Nest$smhandleScreenOff(Landroid/app/Activity;)V

    goto :goto_29

    .line 120
    :cond_15
    const-string v0, "miku_pip_action_control"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    .line 121
    const-string p1, "control_type"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 122
    iget-object p2, p0, Lapp/patches/ui/JioPipHelper$1;->val$activity:Landroid/app/Activity;

    invoke-static {p2, p1}, Lapp/patches/ui/JioPipHelper;->-$$Nest$smhandlePipControl(Landroid/app/Activity;I)V

    .line 124
    :cond_29
    :goto_29
    return-void
.end method
