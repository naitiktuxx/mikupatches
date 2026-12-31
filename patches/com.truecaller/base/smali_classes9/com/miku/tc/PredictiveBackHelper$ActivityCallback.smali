.class public final Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;
.super Le/y;
.source "PredictiveBackHelper.java"


# instance fields
.field private final activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/activity/ComponentActivity;",
            ">;"
        }
    .end annotation
.end field

.field private final isNoop:Z


# direct methods
.method public constructor <init>(Landroidx/activity/ComponentActivity;ZZ)V
    .locals 0

    invoke-direct {p0, p2}, Le/y;-><init>(Z)V

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;->activityRef:Ljava/lang/ref/WeakReference;

    iput-boolean p3, p0, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;->isNoop:Z

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 3

    iget-boolean v0, p0, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;->isNoop:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/miku/tc/PredictiveBackHelper$ActivityCallback;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/activity/ComponentActivity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Le/y;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Le/y;->setEnabled(Z)V

    :try_start_0
    invoke-virtual {v0}, Landroid/app/Activity;->onBackPressed()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Le/y;->setEnabled(Z)V

    :cond_2
    return-void
.end method
