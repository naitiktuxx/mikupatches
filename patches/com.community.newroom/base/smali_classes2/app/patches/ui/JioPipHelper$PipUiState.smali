.class final Lapp/patches/ui/JioPipHelper$PipUiState;
.super Ljava/lang/Object;
.source "JioPipHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPipHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PipUiState"
.end annotation


# instance fields
.field inPipUi:Z

.field final savedRatios:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/patches/ui/JioPipHelper$SavedConstraint;",
            ">;"
        }
    .end annotation
.end field

.field final savedSubtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/patches/ui/JioPipHelper$SavedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final savedViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/patches/ui/JioPipHelper$SavedVisibility;",
            ">;"
        }
    .end annotation
.end field

.field wasLandscape:Z


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 828
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 831
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedViews:Ljava/util/List;

    .line 832
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedRatios:Ljava/util/List;

    .line 833
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/JioPipHelper$PipUiState;->savedSubtitles:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/JioPipHelper-IA;)V
    .registers 2

    invoke-direct {p0}, Lapp/patches/ui/JioPipHelper$PipUiState;-><init>()V

    return-void
.end method
