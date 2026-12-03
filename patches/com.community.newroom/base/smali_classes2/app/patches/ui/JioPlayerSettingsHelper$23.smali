.class Lapp/patches/ui/JioPlayerSettingsHelper$23;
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


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1448
    iput-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$23;->val$dismissAction:Ljava/lang/Runnable;

    iput-object p2, p0, Lapp/patches/ui/JioPlayerSettingsHelper$23;->val$subCtrl:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1450
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$23;->val$dismissAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1452
    :try_start_0
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$23;->val$subCtrl:Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 1453
    iget-object p1, p0, Lapp/patches/ui/JioPlayerSettingsHelper$23;->val$subCtrl:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "o0"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1454
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1455
    iget-object v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$23;->val$subCtrl:Ljava/lang/Object;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1457
    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    .line 1458
    return-void
.end method
