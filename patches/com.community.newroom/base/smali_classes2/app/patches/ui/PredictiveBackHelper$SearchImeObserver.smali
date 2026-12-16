.class final Lapp/patches/ui/PredictiveBackHelper$SearchImeObserver;
.super Ljava/lang/Object;
.source "PredictiveBackHelper.java"

# interfaces
.implements Landroidx/core/view/OnApplyWindowInsetsListener;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PredictiveBackHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SearchImeObserver"
.end annotation


# instance fields
.field private final fragmentRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$SearchImeObserver;->fragmentRef:Ljava/lang/ref/WeakReference;

    .line 3
    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .registers 3

    .line 1
    iget-object p1, p0, Lapp/patches/ui/PredictiveBackHelper$SearchImeObserver;->fragmentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/Fragment;

    if-eqz p1, :cond_1

    .line 2
    invoke-static {p1, p2}, Lapp/patches/ui/PredictiveBackHelper;->onSearchInsetsChanged(Landroidx/fragment/app/Fragment;Landroidx/core/view/WindowInsetsCompat;)V

    .line 3
    :cond_1
    return-object p2
.end method

.method public onGlobalLayout()V
    .registers 2

    .line 1
    iget-object v0, p0, Lapp/patches/ui/PredictiveBackHelper$SearchImeObserver;->fragmentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_1

    .line 2
    invoke-static {v0}, Lapp/patches/ui/PredictiveBackHelper;->refreshSearchImeState(Landroidx/fragment/app/Fragment;)V

    .line 3
    :cond_1
    return-void
.end method
