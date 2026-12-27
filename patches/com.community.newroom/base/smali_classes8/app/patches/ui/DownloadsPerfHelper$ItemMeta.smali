.class public final Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;
.super Ljava/lang/Object;
.source "DownloadsPerfHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsPerfHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ItemMeta"
.end annotation


# instance fields
.field public fileExists:Z

.field public seriesText:Ljava/lang/String;

.field public sizeText:Ljava/lang/String;

.field public watchText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->sizeText:Ljava/lang/String;

    iput-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->seriesText:Ljava/lang/String;

    iput-object v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->watchText:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ItemMeta;->fileExists:Z

    return-void
.end method
