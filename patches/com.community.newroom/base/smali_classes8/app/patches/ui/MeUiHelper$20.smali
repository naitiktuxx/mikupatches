.class Lapp/patches/ui/MeUiHelper$20;
.super Landroidx/recyclerview/widget/RecyclerView$r;
.source "MeUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/MeUiHelper;->attachStartSnapCarousel(Landroidx/recyclerview/widget/RecyclerView;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastLeadPos:I

.field final synthetic val$blurSideCards:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 1876
    iput-boolean p1, p0, Lapp/patches/ui/MeUiHelper$20;->val$blurSideCards:Z

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$r;-><init>()V

    .line 1877
    const/4 p1, -0x1

    iput p1, p0, Lapp/patches/ui/MeUiHelper$20;->lastLeadPos:I

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 1881
    if-nez p2, :cond_0

    .line 1882
    invoke-static {p1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smsnapNearestAnchorOnIdle(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 1883
    iget-boolean p2, p0, Lapp/patches/ui/MeUiHelper$20;->val$blurSideCards:Z

    invoke-static {p1, p2}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smapplyCarouselVisuals(Landroidx/recyclerview/widget/RecyclerView;Z)I

    .line 1885
    :cond_0
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    .line 1889
    iget-boolean p3, p0, Lapp/patches/ui/MeUiHelper$20;->val$blurSideCards:Z

    invoke-static {p1, p3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smapplyCarouselVisuals(Landroidx/recyclerview/widget/RecyclerView;Z)I

    move-result p3

    .line 1890
    if-ltz p3, :cond_1

    iget v0, p0, Lapp/patches/ui/MeUiHelper$20;->lastLeadPos:I

    if-eq p3, v0, :cond_1

    .line 1891
    iget v0, p0, Lapp/patches/ui/MeUiHelper$20;->lastLeadPos:I

    if-ltz v0, :cond_0

    if-eqz p2, :cond_0

    .line 1892
    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V

    .line 1894
    :cond_0
    iput p3, p0, Lapp/patches/ui/MeUiHelper$20;->lastLeadPos:I

    .line 1896
    :cond_1
    return-void
.end method
