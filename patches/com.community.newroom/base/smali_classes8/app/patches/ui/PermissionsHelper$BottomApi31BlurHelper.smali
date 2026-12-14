.class final Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;
.super Ljava/lang/Object;
.source "PermissionsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PermissionsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BottomApi31BlurHelper"
.end annotation


# instance fields
.field private heavyNode:Landroid/graphics/RenderNode;

.field private lastH:I

.field private lastW:I

.field private lightNode:Landroid/graphics/RenderNode;

.field private sourceNode:Landroid/graphics/RenderNode;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1506
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lapp/patches/ui/PermissionsHelper-IA;)V
    .locals 0

    invoke-direct {p0}, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;-><init>()V

    return-void
.end method


# virtual methods
.method draw(Landroid/view/View;Landroid/graphics/Canvas;Landroid/view/View;Landroid/graphics/Paint;Landroid/graphics/Paint;)Z
    .locals 16

    .line 1519
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v4

    .line 1520
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v5

    .line 1521
    const/4 v8, 0x0

    if-lez v4, :cond_5

    if-lez v5, :cond_5

    if-nez v3, :cond_0

    goto/16 :goto_2

    .line 1524
    :cond_0
    div-int/lit8 v0, v4, 0x2

    const/4 v9, 0x1

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1525
    div-int/lit8 v0, v5, 0x2

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1527
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    if-eqz v0, :cond_1

    iget v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lastW:I

    if-ne v0, v4, :cond_1

    iget v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lastH:I

    if-eq v0, v5, :cond_3

    .line 1528
    :cond_1
    iput v4, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lastW:I

    .line 1529
    iput v5, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lastH:I

    .line 1530
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    if-nez v0, :cond_2

    .line 1531
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v10, "MikuBottomBlurSrc"

    invoke-direct {v0, v10}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    .line 1532
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v10, "MikuBottomBlurLight"

    invoke-direct {v0, v10}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lightNode:Landroid/graphics/RenderNode;

    .line 1533
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v10, "MikuBottomBlurHeavy"

    invoke-direct {v0, v10}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->heavyNode:Landroid/graphics/RenderNode;

    .line 1535
    :cond_2
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v8, v8, v6, v7}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1536
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v9}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 1537
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lightNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v8, v8, v6, v7}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1538
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lightNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v9}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 1539
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->heavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v8, v8, v6, v7}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1540
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->heavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v9}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 1542
    :try_start_0
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lightNode:Landroid/graphics/RenderNode;

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 1543
    const/high16 v11, 0x40d00000    # 6.5f

    invoke-static {v11, v11, v10}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v10

    .line 1542
    invoke-virtual {v0, v10}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 1544
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->heavyNode:Landroid/graphics/RenderNode;

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 1545
    const/high16 v11, 0x41d00000    # 26.0f

    invoke-static {v11, v11, v10}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v10

    .line 1544
    invoke-virtual {v0, v10}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1547
    goto :goto_0

    .line 1546
    :catchall_0
    move-exception v0

    .line 1551
    :cond_3
    :goto_0
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v10

    sub-int/2addr v0, v10

    invoke-virtual {v3}, Landroid/view/View;->getScrollX()I

    move-result v10

    add-int/2addr v0, v10

    .line 1552
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTop()I

    move-result v10

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v11

    sub-int/2addr v10, v11

    invoke-virtual {v3}, Landroid/view/View;->getScrollY()I

    move-result v11

    add-int/2addr v10, v11

    .line 1554
    iget-object v11, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v6, v7}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1556
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->-$$Nest$smisOledActive(Landroid/content/Context;)Z

    move-result v12

    if-eqz v12, :cond_4

    const/high16 v12, -0x1000000

    goto :goto_1

    :cond_4
    const v12, -0xf4f4f1

    :goto_1
    invoke-virtual {v11, v12}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 1557
    int-to-float v12, v6

    int-to-float v4, v4

    div-float v13, v12, v4

    int-to-float v14, v7

    int-to-float v5, v5

    div-float v15, v14, v5

    invoke-virtual {v11, v13, v15}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    .line 1558
    neg-int v0, v0

    int-to-float v0, v0

    neg-int v10, v10

    int-to-float v10, v10

    invoke-virtual {v11, v0, v10}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 1559
    invoke-virtual {v3, v11}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1561
    :try_start_3
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1562
    nop

    .line 1564
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lightNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v6, v7}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 1565
    iget-object v3, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v3}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 1566
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lightNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1568
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->heavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v6, v7}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 1569
    iget-object v3, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v3}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 1570
    iget-object v0, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->heavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1572
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 1573
    div-float/2addr v4, v12

    div-float/2addr v5, v14

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1575
    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    move v5, v12

    move v6, v14

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v0

    .line 1576
    iget-object v3, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->lightNode:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 1577
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v7, p4

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1578
    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1580
    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v0

    .line 1581
    iget-object v3, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->heavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 1582
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v7, p5

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1583
    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1585
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 1586
    return v9

    .line 1561
    :catchall_1
    move-exception v0

    iget-object v2, v1, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->sourceNode:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1562
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1587
    :catchall_2
    move-exception v0

    .line 1588
    return v8

    .line 1522
    :cond_5
    :goto_2
    return v8
.end method
