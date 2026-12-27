.class Lapp/patches/ui/OledModeHelper$3;
.super Ljava/lang/Object;
.source "OledModeHelper.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/OledModeHelper;->syncActivityNavBarScrim(Landroid/view/Window;Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$decorRef:Ljava/lang/ref/WeakReference;

.field final synthetic val$windowRef:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/ref/WeakReference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lapp/patches/ui/OledModeHelper$3;->val$windowRef:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lapp/patches/ui/OledModeHelper$3;->val$decorRef:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    .line 1
    iget-object v0, p0, Lapp/patches/ui/OledModeHelper$3;->val$windowRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window;

    .line 2
    iget-object v1, p0, Lapp/patches/ui/OledModeHelper$3;->val$decorRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    .line 4
    invoke-static {v0, v1, p1, p2, v2}, Lapp/patches/ui/OledModeHelper;->applyActivityNavBarInsetsNow(Landroid/view/Window;Landroid/view/View;Landroid/view/View;Landroid/view/WindowInsets;Z)V

    :cond_0
    return-object p2
.end method
