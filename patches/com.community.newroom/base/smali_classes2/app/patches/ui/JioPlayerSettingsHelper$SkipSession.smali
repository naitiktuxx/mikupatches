.class final Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;
.super Ljava/lang/Object;
.source "JioPlayerSettingsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/JioPlayerSettingsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SkipSession"
.end annotation


# instance fields
.field forward:Z

.field hideRunnable:Ljava/lang/Runnable;

.field revealedTempButton:Z

.field totalSeconds:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/JioPlayerSettingsHelper$1;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lapp/patches/ui/JioPlayerSettingsHelper$SkipSession;-><init>()V

    return-void
.end method
