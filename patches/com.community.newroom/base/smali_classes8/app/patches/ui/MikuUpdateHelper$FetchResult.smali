.class final Lapp/patches/ui/MikuUpdateHelper$FetchResult;
.super Ljava/lang/Object;
.source "MikuUpdateHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/MikuUpdateHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FetchResult"
.end annotation


# instance fields
.field final etag:Ljava/lang/String;

.field final notModified:Z

.field final success:Z

.field final tag:Ljava/lang/String;

.field final version:Ljava/lang/String;


# direct methods
.method constructor <init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 414
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 415
    iput-boolean p1, p0, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->success:Z

    .line 416
    iput-boolean p2, p0, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->notModified:Z

    .line 417
    const-string p1, ""

    if-nez p3, :cond_0

    move-object p3, p1

    :cond_0
    iput-object p3, p0, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->version:Ljava/lang/String;

    .line 418
    if-nez p4, :cond_1

    move-object p4, p1

    :cond_1
    iput-object p4, p0, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->tag:Ljava/lang/String;

    .line 419
    if-nez p5, :cond_2

    move-object p5, p1

    :cond_2
    iput-object p5, p0, Lapp/patches/ui/MikuUpdateHelper$FetchResult;->etag:Ljava/lang/String;

    .line 420
    return-void
.end method

.method static fail()Lapp/patches/ui/MikuUpdateHelper$FetchResult;
    .locals 6

    .line 423
    new-instance v0, Lapp/patches/ui/MikuUpdateHelper$FetchResult;

    const-string v4, ""

    const-string v5, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, ""

    invoke-direct/range {v0 .. v5}, Lapp/patches/ui/MikuUpdateHelper$FetchResult;-><init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
