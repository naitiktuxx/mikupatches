.class Lcom/miku/tc/GlassPopupMenu$11;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$e:Lcom/miku/tc/GlassPopupMenu$Entry;

.field final synthetic val$postTarget:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/miku/tc/GlassPopupMenu$Entry;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 423
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$e:Lcom/miku/tc/GlassPopupMenu$Entry;

    iput-object p2, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$postTarget:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 426
    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smdismissActive()V

    .line 427
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$e:Lcom/miku/tc/GlassPopupMenu$Entry;

    iget-object p1, p1, Lcom/miku/tc/GlassPopupMenu$Entry;->action:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 428
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$postTarget:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$postTarget:Landroid/view/View;

    iget-object v0, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$e:Lcom/miku/tc/GlassPopupMenu$Entry;

    iget-object v0, v0, Lcom/miku/tc/GlassPopupMenu$Entry;->action:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 429
    :cond_0
    iget-object p1, p0, Lcom/miku/tc/GlassPopupMenu$11;->val$e:Lcom/miku/tc/GlassPopupMenu$Entry;

    iget-object p1, p1, Lcom/miku/tc/GlassPopupMenu$Entry;->action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 431
    :cond_1
    :goto_0
    return-void
.end method
