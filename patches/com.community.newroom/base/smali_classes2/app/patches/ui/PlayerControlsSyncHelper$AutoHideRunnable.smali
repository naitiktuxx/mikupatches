.class final Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;
.super Ljava/lang/Object;
.source "PlayerControlsSyncHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerControlsSyncHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AutoHideRunnable"
.end annotation


# instance fields
.field private final controllerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final rootRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/view/View;Ljava/lang/Object;)V
    .registers 4

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;->rootRef:Ljava/lang/ref/WeakReference;

    .line 64
    nop

    .line 65
    if-eqz p2, :cond_13

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    iput-object p1, p0, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;->controllerRef:Ljava/lang/ref/WeakReference;

    .line 66
    return-void
.end method

.method static synthetic access$000(Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 58
    iget-object p0, p0, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;->rootRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$100(Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 58
    iget-object p0, p0, Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;->controllerRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 70
    invoke-static {p0}, Lapp/patches/ui/PlayerControlsSyncHelper;->handleAutoHideTick(Lapp/patches/ui/PlayerControlsSyncHelper$AutoHideRunnable;)V

    .line 71
    return-void
.end method
