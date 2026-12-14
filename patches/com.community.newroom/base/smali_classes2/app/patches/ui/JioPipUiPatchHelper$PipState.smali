.class final Lapp/patches/ui/JioPipUiPatchHelper$PipState;
.super Ljava/lang/Object;
.source "JioPipUiPatchHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPipUiPatchHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PipState"
.end annotation


# instance fields
.field inPipUi:Z

.field lastSyncedRect:Landroid/graphics/Rect;

.field prepared:Z

.field savedLandOrientation:I

.field final savedLayouts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/patches/ui/JioPipUiPatchHelper$SavedLayout;",
            ">;"
        }
    .end annotation
.end field

.field final savedPads:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/patches/ui/JioPipUiPatchHelper$SavedPad;",
            ">;"
        }
    .end annotation
.end field

.field final savedVis:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/patches/ui/JioPipUiPatchHelper$SavedVis;",
            ">;"
        }
    .end annotation
.end field

.field syncRunnable:Ljava/lang/Runnable;

.field wasLandscape:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    const/4 v0, -0x1

    iput v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLandOrientation:I

    .line 278
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedVis:Ljava/util/List;

    .line 279
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedPads:Ljava/util/List;

    .line 280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPipUiPatchHelper$PipState;->savedLayouts:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/JioPipUiPatchHelper$1;)V
    .locals 0

    .line 271
    invoke-direct {p0}, Lapp/patches/ui/JioPipUiPatchHelper$PipState;-><init>()V

    return-void
.end method
