.class Lapp/patches/ui/DownloadsUiHelper$14;
.super Ljava/lang/Object;
.source "DownloadsUiHelper.java"

# interfaces
.implements Lcom/google/android/material/appbar/AppBarLayout$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/patches/ui/DownloadsUiHelper;->syncDownloadsBlurAndPadding(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final mAppBar:Lcom/google/android/material/appbar/AppBarLayout;

.field final mDownloadingContainer:Landroid/view/View;

.field final mFallbackRowH:I

.field final mInlineDownloadsRow:Landroid/view/View;

.field mLastCanManage:Z

.field mLastOffset:I

.field final mShiftPx:F

.field final mStickyDownloading:Landroid/view/View;

.field final mStickyDownloads:Landroid/view/View;

.field final mStickyManage:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;IF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mAppBar:Lcom/google/android/material/appbar/AppBarLayout;

    iput-object p2, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mDownloadingContainer:Landroid/view/View;

    iput-object p3, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mInlineDownloadsRow:Landroid/view/View;

    iput-object p4, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloading:Landroid/view/View;

    iput-object p5, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloads:Landroid/view/View;

    iput-object p6, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyManage:Landroid/view/View;

    iput p7, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mFallbackRowH:I

    iput p8, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mShiftPx:F

    const/4 p1, 0x0

    iput p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mLastOffset:I

    iput-boolean p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mLastCanManage:Z

    return-void
.end method


# virtual methods
.method public onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V
    .locals 6

    iput p2, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mLastOffset:I

    if-nez p1, :cond_have_bar

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mAppBar:Lcom/google/android/material/appbar/AppBarLayout;

    if-nez p1, :cond_have_bar

    return-void

    :cond_have_bar
    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mDownloadingContainer:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_no_dl

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_no_dl

    invoke-virtual {p1}, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I

    move-result v0

    if-lez v0, :cond_no_dl

    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mInlineDownloadsRow:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result p1

    sub-int/2addr v0, p1

    goto :goto_dist_ready

    :cond_no_dl
    move v0, v1

    :goto_dist_ready
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloads:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    if-gtz p1, :cond_row_h_ok

    iget p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mFallbackRowH:I

    :cond_row_h_ok
    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-gtz v0, :cond_check_max_dist

    move v0, p2

    goto :goto_progress_ready

    :cond_check_max_dist
    if-lt v0, p1, :cond_calc_progress

    move v0, v2

    goto :goto_progress_ready

    :cond_calc_progress
    int-to-float v0, v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    sub-float v0, p2, v0

    :goto_progress_ready
    const/high16 p1, 0x3f000000    # 0.5f

    cmpg-float v3, v0, p1

    const/high16 v4, 0x40000000    # 2.0f

    iget v5, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mShiftPx:F

    if-gtz v3, :cond_phase_two

    mul-float/2addr v4, v0

    sub-float v3, p2, v4

    neg-float p2, v5

    mul-float/2addr p2, v4

    iget-object v4, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloading:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setAlpha(F)V

    iget-object v4, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloading:Landroid/view/View;

    invoke-virtual {v4, p2}, Landroid/view/View;->setTranslationY(F)V

    iget-object p2, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloads:Landroid/view/View;

    invoke-virtual {p2, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object p2, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloads:Landroid/view/View;

    invoke-virtual {p2, v5}, Landroid/view/View;->setTranslationY(F)V

    iget-object p2, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mInlineDownloadsRow:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/View;->setAlpha(F)V

    cmpg-float p1, v0, p1

    if-gez p1, :cond_apply_manage

    const/4 v1, 0x1

    goto :cond_apply_manage

    :cond_phase_two
    sub-float/2addr v0, p1

    mul-float/2addr v0, v4

    sub-float/2addr p2, v0

    mul-float/2addr p2, v5

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloading:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloading:Landroid/view/View;

    neg-float v3, v5

    invoke-virtual {p1, v3}, Landroid/view/View;->setTranslationY(F)V

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloads:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyDownloads:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mInlineDownloadsRow:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_apply_manage
    iget-object p1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mStickyManage:Landroid/view/View;

    if-eqz p1, :cond_done

    iget-boolean p2, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mLastCanManage:Z

    if-eq p2, v1, :cond_done

    iput-boolean v1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mLastCanManage:Z

    invoke-virtual {p1, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_done
    return-void
.end method

.method public sync()V
    .locals 2

    iget-object v0, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mAppBar:Lcom/google/android/material/appbar/AppBarLayout;

    if-nez v0, :cond_has_bar

    return-void

    :cond_has_bar
    iget-object v1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mDownloadingContainer:Landroid/view/View;

    if-eqz v1, :cond_force_zero

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_force_zero

    invoke-virtual {v0}, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I

    move-result v1

    if-lez v1, :cond_force_zero

    iget v1, p0, Lapp/patches/ui/DownloadsUiHelper$14;->mLastOffset:I

    goto :goto_call

    :cond_force_zero
    const/4 v1, 0x0

    :goto_call
    invoke-virtual {p0, v0, v1}, Lapp/patches/ui/DownloadsUiHelper$14;->onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V

    return-void
.end method
