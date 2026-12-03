.class Lapp/patches/ui/JioPlayerSettingsHelper$20;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;->populateAudioSection(Landroid/content/Context;Landroid/view/View;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dismissAction:Ljava/lang/Runnable;

.field final synthetic val$dub:Ljava/lang/Object;

.field final synthetic val$dubs:Ljava/util/List;

.field final synthetic val$playerRoot:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1360
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dubs:Ljava/util/List;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dub:Ljava/lang/Object;

    iput-object p3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$playerRoot:Landroid/view/View;

    iput-object p4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dismissAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 1363
    :try_start_0
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dubs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1364
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setSelected"

    new-array v5, v2, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1365
    iget-object v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dub:Ljava/lang/Object;

    if-ne v0, v4, :cond_0

    move v1, v2

    :cond_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1366
    goto :goto_0

    .line 1367
    :cond_1
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$playerRoot:Landroid/view/View;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "b1"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    iget-object v4, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$playerRoot:Landroid/view/View;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v3, v1

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dub:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-virtual {p1, v0, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1368
    invoke-virtual {p1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1369
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$playerRoot:Landroid/view/View;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dub:Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1370
    :catchall_0
    move-exception p1

    :goto_1
    nop

    .line 1371
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$20;->val$dismissAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1372
    return-void
.end method
