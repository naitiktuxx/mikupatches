.class final Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;
.super Ljava/lang/Object;
.source "JioPipUiPatchHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPipUiPatchHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SavedVis"
.end annotation


# instance fields
.field final alpha:F

.field final ref:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final visibility:I


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;->ref:Ljava/lang/ref/WeakReference;

    .line 129
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    iput v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;->visibility:I

    .line 130
    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    iput p1, p0, Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;->alpha:F

    .line 131
    return-void
.end method
