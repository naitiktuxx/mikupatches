.class public final Lcom/miku/tc/PredictiveBackHelper;
.super Ljava/lang/Object;
.source "PredictiveBackHelper.java"


# static fields
.field private static sActiveMain:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/truecaller/ui/TruecallerInit;",
            ">;"
        }
    .end annotation
.end field

.field private static final sActivityCallbacks:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sMainCallbacks:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lcom/truecaller/ui/TruecallerInit;",
            "Lcom/miku/tc/PredictiveBackHelper$MainCallback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/miku/tc/PredictiveBackHelper;->sMainCallbacks:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/miku/tc/PredictiveBackHelper;->sActivityCallbacks:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isOnCallsRoot(Lcom/truecaller/ui/TruecallerInit;)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const v2, 0x7f0a02d8

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getCurrentButton"

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, p0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    const-string v2, "CALLS"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    :cond_3
    return v0
.end method

.method public static installMainBack(Lcom/truecaller/ui/TruecallerInit;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_1

    return-void

    :cond_1
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/PredictiveBackHelper;->sActiveMain:Ljava/lang/ref/WeakReference;

    sget-object v0, Lcom/miku/tc/PredictiveBackHelper;->sMainCallbacks:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/miku/tc/PredictiveBackHelper;->syncMainBack(Lcom/truecaller/ui/TruecallerInit;)V

    return-void

    :cond_2
    new-instance v1, Lcom/miku/tc/PredictiveBackHelper$MainCallback;

    invoke-direct {v1, p0}, Lcom/miku/tc/PredictiveBackHelper$MainCallback;-><init>(Lcom/truecaller/ui/TruecallerInit;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Le/h0;

    move-result-object v0

    invoke-virtual {v0, p0, v1}, Le/h0;->a(Landroidx/lifecycle/b0;Le/y;)V

    invoke-static {p0}, Lcom/miku/tc/PredictiveBackHelper;->syncMainBack(Lcom/truecaller/ui/TruecallerInit;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static syncMainBack(Lcom/truecaller/ui/TruecallerInit;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/PredictiveBackHelper;->sActiveMain:Ljava/lang/ref/WeakReference;

    sget-object v0, Lcom/miku/tc/PredictiveBackHelper;->sMainCallbacks:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miku/tc/PredictiveBackHelper$MainCallback;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lcom/miku/tc/PredictiveBackHelper;->isOnCallsRoot(Lcom/truecaller/ui/TruecallerInit;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Le/y;->setEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static syncActiveMainBack()V
    .locals 1

    :try_start_0
    sget-object v0, Lcom/miku/tc/PredictiveBackHelper;->sActiveMain:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/truecaller/ui/TruecallerInit;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/miku/tc/PredictiveBackHelper;->syncMainBack(Lcom/truecaller/ui/TruecallerInit;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static installConversationFabBack(Landroidx/activity/ComponentActivity;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0, v0, v0}, Lcom/miku/tc/PredictiveBackHelper;->installActivityBack(Landroidx/activity/ComponentActivity;ZZI)V

    return-void
.end method

.method public static installActivityBack(Landroidx/activity/ComponentActivity;ZZI)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_1

    return-void

    :cond_1
    :try_start_0
    sget-object v0, Lcom/miku/tc/PredictiveBackHelper;->sActivityCallbacks:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;

    if-eqz v1, :cond_2

    invoke-virtual {v1, p1}, Le/y;->setEnabled(Z)V

    return-void

    :cond_2
    new-instance v1, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;

    invoke-direct {v1, p0, p1, p2}, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;-><init>(Landroidx/activity/ComponentActivity;ZZ)V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Le/h0;

    move-result-object p1

    invoke-virtual {p1, p0, v1}, Le/h0;->a(Landroidx/lifecycle/b0;Le/y;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static syncActivityBack(Landroid/app/Activity;Z)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    sget-object v0, Lcom/miku/tc/PredictiveBackHelper;->sActivityCallbacks:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Le/y;->setEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static syncFabBack(Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/PredictiveBackHelper;->syncViewActivityBack(Landroid/view/View;Z)V

    return-void
.end method

.method public static syncViewActivityBack(Landroid/view/View;Z)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/app/Activity;

    invoke-static {p0, p1}, Lcom/miku/tc/PredictiveBackHelper;->syncActivityBack(Landroid/app/Activity;Z)V

    return-void

    :cond_1
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static syncWizardBack(Lcom/truecaller/wizard/WizardActivity;)V
    .locals 0

    return-void
.end method
