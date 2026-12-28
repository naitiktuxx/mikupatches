.class public final Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSelectorUiHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SegmentFitListener"
.end annotation


# static fields
.field public static final INSTANCE:Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;

    invoke-direct {v0}, Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;-><init>()V

    sput-object v0, Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;->INSTANCE:Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget p2, Lcom/transsnet/downloader/R$id;->tv_resolution_selected:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_1

    check-cast p2, Landroid/widget/TextView;

    invoke-static {p1, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->fitSegmentTextSize(Landroid/view/View;Landroid/widget/TextView;)V

    :cond_1
    return-void
.end method
