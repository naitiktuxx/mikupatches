.class final Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EpisodeState"
.end annotation


# instance fields
.field currentIndex:I

.field list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field viewModel:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 919
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 922
    const/4 v0, -0x1

    iput v0, p0, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;->currentIndex:I

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/JioPlayerSettingsHelper$1;)V
    .locals 0

    .line 919
    invoke-direct {p0}, Lapp/patches/ui/JioPlayerSettingsHelper$EpisodeState;-><init>()V

    return-void
.end method
