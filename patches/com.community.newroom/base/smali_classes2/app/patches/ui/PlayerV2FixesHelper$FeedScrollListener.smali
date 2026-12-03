.class final Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;
.super Landroidx/recyclerview/widget/RecyclerView$r;
.source "PlayerV2FixesHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerV2FixesHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FeedScrollListener"
.end annotation


# instance fields
.field private currentCollapse:I

.field private fullActionHeight:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 677
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$r;-><init>()V

    .line 678
    const/4 v0, 0x0

    iput v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->fullActionHeight:I

    .line 679
    iput v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->currentCollapse:I

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/PlayerV2FixesHelper-IA;)V
    .locals 0

    invoke-direct {p0}, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 3

    .line 683
    if-nez p1, :cond_0

    return-void

    .line 684
    :cond_0
    invoke-static {p1}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$smfindDetailRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object p2

    .line 685
    if-nez p2, :cond_1

    return-void

    .line 686
    :cond_1
    const-string v0, "extension_container"

    invoke-static {p2, v0}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$smfindByName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 687
    if-nez p2, :cond_2

    return-void

    .line 689
    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 690
    if-nez v0, :cond_3

    return-void

    .line 691
    :cond_3
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v2, -0x2

    if-ne v1, v2, :cond_4

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_4

    .line 692
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v1

    iput v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->fullActionHeight:I

    .line 694
    :cond_4
    iget v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->fullActionHeight:I

    if-gtz v1, :cond_5

    return-void

    .line 696
    :cond_5
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result p1

    .line 698
    const/4 v1, 0x2

    const/4 v2, 0x0

    if-gt p1, v1, :cond_6

    .line 699
    goto :goto_0

    .line 700
    :cond_6
    if-nez p3, :cond_7

    .line 701
    return-void

    .line 703
    :cond_7
    iget p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->fullActionHeight:I

    iget v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->currentCollapse:I

    add-int/2addr v1, p3

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 705
    :goto_0
    iget p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->currentCollapse:I

    if-ne v2, p1, :cond_8

    return-void

    .line 706
    :cond_8
    iput v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->currentCollapse:I

    .line 707
    iget p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->currentCollapse:I

    iget p3, p0, Lapp/patches/ui/PlayerV2FixesHelper$FeedScrollListener;->fullActionHeight:I

    invoke-static {p2, v0, p1, p3}, Lapp/patches/ui/PlayerV2FixesHelper;->-$$Nest$smapplyExtCollapse(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V

    .line 708
    return-void
.end method
