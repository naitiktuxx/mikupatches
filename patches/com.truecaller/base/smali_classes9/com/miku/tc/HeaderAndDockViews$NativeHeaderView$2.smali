.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$2;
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

    .line 114
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$2;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 115
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$2;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$mswitchCallsFilter(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    return-void
.end method
