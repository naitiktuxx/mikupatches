.class final Lcom/miku/tc/GestureController;
.super Ljava/lang/Object;
.source "GestureController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/GestureController$UnifiedCallback;
    }
.end annotation


# static fields
.field private static sInstalledWindowRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/Window;",
            ">;"
        }
    .end annotation
.end field

.field static volatile sOverscrollActive:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static install(Landroid/app/Activity;)V
    .locals 3

    .line 37
    if-nez p0, :cond_0

    return-void

    .line 38
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 39
    if-nez v0, :cond_1

    return-void

    .line 40
    :cond_1
    sget-object v1, Lcom/miku/tc/GestureController;->sInstalledWindowRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/miku/tc/GestureController;->sInstalledWindowRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    .line 41
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->requestBlurRebuild()V

    .line 42
    return-void

    .line 44
    :cond_2
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v1

    .line 45
    if-eqz v1, :cond_4

    instance-of v2, v1, Lcom/miku/tc/GestureController$UnifiedCallback;

    if-eqz v2, :cond_3

    goto :goto_0

    .line 49
    :cond_3
    new-instance v2, Lcom/miku/tc/GestureController$UnifiedCallback;

    invoke-direct {v2, v1, p0}, Lcom/miku/tc/GestureController$UnifiedCallback;-><init>(Landroid/view/Window$Callback;Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    .line 50
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/miku/tc/GestureController;->sInstalledWindowRef:Ljava/lang/ref/WeakReference;

    .line 51
    return-void

    .line 46
    :cond_4
    :goto_0
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/miku/tc/GestureController;->sInstalledWindowRef:Ljava/lang/ref/WeakReference;

    .line 47
    return-void
.end method

.method static readLiveTab(Landroid/app/Activity;)I
    .locals 4

    .line 54
    if-eqz p0, :cond_3

    .line 55
    const v0, 0x7f0a02d8

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 56
    if-eqz p0, :cond_3

    .line 58
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSelectedItemId"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    const v0, 0x7f0a0018

    if-ne p0, v0, :cond_0

    return v2

    .line 60
    :cond_0
    const v0, 0x7f0a001b

    if-ne p0, v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 61
    :cond_1
    const v0, 0x7f0a001e

    if-ne p0, v0, :cond_2

    const/4 p0, 0x2

    return p0

    .line 62
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 65
    :cond_3
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getActiveTab()I

    move-result p0

    return p0
.end method

.method static switchToDockTab(Landroid/app/Activity;I)Z
    .locals 6

    .line 69
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-ltz p1, :cond_4

    const/4 v1, 0x2

    if-le p1, v1, :cond_0

    goto :goto_1

    .line 70
    :cond_0
    const/4 v1, 0x1

    if-nez p1, :cond_1

    .line 71
    const p1, 0x7f0a0018

    goto :goto_0

    .line 72
    :cond_1
    if-ne p1, v1, :cond_2

    const p1, 0x7f0a001b

    goto :goto_0

    :cond_2
    const p1, 0x7f0a001e

    :goto_0
    nop

    .line 74
    const v2, 0x7f0a02d8

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 75
    if-nez p0, :cond_3

    return v0

    .line 76
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setSelectedItemId"

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    return v1

    .line 78
    :catchall_0
    move-exception p0

    .line 79
    return v0

    .line 69
    :cond_4
    :goto_1
    return v0
.end method
