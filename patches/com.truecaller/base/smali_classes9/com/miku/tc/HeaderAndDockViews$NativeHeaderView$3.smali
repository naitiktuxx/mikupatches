.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$3;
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

    .line 125
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$3;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    iput-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 126
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$3;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$3;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetactiveTab(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/miku/tc/ModernUiHelper;->triggerSearch(Landroid/app/Activity;I)V

    return-void
.end method
