.class Lapp/patches/ui/JioPlayerSettingsHelper$24;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->populateSpeedSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dismissAction:Ljava/lang/Runnable;

.field final synthetic val$playerRoot:Landroid/view/View;

.field final synthetic val$speedVal:F


# direct methods
.method constructor <init>(Landroid/view/View;FLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1468
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$playerRoot:Landroid/view/View;

    iput p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$speedVal:F

    iput-object p3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$dismissAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$playerRoot:Landroid/view/View;

    iget v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$speedVal:F

    invoke-static {p1, v0}, Lapp/patches/ui/OfflinePlayerBridge;->applySpeed(Landroid/view/View;F)Z

    move-result p1

    if-eqz p1, :cond_online_speed

    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$dismissAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_online_speed
    .line 1471
    :try_start_0
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$playerRoot:Landroid/view/View;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "setSpeed"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1472
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$playerRoot:Landroid/view/View;

    iget v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$speedVal:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1473
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 1474
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$playerRoot:Landroid/view/View;

    iget v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$speedVal:F

    invoke-static {p1, v0}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$900(Landroid/view/View;F)V

    .line 1475
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$24;->val$dismissAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1476
    return-void
.end method
