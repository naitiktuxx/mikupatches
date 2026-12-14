.class final Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$b0;
.source "MeUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/MeUiHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WatchlistViewHolder"
.end annotation


# instance fields
.field final badge:Landroid/widget/TextView;

.field final border:Landroid/view/View;

.field final card:Landroid/view/View;

.field final poster:Landroid/widget/ImageView;

.field final rating:Landroid/widget/TextView;

.field final root:Landroid/view/View;

.field final title:Landroid/widget/TextView;

.field final viewType:I


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/content/Context;I)V
    .locals 2

    .line 1555
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$b0;-><init>(Landroid/view/View;)V

    .line 1556
    iput p3, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->viewType:I

    .line 1557
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    .line 1558
    const-string p3, "miku_wl_card"

    invoke-static {p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->card:Landroid/view/View;

    .line 1559
    const-string p3, "miku_wl_poster"

    invoke-static {p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 1560
    instance-of v0, p3, Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p3, Landroid/widget/ImageView;

    goto :goto_0

    :cond_0
    move-object p3, v1

    :goto_0
    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->poster:Landroid/widget/ImageView;

    .line 1561
    const-string p3, "miku_wl_badge"

    invoke-static {p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 1562
    instance-of v0, p3, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    check-cast p3, Landroid/widget/TextView;

    goto :goto_1

    :cond_1
    move-object p3, v1

    :goto_1
    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->badge:Landroid/widget/TextView;

    .line 1563
    const-string p3, "miku_wl_rating"

    invoke-static {p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 1564
    instance-of v0, p3, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    check-cast p3, Landroid/widget/TextView;

    goto :goto_2

    :cond_2
    move-object p3, v1

    :goto_2
    iput-object p3, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->rating:Landroid/widget/TextView;

    .line 1565
    const-string p3, "miku_wl_item_title"

    invoke-static {p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 1566
    instance-of v0, p3, Landroid/widget/TextView;

    if-eqz v0, :cond_3

    move-object v1, p3

    check-cast v1, Landroid/widget/TextView;

    :cond_3
    iput-object v1, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->title:Landroid/widget/TextView;

    .line 1567
    const-string p3, "miku_wl_border"

    invoke-static {p1, p2, p3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smfindViewByIdName(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->border:Landroid/view/View;

    .line 1568
    return-void
.end method
