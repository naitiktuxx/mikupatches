.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$6;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 231
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$6;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 233
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$6;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetsearchMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    move-result-object v0

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$6;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetsearchBtn(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->applyTo(Landroid/view/View;FFF)V

    .line 234
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$6;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetsearchBtn(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->invalidate()V

    .line 235
    return-void
.end method
