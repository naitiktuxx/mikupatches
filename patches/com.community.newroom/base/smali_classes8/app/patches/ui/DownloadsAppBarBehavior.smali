.class public Lapp/patches/ui/DownloadsAppBarBehavior;
.super Lcom/google/android/material/appbar/AppBarLayout$Behavior;
.source "DownloadsAppBarBehavior.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;-><init>()V

    return-void
.end method


# virtual methods
.method public D(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    instance-of v0, p2, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;

    invoke-static {v0, p3}, Lapp/patches/ui/DownloadsPerfHelper;->trackAppBarMotion(Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/MotionEvent;)V

    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->D(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public k(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-super {p0, p1, p2, p3}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->k(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    instance-of v0, p2, Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v0, :cond_1

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_1

    :cond_0
    move-object v0, p2

    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;

    invoke-static {v0, p3}, Lapp/patches/ui/DownloadsPerfHelper;->trackAppBarMotion(Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/MotionEvent;)V

    :cond_1
    return p1
.end method

.method public k0(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;I)Z
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->E()I

    move-result v0

    invoke-super {p0, p1, p2, p3}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->k0(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;I)Z

    move-result p1

    invoke-virtual {p0}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->E()I

    move-result p3

    invoke-static {p2, v0, p3}, Lapp/patches/ui/DownloadsPerfHelper;->onAppBarLayoutChild(Lcom/google/android/material/appbar/AppBarLayout;II)V

    return p1
.end method

.method public q0(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;II)Z
    .locals 0

    invoke-super/range {p0 .. p6}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->q0(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x1

    invoke-static {p6, p2}, Lapp/patches/ui/DownloadsPerfHelper;->setNestedScrolling(IZ)V

    :cond_0
    return p1
.end method

.method public r0(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;I)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->r0(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;I)V

    const/4 p1, 0x0

    invoke-static {p4, p1}, Lapp/patches/ui/DownloadsPerfHelper;->setNestedScrolling(IZ)V

    return-void
.end method
