.class public final Lapp/patches/downloader/DownloadSelectorUiHelper;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;,
        Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applySelectorPillStyle(Landroid/widget/TextView;ZZ)V
    .locals 10

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0, v1, v2, v3, v2}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    const/4 v1, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v0, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const-string v3, "sans-serif-medium"

    invoke-static {v3, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_2

    const v4, -0xa0a09

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    const v4, 0x66f5f5f7

    const v5, 0x3f266666    # 0.65f

    :goto_0
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v5}, Landroid/view/View;->setAlpha(F)V

    if-eqz p1, :cond_3

    const-string p1, "ic_selector_dub"

    goto :goto_1

    :cond_3
    const-string p1, "ic_selector_season"

    :goto_1
    invoke-static {v0, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->getResDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v3, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v0, v5}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p1, v2, v2, v5, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_2

    :cond_4
    move-object p1, v3

    :goto_2
    const-string v5, "ic_selector_chevron_down"

    invoke-static {v0, v5}, Lapp/patches/downloader/DownloadSelectorUiHelper;->getResDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v4, v6}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v0, v4}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v5, v2, v2, v4, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_3

    :cond_5
    move-object v5, v3

    :goto_3
    invoke-virtual {p0, p1, v3, v5, v3}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x42c80000    # 100.0f

    invoke-static {v0, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v0

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_6

    const v4, -0xf4f4f5

    goto :goto_4

    :cond_6
    const v4, -0xececed

    :goto_4
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v4, 0x1cffffff

    invoke-virtual {v3, v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v4, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_7

    const v5, -0xddddde

    goto :goto_5

    :cond_7
    const v5, -0xd9d9da

    :goto_5
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v5, 0x58ffffff

    invoke-virtual {v4, v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v5, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_8

    const v6, -0xebebec

    const v7, 0x38ffffff

    goto :goto_6

    :cond_8
    const v6, -0xe5e5e6

    const v7, 0x33ffffff

    :goto_6
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v5, v0, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance p2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    new-array v0, v1, [I

    const v6, -0x101009e

    aput v6, v0, v2

    invoke-virtual {p2, v0, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v0, v1, [I

    const v1, 0x10100a7

    aput v1, v0, v2

    invoke-virtual {p2, v0, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v0, v2, [I

    invoke-virtual {p2, v0, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x22ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-direct {p1, v1, p2, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p0, p1, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V

    return-void
.end method

.method public static bindPickerOptionCard(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-static {v1}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v1, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v4, -0x1

    if-eqz v3, :cond_3

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v5, -0x2

    iput v5, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v1, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v1, v5}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v3, v5, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    int-to-float v3, v5

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p1, :cond_4

    const p1, 0x22e50914

    invoke-virtual {v5, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const p1, 0x3fa00000    # 1.25f

    invoke-static {v1, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result p1

    const v7, -0x7a1af6ec

    invoke-virtual {v5, p1, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_1

    :cond_4
    if-eqz v2, :cond_5

    const p1, -0xefeff0

    const v7, 0x28ffffff

    goto :goto_0

    :cond_5
    const p1, -0xe7e7e8

    const v7, 0x24ffffff

    :goto_0
    invoke-virtual {v5, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v5, p1, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :goto_1
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x22ffffff

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-direct {v2, v3, v5, p1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41f00000    # 30.0f

    invoke-static {v1, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result p1

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v1, v0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v2

    sget v3, Lcom/transsnet/downloader/R$id;->tv_name:I

    invoke-virtual {p0, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v3

    instance-of v5, v3, Landroid/widget/TextView;

    const/4 v7, 0x2

    if-eqz v5, :cond_6

    check-cast v3, Landroid/widget/TextView;

    const v5, -0x151516

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v3, p1, v6, v6, v6}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    :cond_6
    sget p1, Lcom/transsnet/downloader/R$id;->tv_name_selected:I

    invoke-virtual {p0, p1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_7

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const-string p1, "ic_sheet_check_red"

    invoke-static {v1, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->getResDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, v6, v6, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_7
    return-void
.end method

.method public static bindResolutionSegment(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Z)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$b0;->itemView:Landroid/view/View;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-static {v1}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v1, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setMinimumHeight(I)V

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v1, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, v4}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v6, -0x2

    iput v6, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    instance-of v6, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v6, :cond_3

    move-object v6, v3

    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v5, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v5, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v5, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v5, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    :cond_3
    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    sget v3, Lcom/transsnet/downloader/R$id;->iv_resolution:I

    invoke-virtual {p0, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v3

    const/16 v6, 0x8

    if-eqz v3, :cond_5

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    const-string v3, "tv_resolution"

    const-string v7, "id"

    invoke-static {v1, v3, v7}, Lapp/patches/downloader/DownloadSelectorUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {p0, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v1, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    if-eqz p1, :cond_7

    const/4 v3, 0x3

    new-array v3, v3, [I

    const v6, -0x1af6ec

    aput v6, v3, v5

    const v6, -0x2ff7ee

    const/4 v7, 0x1

    aput v6, v3, v7

    const v6, -0x47f8f0

    const/4 v7, 0x2

    aput v6, v3, v7

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v6, v7, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v6, v1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V

    move v3, v4

    const-string v1, "sans-serif-medium"

    goto :goto_1

    :cond_7
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    const v6, 0x20ffffff

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    const/4 v7, 0x0

    invoke-direct {v1, v6, v7, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v1, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V

    if-eqz v2, :cond_8

    const v1, -0x59595a

    goto :goto_0

    :cond_8
    const v1, -0x545455

    :goto_0
    move v3, v1

    const-string v1, "sans-serif"

    :goto_1
    sget v6, Lcom/transsnet/downloader/R$id;->tv_resolution_selected:I

    invoke-virtual {p0, v6}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object p0

    instance-of v6, p0, Landroid/widget/TextView;

    if-eqz v6, :cond_a

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 v6, 0x1

    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v1, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    instance-of v1, p0, Lcom/transsion/baseui/widget/GradientTextView;

    if-eqz v1, :cond_9

    move-object v1, p0

    check-cast v1, Lcom/transsion/baseui/widget/GradientTextView;

    invoke-virtual {v1, v3, v3, v3}, Lcom/transsion/baseui/widget/GradientTextView;->setGradientColors(III)V

    :cond_9
    invoke-static {v0, p0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->fitSegmentTextSize(Landroid/view/View;Landroid/widget/TextView;)V

    sget-object p0, Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;->INSTANCE:Lapp/patches/downloader/DownloadSelectorUiHelper$SegmentFitListener;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_a
    return-void
.end method

.method private static getResDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    const-string v0, "drawable"

    invoke-static {p0, p1, v0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static dpToPx(Landroid/content/Context;F)I
    .locals 1

    if-nez p0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static fitSegmentTextSize(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 6

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x2

    const/high16 v3, 0x41580000    # 13.5f

    invoke-static {v2, v3, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr p0, v2

    if-lez p0, :cond_3

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    int-to-float p0, p0

    cmpl-float v3, v2, p0

    if-lez v3, :cond_3

    div-float/2addr p0, v2

    mul-float/2addr v1, p0

    const/high16 p0, 0x41180000    # 9.5f

    invoke-static {v0, p0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    cmpg-float v0, v1, p0

    if-gez v0, :cond_3

    move v1, p0

    goto :goto_1

    :cond_2
    nop

    :cond_3
    :goto_1
    const/4 p0, 0x0

    invoke-virtual {p1, p0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method public static onAudioDataApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsnet/downloader/widget/DownloadResolutionTabView;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/transsnet/downloader/R$id;->tvLanguage:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x1

    if-gt p1, v1, :cond_2

    :cond_1
    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    invoke-static {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V

    return-void
.end method

.method public static onResolutionDataApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsnet/downloader/widget/DownloadResolutionTabView;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/transsnet/downloader/R$id;->quality_recycler_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_3

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v1, :cond_3

    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    if-ge p1, v1, :cond_2

    move p1, v1

    :cond_2
    invoke-virtual {v0}, Landroidx/recyclerview/widget/GridLayoutManager;->U()I

    move-result v1

    if-eq v1, p1, :cond_3

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->c0(I)V

    :cond_3
    invoke-static {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V

    return-void
.end method

.method public static onSeasonsCountApplied(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/transsnet/downloader/R$id;->iv_seasons:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-gt p1, v1, :cond_1

    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    invoke-static {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V

    return-void
.end method

.method public static setupPickerFromRoot(Landroidx/fragment/app/Fragment;Landroid/view/View;)V
    .locals 9

    if-nez p1, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "fl_root"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object v2, v0

    goto :goto_0

    :cond_2
    move-object v2, p1

    :goto_0
    sget v0, Lcom/transsnet/downloader/R$id;->cl_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    sget v0, Lcom/transsnet/downloader/R$id;->iv_close:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    sget v0, Lcom/transsnet/downloader/R$id;->rv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_3

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    move-object v5, v0

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    move-object v5, v0

    :goto_1
    sget v0, Lcom/transsnet/downloader/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    sget v0, Lcom/transsnet/downloader/R$id;->tv_all_episodes:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    sget v0, Lcom/transsnet/downloader/R$id;->divider:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setupPickerSheet(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static setupPickerSheet(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 9

    if-eqz p1, :cond_12

    if-nez p2, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p2, v2}, Landroid/view/View;->setAlpha(F)V

    const/high16 v2, -0x80000000

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    if-eqz v1, :cond_2

    const/high16 v2, -0x1000000

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->resolveBgColor(Landroid/content/Context;)I

    move-result v2

    :goto_0
    invoke-virtual {p2, v2}, Landroid/view/View;->setBackgroundColor(I)V

    const-string v2, "miku_picker_top_line"

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_4

    if-eqz v1, :cond_3

    const v3, 0x28ffffff

    goto :goto_1

    :cond_3
    const v3, 0x1effffff

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_4
    const-string v2, "miku_picker_handle"

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v5, 0x38ffffff

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v5}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setFocusable(Z)V

    :cond_5
    move-object/from16 v2, p7

    if-nez v2, :cond_6

    sget v2, Lcom/transsnet/downloader/R$id;->divider:I

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    :cond_6
    if-eqz v2, :cond_7

    const v4, 0x1cffffff

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_7
    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, -0x1

    instance-of v5, p5, Landroid/widget/TextView;

    if-eqz v5, :cond_8

    check-cast p5, Landroid/widget/TextView;

    invoke-virtual {p5, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p5, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p5, v3}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p5, v3}, Landroid/view/View;->setFocusable(Z)V

    :cond_8
    instance-of p5, p6, Landroid/widget/TextView;

    if-eqz p5, :cond_9

    check-cast p6, Landroid/widget/TextView;

    invoke-virtual {p6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p6, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p6, v3}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p6, v3}, Landroid/view/View;->setFocusable(Z)V

    :cond_9
    if-eqz p3, :cond_b

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p5

    if-eqz p5, :cond_a

    iput v2, p5, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v2, p5, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p3, p5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    const/high16 p5, 0x41600000    # 14.0f

    invoke-static {v0, p5}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result p5

    invoke-virtual {p3, p5, p5, p5, p5}, Landroid/view/View;->setPadding(IIII)V

    instance-of p5, p3, Landroid/widget/ImageView;

    if-eqz p5, :cond_b

    move-object p5, p3

    check-cast p5, Landroid/widget/ImageView;

    const p6, -0x171718

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p5, p6, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_b
    if-eqz p4, :cond_10

    const/4 p5, 0x2

    invoke-virtual {p4, p5}, Landroid/view/View;->setOverScrollMode(I)V

    sget p5, Lcom/transsnet/downloader/R$id;->rv:I

    invoke-virtual {p4, p5}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p6

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz p6, :cond_d

    invoke-virtual {v0, p6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_e

    :cond_d
    invoke-virtual {p4, p5, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p5

    if-eqz p5, :cond_e

    invoke-virtual {p5}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_e
    sget p5, Lcom/transsnet/downloader/R$id;->cl_content:I

    invoke-virtual {p2, p5}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p6

    if-nez p6, :cond_10

    new-instance p6, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;

    move-object v3, p6

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p4

    move-object v8, p3

    invoke-direct/range {v3 .. v8}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;-><init>(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V

    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p2, p0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p2, p6}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p4, p6}, Landroidx/recyclerview/widget/RecyclerView;->addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$q;)V

    invoke-virtual {p2, p5, p6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_10
    :goto_6
    return-void

    :cond_12
    goto :goto_6
.end method

.method public static syncTabView(Lcom/transsnet/downloader/widget/DownloadResolutionTabView;)V
    .locals 12

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_tab_lp_done

    move-object v3, v2

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v4}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_tab_lp_done
    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    sget v2, Lcom/transsnet/downloader/R$id;->llLanguage:I

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/transsnet/downloader/R$id;->tvLanguage:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    sget v4, Lcom/transsnet/downloader/R$id;->iv_seasons:I

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    sget v5, Lcom/transsnet/downloader/R$id;->quality_recycler_view:I

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    instance-of v5, v3, Landroid/widget/TextView;

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    move-object v5, v3

    check-cast v5, Landroid/widget/TextView;

    goto :goto_0

    :cond_2
    move-object v5, v6

    :goto_0
    instance-of v7, v4, Landroid/widget/TextView;

    if-eqz v7, :cond_3

    move-object v6, v4

    check-cast v6, Landroid/widget/TextView;

    :cond_3
    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v5, :cond_4

    invoke-static {v5, v7, v1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->applySelectorPillStyle(Landroid/widget/TextView;ZZ)V

    :cond_4
    if-eqz v6, :cond_5

    invoke-static {v6, v8, v1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->applySelectorPillStyle(Landroid/widget/TextView;ZZ)V

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-nez v9, :cond_6

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_6

    move v9, v7

    goto :goto_1

    :cond_6
    move v9, v8

    :goto_1
    if-eqz v6, :cond_7

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-nez v10, :cond_7

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-lez v10, :cond_7

    move v10, v7

    goto :goto_2

    :cond_7
    move v10, v8

    :goto_2
    if-eqz v2, :cond_c

    if-nez v9, :cond_8

    if-nez v10, :cond_8

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_8
    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_ll_lp_done

    move-object v4, v3

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v0, v11}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v11

    iput v11, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_ll_lp_done

    const/4 v4, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v3, :cond_a

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iput v8, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v11, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    if-eqz v9, :cond_9

    if-eqz v10, :cond_9

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    goto :goto_3

    :cond_9
    move v3, v8

    :goto_3
    invoke-virtual {v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    if-eqz v6, :cond_c

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v3, :cond_c

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iput v8, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v11, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c
    :goto_4
    instance-of v2, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_13

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    :goto_5
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v2

    if-lez v2, :cond_d

    invoke-virtual {p0, v8}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_5

    :cond_d
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0, v2, v8, v2, v8}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p0, v8}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    invoke-virtual {p0, v8}, Landroid/view/View;->setClipToOutline(Z)V

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Landroid/view/View;->setOverScrollMode(I)V

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v0, v2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_f

    instance-of v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_e

    move-object v3, v2

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    if-nez v9, :cond_rv_gap_top

    if-nez v10, :cond_rv_gap_top

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v0, v4}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    goto :goto_rv_lp_set

    :cond_rv_gap_top
    iput v8, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :goto_rv_lp_set
    nop

    :cond_e
    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_f
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    if-lez v2, :cond_11

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$m;

    move-result-object v3

    instance-of v4, v3, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v4, :cond_11

    check-cast v3, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/GridLayoutManager;->U()I

    move-result v4

    if-eq v4, v2, :cond_10

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/GridLayoutManager;->c0(I)V

    :cond_10
    :cond_11
    sget v2, Lcom/transsnet/downloader/R$id;->quality_recycler_view:I

    invoke-virtual {p0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v3, :cond_seg_tag_set

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_seg_tag_done

    invoke-virtual {p0, v2, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    if-eqz v2, :cond_seg_tag_done

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    goto :goto_seg_bg

    :cond_seg_tag_set
    invoke-virtual {p0, v2, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_seg_tag_done
    :goto_seg_bg
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v0, v3}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz v1, :cond_12

    const v1, -0xefeff0

    const v3, 0x2effffff

    goto :goto_6

    :cond_12
    const v1, -0xe7e7e8

    const v3, 0x29ffffff

    :goto_6
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v2, v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p0, v2, v0}, Lapp/patches/downloader/DownloadSelectorUiHelper;->setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V

    :cond_13
    return-void
.end method

.method public static setInsetBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;F)V
    .locals 11

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v10

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v6

    if-gtz v6, :cond_2

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v7, v8, v9, v10}, Landroid/view/View;->setPadding(IIII)V

    return-void

    :cond_2
    new-instance p2, Landroid/graphics/drawable/InsetDrawable;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v1, p2

    move-object v2, p1

    move v4, v6

    invoke-direct/range {v1 .. v6}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v7, v8, v9, v10}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method
