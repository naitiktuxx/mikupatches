.class final Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;
.super Ljava/lang/Object;
.source "PlayerGestureGuardHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerGestureGuardHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GestureState"
.end annotation


# instance fields
.field blocked:Z

.field downRawX:F

.field downRawY:F

.field hostViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field slopPassed:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/PlayerGestureGuardHelper$1;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lapp/patches/ui/PlayerGestureGuardHelper$GestureState;-><init>()V

    return-void
.end method
