.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$7;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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


# direct methods
.method constructor <init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 237
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$7;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 240
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$7;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 241
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$7;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 243
    :cond_0
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$7;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetsearchMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 244
    const/4 p1, 0x0

    return p1
.end method
