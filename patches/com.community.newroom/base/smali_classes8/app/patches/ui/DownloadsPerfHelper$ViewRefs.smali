.class public final Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;
.super Ljava/lang/Object;
.source "DownloadsPerfHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/DownloadsPerfHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewRefs"
.end annotation


# instance fields
.field public ivCover:Landroid/widget/ImageView;

.field public lastNoFileVis:I

.field public lastSeriesText:Ljava/lang/String;

.field public lastSeriesVis:I

.field public lastSizeText:Ljava/lang/String;

.field public lastWatchText:Ljava/lang/String;

.field public layoutNoFileTips:Landroid/view/View;

.field public tvFileSize:Landroid/widget/TextView;

.field public tvReadProgress:Landroid/widget/TextView;

.field public tvSeriesCount:Landroid/widget/TextView;

.field public tvSeriesLine:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastSeriesVis:I

    iput v0, p0, Lapp/patches/ui/DownloadsPerfHelper$ViewRefs;->lastNoFileVis:I

    return-void
.end method
