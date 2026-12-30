.class final Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;
.super Ljava/lang/Object;
.source "PlaybackStartupOptimizer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mymovie/playbackfix/PlaybackStartupOptimizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final done:Ljava/util/concurrent/CountDownLatch;

.field volatile finishedAt:J

.field volatile value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;->done:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$1;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/mymovie/playbackfix/PlaybackStartupOptimizer$Entry;-><init>()V

    return-void
.end method
