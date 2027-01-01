.class Lcom/miku/tc/GlassPopupMenu$1;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu;->addFavoritesMenuItem(Landroid/content/Context;Landroid/view/Menu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 0

    .line 272
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$1;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/miku/tc/GlassPopupMenu;->openFavoritesTab(Landroid/app/Activity;)Z

    move-result p1

    return p1
.end method
