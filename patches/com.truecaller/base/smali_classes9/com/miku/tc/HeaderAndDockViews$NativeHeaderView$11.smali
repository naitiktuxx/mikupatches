.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$11;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->switchCallsFilter(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

.field final synthetic val$missed:Z


# direct methods
.method constructor <init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V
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

    .line 370
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$11;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    iput-boolean p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$11;->val$missed:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 371
    iget-boolean v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$11;->val$missed:Z

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->setMissedOnly(Z)V

    return-void
.end method
