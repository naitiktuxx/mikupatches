.class public final Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroidx/recyclerview/widget/RecyclerView$q;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/downloader/DownloadSelectorUiHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PickerDragController"
.end annotation


# instance fields
.field private final closeView:Landroid/view/View;

.field private final contentView:Landroid/view/View;

.field private dismissed:Z

.field private downRawX:F

.field private downRawY:F

.field private dragging:Z

.field private final fragment:Landroidx/fragment/app/Fragment;

.field private lastRawY:F

.field private final rootScrim:Landroid/view/View;

.field private final rv:Landroidx/recyclerview/widget/RecyclerView;

.field private startedAtTop:Z

.field private final touchSlop:I

.field private velocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->fragment:Landroidx/fragment/app/Fragment;

    iput-object p2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->rootScrim:Landroid/view/View;

    iput-object p3, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    iput-object p4, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->rv:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p5, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->closeView:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->touchSlop:I

    return-void
.end method

.method private addMovement(Landroid/view/MotionEvent;)V
    .locals 1

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_1
    return-void
.end method

.method private applyDelta(F)V
    .locals 1

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    add-float/2addr v0, p1

    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_0

    const/4 v0, 0x0

    :cond_0
    iget-object p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    invoke-direct {p0, v0}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->updateScrimForTranslation(F)V

    return-void
.end method

.method private finishDrag()V
    .locals 7

    const/4 v0, 0x0

    iget-object v1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_0

    const/16 v0, 0x3e8

    invoke-virtual {v1, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    :cond_0
    invoke-direct {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->recycleVelocityTracker()V

    iget-boolean v1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    iget-object v2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTranslationY()F

    move-result v2

    iget-object v3, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    if-gtz v3, :cond_1

    iget-object v3, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x43a00000    # 320.0f

    invoke-static {v3, v4}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    :cond_1
    int-to-float v3, v3

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v4, v3

    iget-object v5, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x42f00000    # 120.0f

    invoke-static {v5, v6}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-object v5, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v5, v6}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dismissed:Z

    if-nez v1, :cond_3

    cmpl-float v1, v2, v4

    if-gez v1, :cond_2

    const v1, 0x44548000    # 850.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    cmpl-float v0, v2, v5

    if-lez v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dismissed:Z

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_3
    const/4 v0, 0x0

    cmpl-float v1, v2, v0

    if-lez v1, :cond_4

    iget-object v1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_4
    return-void
.end method

.method private initVelocityTracker(Landroid/view/MotionEvent;)V
    .locals 1

    invoke-direct {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->recycleVelocityTracker()V

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method private recycleVelocityTracker()V
    .locals 1

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private updateScrimForTranslation(F)V
    .locals 2

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x43a00000    # 320.0f

    invoke-static {v0, v1}, Lapp/patches/downloader/DownloadSelectorUiHelper;->dpToPx(Landroid/content/Context;F)I

    move-result v0

    :cond_0
    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gez v1, :cond_1

    const/4 p1, 0x0

    :cond_1
    cmpl-float v1, p1, v0

    if-lez v1, :cond_2

    move p1, v0

    :cond_2
    const/high16 v0, 0x43000000    # 128.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->rootScrim:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method


# virtual methods
.method public a(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V
    .locals 1

    invoke-direct {p0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    return-void

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    sub-float p2, p1, p2

    invoke-direct {p0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->applyDelta(F)V

    iput p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    return-void

    :cond_1
    invoke-direct {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->finishDrag()V

    return-void
.end method

.method public b(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_4

    return v1

    :cond_0
    invoke-direct {p0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->addMovement(Landroid/view/MotionEvent;)V

    iget-boolean v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    iget-boolean v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->startedAtTop:Z

    if-eqz v0, :cond_3

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawY:F

    sub-float/2addr p1, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawX:F

    sub-float/2addr v0, v2

    iget v2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->touchSlop:I

    int-to-float v2, v2

    cmpl-float v2, p1, v2

    if-lez v2, :cond_3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    iget-object p2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-interface {p2, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_2
    return p1

    :cond_3
    return v1

    :cond_4
    invoke-direct {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->recycleVelocityTracker()V

    iput-boolean v1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    return v1

    :cond_5
    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawY:F

    iput v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    iput-boolean v1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->startedAtTop:Z

    invoke-direct {p0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->initVelocityTracker(Landroid/view/MotionEvent;)V

    return v1
.end method

.method public c(Z)V
    .locals 0

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    iget-object p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    invoke-direct {p0, p1}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->updateScrimForTranslation(F)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    const/4 p2, 0x3

    if-eq p1, p2, :cond_4

    return v0

    :cond_0
    invoke-direct {p0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->addMovement(Landroid/view/MotionEvent;)V

    iget-boolean p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    if-nez p1, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawY:F

    sub-float/2addr p1, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawX:F

    sub-float/2addr v1, v2

    iget v2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->touchSlop:I

    int-to-float v2, v2

    cmpl-float v2, p1, v2

    if-lez v2, :cond_2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    iget-object p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_1
    return v0

    :cond_2
    iget-boolean p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    if-eqz p1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    sub-float p2, p1, p2

    invoke-direct {p0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->applyDelta(F)V

    iput p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    :cond_3
    return v0

    :cond_4
    invoke-direct {p0}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->finishDrag()V

    return v0

    :cond_5
    iget-object p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->downRawY:F

    iput p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->lastRawY:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dragging:Z

    iput-boolean v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->startedAtTop:Z

    invoke-direct {p0, p2}, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->initVelocityTracker(Landroid/view/MotionEvent;)V

    return v0
.end method

.method public run()V
    .locals 2

    iget-boolean v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->dismissed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->contentView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->rootScrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lapp/patches/downloader/DownloadSelectorUiHelper$PickerDragController;->closeView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_0
    return-void
.end method
