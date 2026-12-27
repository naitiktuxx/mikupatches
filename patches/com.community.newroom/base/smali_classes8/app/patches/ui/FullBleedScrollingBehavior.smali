.class public Lapp/patches/ui/FullBleedScrollingBehavior;
.super Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;
.source "FullBleedScrollingBehavior.java"


# instance fields
.field private lastLoggedTop:I

.field private overlayPx:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lapp/patches/ui/FullBleedScrollingBehavior;->lastLoggedTop:I

    iput p1, p0, Lapp/patches/ui/FullBleedScrollingBehavior;->overlayPx:I

    return-void
.end method


# virtual methods
.method public h(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
    .locals 1

    instance-of p1, p3, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Landroid/view/View;->getBottom()I

    move-result p1

    iget p3, p0, Lapp/patches/ui/FullBleedScrollingBehavior;->overlayPx:I

    sub-int/2addr p1, p3

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p3

    sub-int p3, p1, p3

    if-eqz p3, :cond_1

    invoke-static {p2, p3}, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V

    iget p2, p0, Lapp/patches/ui/FullBleedScrollingBehavior;->lastLoggedTop:I

    if-eq p2, p1, :cond_1

    iput p1, p0, Lapp/patches/ui/FullBleedScrollingBehavior;->lastLoggedTop:I

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public l(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    .locals 2

    invoke-virtual {p1, p2, p3}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onLayoutChild(Landroid/view/View;I)V

    invoke-virtual {p1, p2}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getDependencies(Landroid/view/View;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_3

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v1, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    iget p3, p0, Lapp/patches/ui/FullBleedScrollingBehavior;->overlayPx:I

    sub-int/2addr p1, p3

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p3

    sub-int p3, p1, p3

    if-eqz p3, :cond_1

    invoke-static {p2, p3}, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V

    :cond_1
    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method public m(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIII)Z
    .locals 6

    invoke-static {p5}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p5

    if-gtz p5, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p5

    :cond_0
    if-lez p5, :cond_1

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p5, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v5, p6

    invoke-virtual/range {v0 .. v5}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onMeasureChild(Landroid/view/View;IIII)V

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public setOverlayPx(I)V
    .locals 0

    iput p1, p0, Lapp/patches/ui/FullBleedScrollingBehavior;->overlayPx:I

    return-void
.end method

.method public w(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
