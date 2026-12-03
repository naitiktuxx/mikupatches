.class Lapp/patches/ui/JioPlayerSettingsHelper$22;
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

.field final synthetic val$subItem:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1433
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$subCtrl:Ljava/lang/Object;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$subItem:Ljava/lang/Object;

    iput-object p3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$dismissAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1436
    :try_start_0
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$subCtrl:Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 1437
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$subCtrl:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "q0"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    iget-object v3, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$subItem:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1438
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1439
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$subCtrl:Ljava/lang/Object;

    iget-object v1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$subItem:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1441
    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    .line 1442
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$22;->val$dismissAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1443
    return-void
.end method
