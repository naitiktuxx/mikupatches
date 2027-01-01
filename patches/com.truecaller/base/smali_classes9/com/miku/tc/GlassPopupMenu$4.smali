.class Lcom/miku/tc/GlassPopupMenu$4;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 377
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$4;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 378
    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$4;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/miku/tc/GlassPopupMenu;->openFavoritesTab(Landroid/app/Activity;)Z

    return-void
.end method
