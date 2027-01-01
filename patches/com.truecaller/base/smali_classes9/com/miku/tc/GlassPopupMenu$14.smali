.class Lcom/miku/tc/GlassPopupMenu$14;
.super Ljava/lang/Object;
.source "GlassPopupMenu.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/GlassPopupMenu;->showPopup(Landroid/app/Activity;Landroid/view/View;Ljava/util/List;Ljava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 641
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 644
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 645
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 646
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$sfputsActiveStretching(Z)V

    .line 647
    invoke-static {p2}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smhandleCardPointer(Landroid/view/MotionEvent;)V

    .line 648
    return v0

    .line 650
    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 651
    invoke-static {p2}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smhandleCardPointer(Landroid/view/MotionEvent;)V

    .line 652
    return v0

    .line 654
    :cond_1
    if-ne p1, v0, :cond_3

    .line 655
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-static {p1, v1}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smrowIndexAt(FF)I

    move-result p1

    .line 656
    invoke-static {p2}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smreleaseCardFeedback(Landroid/view/MotionEvent;)V

    .line 657
    if-ltz p1, :cond_2

    invoke-static {p1}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smfireRow(I)V

    .line 658
    :cond_2
    return v0

    .line 660
    :cond_3
    const/4 v1, 0x3

    if-ne p1, v1, :cond_4

    .line 661
    invoke-static {p2}, Lcom/miku/tc/GlassPopupMenu;->-$$Nest$smreleaseCardFeedback(Landroid/view/MotionEvent;)V

    .line 662
    return v0

    .line 664
    :cond_4
    return v0
.end method
