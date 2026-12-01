.class final Lapp/patches/ui/ComposeBounceIndication$Collector;
.super Ljava/lang/Object;
.source "ComposeBounceIndication.java"

# interfaces
.implements Lkotlinx/coroutines/flow/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/ComposeBounceIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Collector"
.end annotation


# instance fields
.field final synthetic node:Lapp/patches/ui/ComposeBounceIndication$Node;


# direct methods
.method constructor <init>(Lapp/patches/ui/ComposeBounceIndication$Node;)V
    .locals 0

    iput-object p1, p0, Lapp/patches/ui/ComposeBounceIndication$Collector;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    instance-of p2, p1, Lp/k$b;

    if-eqz p2, :cond_0

    iget-object p1, p0, Lapp/patches/ui/ComposeBounceIndication$Collector;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    iget p2, p1, Lapp/patches/ui/ComposeBounceIndication$Node;->pressCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lapp/patches/ui/ComposeBounceIndication$Node;->pressCount:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    invoke-virtual {p1}, Lapp/patches/ui/ComposeBounceIndication$Node;->pressDown()V

    goto :goto_0

    :cond_0
    instance-of p2, p1, Lp/k$c;

    if-nez p2, :cond_1

    instance-of p1, p1, Lp/k$a;

    if-eqz p1, :cond_2

    :cond_1
    iget-object p1, p0, Lapp/patches/ui/ComposeBounceIndication$Collector;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    iget p2, p1, Lapp/patches/ui/ComposeBounceIndication$Node;->pressCount:I

    if-lez p2, :cond_2

    add-int/lit8 p2, p2, -0x1

    iput p2, p1, Lapp/patches/ui/ComposeBounceIndication$Node;->pressCount:I

    if-nez p2, :cond_2

    invoke-virtual {p1}, Lapp/patches/ui/ComposeBounceIndication$Node;->releaseUp()V

    :cond_2
    :goto_0
    sget-object p1, Lkotlin/Unit;->a:Lkotlin/Unit;

    return-object p1
.end method
