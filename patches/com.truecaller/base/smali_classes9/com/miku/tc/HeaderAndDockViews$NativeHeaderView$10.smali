.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;-><init>(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

.field final synthetic val$moreDownPos:[F

.field final synthetic val$moreDragged:[Z


# direct methods
.method constructor <init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;[F[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    iput-object p2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDownPos:[F

    iput-object p3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDragged:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 276
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 277
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 278
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-interface {v3, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 279
    :cond_0
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDownPos:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    aput v4, v3, v2

    .line 280
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDownPos:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    aput v4, v3, v1

    .line 281
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDragged:[Z

    aput-boolean v2, v3, v2

    goto :goto_0

    .line 282
    :cond_1
    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    .line 283
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    iget-object v4, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDownPos:[F

    aget v4, v4, v2

    sub-float/2addr v3, v4

    float-to-double v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    iget-object v6, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDownPos:[F

    aget v6, v6, v1

    sub-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v5}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgettouchSlop(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)I

    move-result v5

    int-to-double v5, v5

    cmpl-double v3, v3, v5

    if-lez v3, :cond_2

    .line 284
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDragged:[Z

    aput-boolean v1, v3, v2

    .line 287
    :cond_2
    :goto_0
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetmoreMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    move-result-object v3

    invoke-virtual {v3, p2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 288
    if-ne v0, v1, :cond_5

    .line 289
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x190

    cmp-long p2, v3, v5

    if-ltz p2, :cond_3

    move p2, v1

    goto :goto_1

    :cond_3
    move p2, v2

    .line 290
    :goto_1
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDragged:[Z

    aget-boolean v0, v0, v2

    if-nez v0, :cond_4

    if-eqz p2, :cond_6

    .line 291
    :cond_4
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 292
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDragged:[Z

    aput-boolean v2, p1, v2

    .line 293
    return v1

    .line 295
    :cond_5
    const/4 p2, 0x3

    if-ne v0, p2, :cond_6

    .line 296
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 297
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$10;->val$moreDragged:[Z

    aput-boolean v2, p1, v2

    goto :goto_2

    .line 295
    :cond_6
    nop

    .line 299
    :goto_2
    return v2
.end method
