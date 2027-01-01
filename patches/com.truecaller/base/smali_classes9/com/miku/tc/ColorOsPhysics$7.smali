.class public final synthetic Lcom/miku/tc/ColorOsPhysics$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/miku/tc/ColorOsPhysics;"
    method = "lambda$new$4"
    proto = "(Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;Landroid/view/View;Landroid/view/MotionEvent;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/miku/tc/ColorOsPhysics;

.field public final synthetic f$1:Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;


# direct methods
.method public synthetic constructor <init>(Lcom/miku/tc/ColorOsPhysics;Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/miku/tc/ColorOsPhysics$7;->f$0:Lcom/miku/tc/ColorOsPhysics;

    iput-object p2, p0, Lcom/miku/tc/ColorOsPhysics$7;->f$1:Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$7;->f$0:Lcom/miku/tc/ColorOsPhysics;

    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics$7;->f$1:Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;

    invoke-virtual {v0, v1, p1, p2}, Lcom/miku/tc/ColorOsPhysics;->lambda$new$4$com-miku-tc-ColorOsPhysics(Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
