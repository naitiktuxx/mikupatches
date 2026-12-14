.class Lapp/patches/ui/MeUiHelper$19;
.super Landroidx/recyclerview/widget/RecyclerView$p;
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
.field final synthetic val$rv:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 1832
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$p;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(II)Z
    .locals 5

    .line 1835
    iget-object p2, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result p2

    .line 1836
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 1837
    return v0

    .line 1839
    :cond_0
    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    .line 1840
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v0

    .line 1841
    :goto_0
    iget-object v2, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v2, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindNearestAnchorChild(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/view/View;

    move-result-object v2

    .line 1842
    if-nez v2, :cond_2

    .line 1843
    return v0

    .line 1845
    :cond_2
    iget-object v3, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v2

    .line 1846
    if-gez v2, :cond_3

    .line 1847
    return v0

    .line 1849
    :cond_3
    nop

    .line 1850
    const/16 v3, 0x118

    if-le p1, v3, :cond_4

    add-int/lit8 v3, v2, 0x1

    if-ge v3, v1, :cond_4

    .line 1851
    move v2, v3

    goto :goto_1

    .line 1852
    :cond_4
    const/16 v3, -0x118

    if-ge p1, v3, :cond_5

    add-int/lit8 p1, v2, -0x1

    if-ltz p1, :cond_5

    .line 1853
    move v2, p1

    .line 1856
    :cond_5
    :goto_1
    nop

    .line 1857
    move p1, v0

    :goto_2
    if-ge p1, p2, :cond_7

    .line 1858
    iget-object v3, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1859
    if-eqz v3, :cond_6

    iget-object v4, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v3}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v4

    if-ne v4, v2, :cond_6

    .line 1860
    nop

    .line 1861
    goto :goto_3

    .line 1857
    :cond_6
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_7
    const/4 v3, 0x0

    .line 1864
    :goto_3
    nop

    .line 1870
    iget-object p1, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    .line 1864
    if-eqz v3, :cond_9

    .line 1865
    invoke-static {p1, v3, v2, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smgetChildSignedAnchorDx(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;II)I

    move-result p1

    .line 1866
    if-eqz p1, :cond_8

    .line 1867
    iget-object p2, p0, Lapp/patches/ui/MeUiHelper$19;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    .line 1869
    :cond_8
    goto :goto_4

    .line 1870
    :cond_9
    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    .line 1872
    :goto_4
    const/4 p1, 0x1

    return p1
.end method
