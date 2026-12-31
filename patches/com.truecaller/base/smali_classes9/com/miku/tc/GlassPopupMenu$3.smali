.class Lcom/miku/tc/GlassPopupMenu$3;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu;->triggerContactsMoreMenu(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$item:Landroid/view/MenuItem;

.field final synthetic val$menu:Landroid/view/Menu;

.field final synthetic val$toolbar:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$toolbar:Landroid/view/View;

    iput-object p3, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$menu:Landroid/view/Menu;

    iput-object p4, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$item:Landroid/view/MenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 185
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$toolbar:Landroid/view/View;

    iget-object v2, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$menu:Landroid/view/Menu;

    iget-object v3, p0, Lcom/miku/tc/GlassPopupMenu$3;->val$item:Landroid/view/MenuItem;

    invoke-static {v0, v1, v2, v3}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$sminvokeContactsToolbarItem(Landroid/app/Activity;Landroid/view/View;Landroid/view/Menu;Landroid/view/MenuItem;)V

    return-void
.end method
