.class final Lapp/patches/ui/ComposeBounceIndication$CollectTask;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ComposeBounceIndication.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/ComposeBounceIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CollectTask"
.end annotation


# instance fields
.field label:I

.field final synthetic node:Lapp/patches/ui/ComposeBounceIndication$Node;


# direct methods
.method constructor <init>(Lapp/patches/ui/ComposeBounceIndication$Node;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lapp/patches/ui/ComposeBounceIndication$CollectTask;

    iget-object v0, p0, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    invoke-direct {p1, v0, p2}, Lapp/patches/ui/ComposeBounceIndication$CollectTask;-><init>(Lapp/patches/ui/ComposeBounceIndication$Node;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/n0;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->invoke(Lkotlinx/coroutines/n0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/n0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lapp/patches/ui/ComposeBounceIndication$CollectTask;

    sget-object p2, Lkotlin/Unit;->a:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->f()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    invoke-static {p1}, Lapp/patches/ui/ComposeBounceIndication$Node;->accessSource(Lapp/patches/ui/ComposeBounceIndication$Node;)Lp/g;

    move-result-object p1

    invoke-interface {p1}, Lp/g;->b()Lkotlinx/coroutines/flow/b;

    move-result-object p1

    new-instance v1, Lapp/patches/ui/ComposeBounceIndication$Collector;

    iget-object v3, p0, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->node:Lapp/patches/ui/ComposeBounceIndication$Node;

    invoke-direct {v1, v3}, Lapp/patches/ui/ComposeBounceIndication$Collector;-><init>(Lapp/patches/ui/ComposeBounceIndication$Node;)V

    iput v2, p0, Lapp/patches/ui/ComposeBounceIndication$CollectTask;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/b;->a(Lkotlinx/coroutines/flow/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lkotlin/Unit;->a:Lkotlin/Unit;

    return-object p1
.end method
