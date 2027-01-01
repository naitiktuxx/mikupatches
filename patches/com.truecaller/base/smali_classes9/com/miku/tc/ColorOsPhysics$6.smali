.class public final synthetic Lcom/miku/tc/ColorOsPhysics$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/miku/tc/ColorOsPhysics;"
    method = "onDock"
    proto = "(Landroid/view/View;Landroid/view/MotionEvent;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/miku/tc/ColorOsPhysics;


# direct methods
.method public synthetic constructor <init>(Lcom/miku/tc/ColorOsPhysics;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/miku/tc/ColorOsPhysics$6;->f$0:Lcom/miku/tc/ColorOsPhysics;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$6;->f$0:Lcom/miku/tc/ColorOsPhysics;

    invoke-static {v0, p1, p2}, Lcom/miku/tc/ColorOsPhysics;->$r8$lambda$U85d7WcQCPnyAj5MckJ--f4fBRA(Lcom/miku/tc/ColorOsPhysics;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
