.class final Lapp/patches/ui/MeUiHelper$WatchlistAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MeUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/MeUiHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WatchlistAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TYPE_ITEM:I = 0x0

.field private static final TYPE_VIEW_ALL:I = 0x1


# instance fields
.field private final itemLayoutId:I

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private sectionRoot:Landroid/view/View;

.field private totalBadgeCount:Ljava/lang/String;

.field private final viewAllLayoutId:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1581
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 1575
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    .line 1582
    const-string v0, "item_miku_me_watchlist_card"

    const-string v1, "layout"

    invoke-static {p1, v0, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smresId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->itemLayoutId:I

    .line 1583
    const-string v0, "item_miku_wl_view_all_card"

    invoke-static {p1, v0, v1}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smresId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->viewAllLayoutId:I

    .line 1584
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 2

    .line 1601
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1602
    const/4 v0, 0x0

    return v0

    .line 1604
    :cond_0
    iget v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->viewAllLayoutId:I

    iget-object v1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 1609
    iget v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->viewAllLayoutId:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    .line 1610
    const/4 p1, 0x1

    return p1

    .line 1612
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$b0;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1571
    check-cast p1, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;

    invoke-virtual {p0, p1, p2}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->onBindViewHolder(Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;I)V
    .locals 17

    .line 1627
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p2

    iget v3, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->viewType:I

    const-string v4, "0"

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    if-ne v3, v6, :cond_1

    .line 1628
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1629
    iget-object v3, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleX(F)V

    .line 1630
    iget-object v3, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleY(F)V

    .line 1631
    iget-object v3, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setAlpha(F)V

    .line 1632
    iget-object v3, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-static {v3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smclearViewBlur(Landroid/view/View;)V

    .line 1634
    iget-object v3, v1, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->totalBadgeCount:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, v1, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->totalBadgeCount:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1635
    iget-object v3, v1, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->totalBadgeCount:Ljava/lang/String;

    goto :goto_0

    .line 1636
    :cond_0
    iget-object v3, v1, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 1637
    :goto_0
    iget-object v2, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    iget-object v4, v1, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->sectionRoot:Landroid/view/View;

    invoke-static {v2, v0, v4, v3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smstyleWlViewAllCard(Landroid/view/View;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    .line 1638
    return-void

    .line 1640
    :cond_1
    if-ltz v0, :cond_11

    iget-object v3, v1, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_2

    goto/16 :goto_b

    .line 1643
    :cond_2
    iget-object v3, v1, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 1644
    iget-object v7, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 1645
    invoke-static {v8}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smisOledEnabled(Landroid/content/Context;)Z

    move-result v7

    .line 1647
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v9, v5}, Landroid/view/View;->setScaleX(F)V

    .line 1648
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v9, v5}, Landroid/view/View;->setScaleY(F)V

    .line 1649
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v9, v5}, Landroid/view/View;->setAlpha(F)V

    .line 1650
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-static {v9}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smclearViewBlur(Landroid/view/View;)V

    .line 1652
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1653
    instance-of v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v11, 0x0

    if-eqz v10, :cond_4

    .line 1654
    check-cast v9, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1655
    invoke-virtual {v1}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->getItemCount()I

    move-result v10

    .line 1656
    sub-int/2addr v10, v6

    if-ne v0, v10, :cond_3

    move v0, v11

    goto :goto_1

    :cond_3
    const/16 v0, 0xa

    invoke-static {v8, v0}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smdp(Landroid/content/Context;I)I

    move-result v0

    :goto_1
    invoke-virtual {v9, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 1657
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v0, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1660
    :cond_4
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->card:Landroid/view/View;

    if-eqz v0, :cond_6

    .line 1662
    :try_start_0
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->card:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v9, "setCardBackgroundColor"

    new-array v6, v6, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v6, v11

    invoke-virtual {v0, v9, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v6, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->card:Landroid/view/View;

    .line 1663
    if-eqz v7, :cond_5

    const/high16 v9, -0x1000000

    goto :goto_2

    :cond_5
    const v9, -0xedede8

    :goto_2
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v0, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1665
    goto :goto_3

    .line 1664
    :catchall_0
    move-exception v0

    .line 1667
    :cond_6
    :goto_3
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->border:Landroid/view/View;

    if-eqz v0, :cond_8

    .line 1668
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->border:Landroid/view/View;

    if-eqz v7, :cond_7

    const v6, 0x4cffffff    # 1.3421772E8f

    goto :goto_4

    :cond_7
    const v6, 0x40ffffff    # 7.9999995f

    :goto_4
    const/16 v7, 0xe

    invoke-static {v8, v7, v6}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smmakeInsetBorderOverlay(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1671
    :cond_8
    const-string v0, "getTitle"

    invoke-static {v3, v0}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1672
    const-string v6, "getCorner"

    invoke-static {v3, v6}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1673
    const-string v7, "getImdbRatingValue"

    invoke-static {v3, v7}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1674
    const-string v9, "getSubjectId"

    invoke-static {v3, v9}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1675
    const-string v9, "getSubjectType"

    invoke-static {v3, v9}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeInteger(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    .line 1676
    const-string v9, "getOps"

    invoke-static {v3, v9}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1678
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->title:Landroid/widget/TextView;

    if-eqz v9, :cond_a

    .line 1679
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->title:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    goto :goto_5

    :cond_9
    const-string v0, ""

    :goto_5
    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1681
    :cond_a
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->badge:Landroid/widget/TextView;

    const/16 v9, 0x8

    if-eqz v0, :cond_c

    .line 1682
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 1683
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->badge:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1684
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->badge:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 1686
    :cond_b
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->badge:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1689
    :cond_c
    :goto_6
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->rating:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    .line 1690
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "0.0"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 1691
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->rating:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u2605 "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1692
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->rating:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 1694
    :cond_d
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->rating:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1698
    :cond_e
    :goto_7
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->poster:Landroid/widget/ImageView;

    const/4 v4, 0x0

    if-eqz v0, :cond_10

    .line 1699
    nop

    .line 1700
    nop

    .line 1702
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v6, "getCover"

    new-array v7, v11, [Ljava/lang/Class;

    invoke-virtual {v0, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v6, v11, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1703
    if-eqz v0, :cond_f

    .line 1704
    const-string v3, "getUrl"

    invoke-static {v0, v3}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1705
    :try_start_2
    const-string v6, "getThumbnail"

    invoke-static {v0, v6}, Lapp/patches/ui/MeUiHelper;->-$$Nest$sminvokeString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_8

    .line 1707
    :catchall_1
    move-exception v0

    goto :goto_9

    .line 1703
    :cond_f
    move-object v0, v4

    move-object v3, v0

    .line 1708
    :goto_8
    move-object v11, v0

    move-object v10, v3

    goto :goto_a

    .line 1707
    :catchall_2
    move-exception v0

    move-object v3, v4

    :goto_9
    move-object v11, v4

    move-object v10, v3

    .line 1709
    :goto_a
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 1710
    iget-object v9, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->poster:Landroid/widget/ImageView;

    const/16 v0, 0x84

    invoke-static {v8, v0}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smdp(Landroid/content/Context;I)I

    move-result v12

    const/16 v0, 0xc6

    invoke-static {v8, v0}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smdp(Landroid/content/Context;I)I

    move-result v13

    invoke-static/range {v8 .. v13}, Lapp/patches/ui/MeUiHelper;->-$$Nest$smloadHighResPoster(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1714
    :cond_10
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1715
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1716
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setScaleX(F)V

    .line 1717
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setScaleY(F)V

    .line 1718
    iget-object v0, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationY(F)V

    .line 1719
    iget-object v6, v2, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;->root:Landroid/view/View;

    new-instance v0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;

    move-object v2, v8

    move-object v3, v14

    move-object v4, v15

    move-object/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter$1;-><init>(Lapp/patches/ui/MeUiHelper$WatchlistAdapter;Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1725
    return-void

    .line 1641
    :cond_11
    :goto_b
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$b0;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1571
    invoke-virtual {p0, p1, p2}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;
    .locals 4

    .line 1617
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1618
    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    iget v1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->viewAllLayoutId:I

    if-eqz v1, :cond_0

    iget v1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->viewAllLayoutId:I

    goto :goto_0

    :cond_0
    iget v1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->itemLayoutId:I

    .line 1619
    :goto_0
    if-eqz v1, :cond_1

    .line 1620
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, p1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    goto :goto_1

    .line 1621
    :cond_1
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1622
    :goto_1
    new-instance v1, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;

    invoke-direct {v1, p1, v0, p2}, Lapp/patches/ui/MeUiHelper$WatchlistViewHolder;-><init>(Landroid/view/View;Landroid/content/Context;I)V

    return-object v1
.end method

.method setItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1592
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1593
    if-eqz p1, :cond_0

    .line 1594
    iget-object v0, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1596
    :cond_0
    invoke-virtual {p0}, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->notifyDataSetChanged()V

    .line 1597
    return-void
.end method

.method setSectionMeta(Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 1587
    iput-object p1, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->sectionRoot:Landroid/view/View;

    .line 1588
    iput-object p2, p0, Lapp/patches/ui/MeUiHelper$WatchlistAdapter;->totalBadgeCount:Ljava/lang/String;

    .line 1589
    return-void
.end method
