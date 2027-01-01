.class final Lcom/miku/tc/GlassPopupMenu$RowHolder;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/GlassPopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RowHolder"
.end annotation


# instance fields
.field final action:Ljava/lang/Runnable;

.field final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    .line 802
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 803
    iput-object p1, p0, Lcom/miku/tc/GlassPopupMenu$RowHolder;->view:Landroid/view/View;

    .line 804
    iput-object p2, p0, Lcom/miku/tc/GlassPopupMenu$RowHolder;->action:Ljava/lang/Runnable;

    .line 805
    return-void
.end method
