.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;-><init>(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    iput-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 140
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetactiveTab(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)I

    move-result p1

    .line 143
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->val$activity:Landroid/app/Activity;

    .line 140
    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    .line 141
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetmoreBtn(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/miku/tc/GlassPopupMenu;->triggerContactsMoreMenu(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_0

    .line 143
    :cond_0
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetmoreBtn(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/miku/tc/GlassPopupMenu;->triggerCallsMoreMenu(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    .line 145
    :goto_0
    return-void
.end method
