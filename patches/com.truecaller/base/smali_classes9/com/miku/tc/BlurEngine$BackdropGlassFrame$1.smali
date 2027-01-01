.class Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;
.super Landroid/view/ViewOutlineProvider;
.source "BlurEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/miku/tc/BlurEngine$BackdropGlassFrame;-><init>(Landroid/content/Context;Landroid/view/View;ZF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;


# direct methods
.method constructor <init>(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 492
    iput-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;->this$0:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 495
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    .line 496
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 497
    if-lez v3, :cond_3

    if-gtz v4, :cond_0

    goto :goto_2

    .line 498
    :cond_0
    iget-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;->this$0:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-static {p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->-$$Nest$fgetisCircle(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)Z

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    if-eqz p1, :cond_1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;->this$0:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-static {p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->-$$Nest$fgetcornerPx(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)F

    move-result p1

    :goto_0
    move v5, p1

    .line 499
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt p1, v1, :cond_2

    iget-object p1, p0, Lcom/miku/tc/BlurEngine$BackdropGlassFrame$1;->this$0:Lcom/miku/tc/BlurEngine$BackdropGlassFrame;

    invoke-static {p1}, Lcom/miku/tc/BlurEngine$BackdropGlassFrame;->-$$Nest$fgetisCircle(Lcom/miku/tc/BlurEngine$BackdropGlassFrame;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 500
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    sub-float/2addr p1, v0

    cmpg-float p1, v5, p1

    if-gez p1, :cond_2

    .line 501
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    .line 502
    int-to-float v0, v3

    int-to-float v1, v4

    invoke-static {p1, v0, v1, v5}, Lcom/miku/tc/BlurEngine;->buildSmoothRoundRect(Landroid/graphics/Path;FFF)V

    .line 503
    invoke-virtual {p2, p1}, Landroid/graphics/Outline;->setPath(Landroid/graphics/Path;)V

    .line 504
    goto :goto_1

    .line 505
    :cond_2
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 507
    :goto_1
    return-void

    .line 497
    :cond_3
    :goto_2
    return-void
.end method
