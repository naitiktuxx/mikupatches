.class Lapp/patches/ui/JioPlayerSettingsHelper$21;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->populateSubtitleSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dismissAction:Ljava/lang/Runnable;

.field final synthetic val$subCtrl:Ljava/lang/Object;

.field final synthetic val$subs:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1397
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$subCtrl:Ljava/lang/Object;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$subs:Ljava/util/List;

    iput-object p3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$dismissAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 1400
    :try_start_0
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$subCtrl:Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 1401
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$subs:Ljava/util/List;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 1402
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$subs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1403
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "l"

    new-array v5, v0, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1404
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1405
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1406
    goto :goto_0

    .line 1408
    :cond_0
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$subCtrl:Ljava/lang/Object;

    const-string v2, "H"

    const-string v3, "Off"

    invoke-static {p1, v2, v3}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$700(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1409
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$subCtrl:Ljava/lang/Object;

    const-string v2, "I"

    invoke-static {p1, v2}, Lapp/patches/ui/JioPlayerSettingsHelper;->access$800(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1410
    if-eqz p1, :cond_1

    .line 1411
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "b"

    new-array v0, v0, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v0, v1

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1412
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1415
    :catchall_0
    move-exception p1

    :cond_1
    :goto_1
    nop

    .line 1416
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$21;->val$dismissAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1417
    return-void
.end method
