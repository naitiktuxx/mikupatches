.class Lcom/miku/tc/GlassPopupMenu$8;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu;->tryShowGlassPopupMenu(Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$item:Landroid/view/MenuItem;

.field final synthetic val$listenerObj:Ljava/lang/Object;

.field final synthetic val$menu:Landroid/view/Menu;


# direct methods
.method constructor <init>(Landroid/view/MenuItem;Landroid/app/Activity;Ljava/lang/Object;Landroid/view/Menu;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 466
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$item:Landroid/view/MenuItem;

    iput-object p2, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$listenerObj:Ljava/lang/Object;

    iput-object p4, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$menu:Landroid/view/Menu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 470
    :try_start_0
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$item:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 471
    const v1, 0xf4d4b77

    if-ne v0, v1, :cond_0

    .line 472
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/miku/tc/GlassPopupMenu;->openFavoritesTab(Landroid/app/Activity;)Z

    .line 473
    return-void

    .line 475
    :cond_0
    const v1, 0xf4d4b78

    if-ne v0, v1, :cond_1

    .line 476
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/miku/tc/GlassPopupMenu;->openProfile(Landroid/app/Activity;)Z

    .line 477
    return-void

    .line 479
    :cond_1
    iget-object v1, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$listenerObj:Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 480
    iget-object v1, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$listenerObj:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "onMenuItemClick"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Landroid/view/MenuItem;

    aput-object v5, v4, v2

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 481
    iget-object v3, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$listenerObj:Ljava/lang/Object;

    iget-object v4, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$item:Landroid/view/MenuItem;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 482
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 484
    :cond_2
    iget-object v1, p0, Lcom/miku/tc/GlassPopupMenu$8;->val$menu:Landroid/view/Menu;

    invoke-interface {v1, v0, v2}, Landroid/view/Menu;->performIdentifierAction(II)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 485
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 486
    return-void
.end method
