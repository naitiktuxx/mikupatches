.class final Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;
.super Ljava/lang/Object;
.source "JioPipUiPatchHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPipUiPatchHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SavedPad"
.end annotation


# instance fields
.field final b:I

.field final l:I

.field final r:I

.field final ref:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final t:I


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->ref:Ljava/lang/ref/WeakReference;

    .line 140
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iput v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->l:I

    .line 141
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    iput v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->t:I

    .line 142
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    iput v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->r:I

    .line 143
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result p1

    iput p1, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;->b:I

    .line 144
    return-void
.end method
