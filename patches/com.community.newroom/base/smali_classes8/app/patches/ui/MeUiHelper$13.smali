.class Lapp/patches/ui/MeUiHelper$13;
.super Ljava/lang/Object;
.source "MeUiHelper.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper;->awaitSuspend(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;J)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$emptyCtx:Ljava/lang/Object;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$resultHolder:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;[Ljava/lang/Object;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1192
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$13;->val$emptyCtx:Ljava/lang/Object;

    iput-object p2, p0, Lapp/patches/ui/MeUiHelper$13;->val$resultHolder:[Ljava/lang/Object;

    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$13;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1195
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    .line 1196
    const-string p2, "getContext"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1197
    iget-object p1, p0, Lapp/patches/ui/MeUiHelper$13;->val$emptyCtx:Ljava/lang/Object;

    return-object p1

    .line 1199
    :cond_0
    const-string p2, "resumeWith"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1200
    if-eqz p3, :cond_1

    array-length p1, p3

    if-lez p1, :cond_1

    .line 1201
    iget-object p1, p0, Lapp/patches/ui/MeUiHelper$13;->val$resultHolder:[Ljava/lang/Object;

    const/4 p2, 0x0

    aget-object p3, p3, p2

    aput-object p3, p1, p2

    .line 1203
    :cond_1
    iget-object p1, p0, Lapp/patches/ui/MeUiHelper$13;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1205
    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method
