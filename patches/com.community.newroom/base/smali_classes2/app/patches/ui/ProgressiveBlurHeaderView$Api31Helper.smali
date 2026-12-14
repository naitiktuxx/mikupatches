.class public Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;
.super Ljava/lang/Object;
.source "ProgressiveBlurHeaderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/ProgressiveBlurHeaderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Api31Helper"
.end annotation


# instance fields
.field private bh:I

.field private bw:I

.field private heavyNode:Landroid/graphics/RenderNode;

.field private lastH:I

.field private lastW:I

.field private lightNode:Landroid/graphics/RenderNode;

.field private sourceNode:Landroid/graphics/RenderNode;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Lapp/patches/ui/ProgressiveBlurHeaderView;Landroid/graphics/Canvas;Landroid/view/View;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;)Z
    .locals 9

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v0, :cond_4

    if-gtz v1, :cond_0

    goto/16 :cond_4

    :cond_0
    div-int/lit8 v2, v0, 0x2

    const/4 v4, 0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/lit8 v3, v1, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget-object v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->sourceNode:Landroid/graphics/RenderNode;

    if-eqz v5, :cond_1

    iget v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lastW:I

    if-ne v5, v0, :cond_1

    iget v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lastH:I

    if-eq v5, v1, :cond_3

    :cond_1
    iput v0, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lastW:I

    iput v1, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lastH:I

    iput v2, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->bw:I

    iput v3, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->bh:I

    invoke-virtual {p1, v3}, Lapp/patches/ui/ProgressiveBlurHeaderView;->ensureShaders(I)V

    iget-object v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->sourceNode:Landroid/graphics/RenderNode;

    if-nez v5, :cond_2

    new-instance v5, Landroid/graphics/RenderNode;

    const-string v6, "BlurSrc"

    invoke-direct {v5, v6}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->sourceNode:Landroid/graphics/RenderNode;

    new-instance v5, Landroid/graphics/RenderNode;

    const-string v6, "BlurLight"

    invoke-direct {v5, v6}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lightNode:Landroid/graphics/RenderNode;

    new-instance v5, Landroid/graphics/RenderNode;

    const-string v6, "BlurHeavy"

    invoke-direct {v5, v6}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->heavyNode:Landroid/graphics/RenderNode;

    :cond_2
    const/4 v5, 0x0

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v5, v5, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    invoke-virtual {v6, v4}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lightNode:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v5, v5, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    invoke-virtual {v6, v4}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    const v7, 0x40d00000    # 6.5f

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v7, v7, v8}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    iget-object v6, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->heavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v5, v5, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    invoke-virtual {v6, v4}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    const v7, 0x41d00000    # 26.0f

    invoke-static {v7, v7, v8}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    :cond_3
    iget-object v4, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v4, v2, v3}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v5

    :try_start_0
    const v6, -0xf4f4f1

    invoke-virtual {v5, v6}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    int-to-float v6, v2

    int-to-float v7, v0

    div-float/2addr v6, v7

    int-to-float v7, v3

    int-to-float v8, v1

    div-float/2addr v7, v8

    invoke-virtual {v5, v6, v7}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {p3}, Landroid/view/View;->getScrollX()I

    move-result v7

    add-int/2addr v6, v7

    neg-int v6, v6

    int-to-float v6, v6

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v7

    invoke-virtual {p3}, Landroid/view/View;->getTop()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual {p3}, Landroid/view/View;->getScrollY()I

    move-result v8

    add-int/2addr v7, v8

    neg-int v7, v7

    int-to-float v7, v7

    invoke-virtual {v5, v6, v7}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    invoke-virtual {p3, v5}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v4}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v7, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->lightNode:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v2, v3}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual {v7}, Landroid/graphics/RenderNode;->endRecording()V

    iget-object v8, p0, Lapp/patches/ui/ProgressiveBlurHeaderView$Api31Helper;->heavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v8, v2, v3}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    invoke-virtual {v8}, Landroid/graphics/RenderNode;->endRecording()V

    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    move-result v6

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    int-to-float v1, v1

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    move v4, v3

    move v3, v2

    move-object v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p3

    invoke-virtual {v0, v7}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v0, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p3

    invoke-virtual {v0, v8}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    move-object v5, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v0, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v0

    invoke-virtual {v4}, Landroid/graphics/RenderNode;->endRecording()V

    const/4 v0, 0x0

    return v0

    :cond_4
    const/4 v0, 0x0

    return v0
.end method
