.class final Lcom/miku/tc/HeaderAndDockViews;
.super Ljava/lang/Object;
.source "HeaderAndDockViews.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/HeaderAndDockViews$AzIndexView;,
        Lcom/miku/tc/HeaderAndDockViews$DockBadgeView;,
        Lcom/miku/tc/HeaderAndDockViews$ProfileCircleDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$VectorIconDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$InfoCircleDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$HdPillDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$VoBadgeDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$CallArrowDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$DockTabIconDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;,
        Lcom/miku/tc/HeaderAndDockViews$DockActiveCapsuleView;,
        Lcom/miku/tc/HeaderAndDockViews$NativeHeaderView;
    }
.end annotation


# direct methods
.method static bridge synthetic -$$Nest$smblendColor(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/miku/tc/HeaderAndDockViews;->blendColor(IIF)I

    move-result p0

    return p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blendColor(IIF)I
    .locals 4

    .line 1030
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 1031
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1032
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1033
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1034
    const/16 p1, 0xff

    invoke-static {p1, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method
