.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$1;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Lcom/miku/tc/ColorOsPhysics$Spring$Out;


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

    .line 130
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$1;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(F)V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$1;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$mapplyThumbVisual(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;F)V

    return-void
.end method
