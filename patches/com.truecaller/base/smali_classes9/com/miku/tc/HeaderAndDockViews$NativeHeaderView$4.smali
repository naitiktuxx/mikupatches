.class Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;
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


# direct methods
.method constructor <init>(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private dragFrac(F)F
    .locals 3

    .line 160
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterPill(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 162
    invoke-direct {p0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->pillRestLeft()F

    move-result v2

    sub-float/2addr p1, v2

    div-float/2addr p1, v0

    .line 163
    const/high16 v0, 0x3e800000    # 0.25f

    sub-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    div-float/2addr p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private pillRestLeft()F
    .locals 4

    .line 150
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 151
    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterPill(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object v1

    invoke-virtual {v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    .line 155
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    .line 151
    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 152
    invoke-static {v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterPill(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object v1

    invoke-virtual {v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 153
    aget v0, v0, v3

    iget-object v1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterPill(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object v1

    invoke-virtual {v1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLeft()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    return v0

    .line 155
    :cond_0
    invoke-static {v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterPill(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->getLocationOnScreen([I)V

    .line 156
    aget v0, v0, v3

    int-to-float v0, v0

    return v0
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    .line 168
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 169
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 170
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 171
    :cond_0
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 172
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegSwitchedDuringDrag(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 173
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-static {p1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegDownRawX(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;F)V

    .line 175
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbScaleSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object p1

    const v2, 0x3e6147ae    # 0.22f

    invoke-virtual {p1, v2, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 176
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbScaleSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object p1

    const v0, 0x3f666666    # 0.9f

    invoke-virtual {p1, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    goto/16 :goto_1

    .line 177
    :cond_1
    const/4 v3, 0x2

    if-ne p1, v3, :cond_3

    .line 178
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetsegDownRawX(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)F

    move-result v2

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgettouchSlop(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)I

    move-result v2

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_2

    .line 179
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1, v1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 181
    :cond_2
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 182
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->dragFrac(F)F

    move-result p1

    .line 184
    iget-object v2, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbPosSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object v2

    const v3, 0x3e0f5c29    # 0.14f

    invoke-virtual {v2, v3, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 185
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbPosSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 186
    goto/16 :goto_1

    .line 187
    :cond_3
    const v3, 0x3dcccccd    # 0.1f

    const v4, 0x3ecccccd    # 0.4f

    const/high16 v5, 0x3e800000    # 0.25f

    const v6, 0x3ee66666    # 0.45f

    const/high16 v7, 0x3f800000    # 1.0f

    if-ne p1, v1, :cond_7

    .line 188
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->dragFrac(F)F

    move-result p1

    const/high16 v8, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v8

    if-ltz p1, :cond_4

    move p1, v1

    goto :goto_0

    :cond_4
    move p1, v2

    .line 190
    :goto_0
    iget-object v8, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v8}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbScaleSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object v8

    invoke-virtual {v8, v6, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 191
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v5}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbScaleSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object v5

    invoke-virtual {v5, v7}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 192
    iget-object v5, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v5}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbPosSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object v5

    invoke-virtual {v5, v4, v3}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 193
    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbPosSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object v3

    if-eqz p1, :cond_5

    move v0, v7

    :cond_5
    invoke-virtual {v3, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 194
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetmissedSelected(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Z

    move-result v0

    if-eq p1, v0, :cond_6

    .line 195
    iget-object v0, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v0, p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$mswitchCallsFilter(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 197
    :cond_6
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 198
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegSwitchedDuringDrag(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 199
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 200
    return v1

    .line 201
    :cond_7
    const/4 v8, 0x3

    if-ne p1, v8, :cond_9

    .line 202
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbScaleSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object p1

    invoke-virtual {p1, v6, v5}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 203
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbScaleSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object p1

    invoke-virtual {p1, v7}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 204
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbPosSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object p1

    invoke-virtual {p1, v4, v3}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 205
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetthumbPosSpring(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$Spring;

    move-result-object p1

    iget-object v3, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {v3}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetmissedSelected(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Z

    move-result v3

    if-eqz v3, :cond_8

    move v0, v7

    :cond_8
    invoke-virtual {p1, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 206
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegDragging(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 207
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1, v2}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fputsegSwitchedDuringDrag(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;Z)V

    .line 209
    :cond_9
    :goto_1
    iget-object p1, p0, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView$4;->this$0:Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;

    invoke-static {p1}, Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;->-$$Nest$fgetfilterMotion(Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;)Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 210
    return v1
.end method
