.class public final synthetic Lcom/miku/tc/ColorOsPhysics$TouchMotionController$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/miku/tc/ColorOsPhysics$Spring$Out;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/miku/tc/ColorOsPhysics$TouchMotionController;"
    method = "lambda$new$4"
    proto = "(Ljava/lang/Runnable;F)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$4;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final set(F)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics$TouchMotionController$4;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->lambda$new$4(Ljava/lang/Runnable;F)V

    return-void
.end method
