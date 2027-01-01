.class final Lcom/miku/tc/BlurEngine;
.super Ljava/lang/Object;
.source "BlurEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/BlurEngine$SeamlessBlurView;,
        Lcom/miku/tc/BlurEngine$BackdropGlassFrame;,
        Lcom/miku/tc/BlurEngine$SurfaceSpotlightDrawable;
    }
.end annotation


# static fields
.field private static final BLUR_RADIUS:F = 22.0f

.field private static final DOCK_BLUR_RADIUS_FULL:F = 25.0f

.field private static final LOC_SRC:[I

.field private static final LOC_VIEW:[I

.field private static final MIN_REFRESH_NS:J = 0xf42400L

.field private static final MSG_ACTIVE_WINDOW_NS:J = 0x26be3680L

.field private static final MSG_REFRESH_NS:J = 0x16e3600L

.field private static final POPUP_BLUR_RADIUS_STOCK_PX:F = 160.0f

.field private static final SEGMENT_BLUR_RADIUS_FULL:F = 25.0f

.field private static final SETTLE_STEP_NS:J = 0x7270e00L

.field private static final SETTLE_WINDOW_NS:J = 0x35a4e900L

.field private static final STOCK_DENSITY:F = 3.5f

.field static final SURFACE_DEFAULT:I = 0x0

.field static final SURFACE_DOCK:I = 0x1

.field static final SURFACE_POPUP:I = 0x3

.field static final SURFACE_SEGMENT:I = 0x2

.field static final SURFACE_TOP_BTN:I = 0x4

.field private static final TOP_BTN_BLUR_RADIUS_FULL:F = 20.0f

.field private static volatile sDirty:Z

.field private static sDockNode:Landroid/graphics/RenderNode;

.field private static sHeavyNode:Landroid/graphics/RenderNode;

.field private static volatile sInBlurDraw:Z

.field private static sLastDark:Z

.field private static sLastFragTx:F

.field private static sLastListTy:F

.field private static sLastScroll:F

.field private static sLastSnapshotNs:J

.field private static sLastTab:I

.field private static volatile sLastTouchNs:J

.field private static sNodeH:I

.field private static sNodeW:I

.field private static sPopupNode:Landroid/graphics/RenderNode;

.field private static sSegmentNode:Landroid/graphics/RenderNode;

.field private static volatile sSettleUntilNs:J

.field private static sSrcNode:Landroid/graphics/RenderNode;

.field private static sTopBtnNode:Landroid/graphics/RenderNode;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsHeavyNode()Landroid/graphics/RenderNode;
    .locals 1

    sget-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 61
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/BlurEngine;->sDirty:Z

    .line 65
    const/4 v1, -0x1

    sput v1, Lcom/miku/tc/BlurEngine;->sLastTab:I

    .line 69
    sput-boolean v0, Lcom/miku/tc/BlurEngine;->sLastDark:Z

    .line 81
    const/4 v0, 0x2

    new-array v1, v0, [I

    sput-object v1, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    .line 82
    new-array v0, v0, [I

    sput-object v0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;
    .locals 1

    .line 115
    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 116
    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {p0, p0, v0}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 117
    new-instance v0, Landroid/graphics/BlendModeColorFilter;

    invoke-direct {v0, p1, p2}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v0, p0}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 118
    new-instance p1, Landroid/graphics/BlendModeColorFilter;

    invoke-direct {p1, p3, p4}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {p1, p0}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method static buildSmoothRoundRect(Landroid/graphics/Path;FFF)V
    .locals 12

    .line 146
    invoke-virtual {p0}, Landroid/graphics/Path;->rewind()V

    .line 147
    const/4 v7, 0x0

    cmpg-float v0, p1, v7

    if-lez v0, :cond_3

    cmpg-float v0, p2, v7

    if-gtz v0, :cond_0

    goto/16 :goto_0

    .line 148
    :cond_0
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 149
    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 150
    cmpg-float v2, v5, v1

    if-gtz v2, :cond_1

    .line 151
    const/4 v2, 0x0

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    move-object v0, p0

    move v3, p1

    move v4, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 152
    return-void

    .line 155
    :cond_1
    sub-float v1, v0, v1

    cmpl-float v1, v5, v1

    if-ltz v1, :cond_2

    .line 156
    const/4 v2, 0x0

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    move v6, v5

    move-object v0, p0

    move v3, p1

    move v4, p2

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 157
    return-void

    .line 160
    :cond_2
    const v2, 0x3fb0a3d7    # 1.38f

    mul-float/2addr v2, v5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 161
    const v0, 0x3e8f5c29    # 0.28f

    mul-float v2, v5, v0

    .line 162
    invoke-virtual {p0, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 163
    sub-float v8, p1, v6

    invoke-virtual {p0, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 164
    sub-float v3, p1, v2

    move v4, v2

    const/4 v2, 0x0

    move v5, p1

    move-object v0, p0

    move v1, v3

    move v3, p1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 165
    move v10, v4

    move v9, v6

    sub-float v11, p2, v9

    invoke-virtual {p0, p1, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 166
    sub-float v2, p2, v10

    move v6, p2

    move v4, p2

    move v3, v1

    move v5, v8

    move v1, p1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 167
    invoke-virtual {p0, v9, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 168
    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, v2

    move v1, v10

    move v6, v11

    move v2, p2

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 169
    move v4, v1

    invoke-virtual {p0, v7, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 170
    const/4 v4, 0x0

    const/4 v6, 0x0

    move v2, v1

    const/4 v1, 0x0

    move v3, v2

    move v5, v9

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 171
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 172
    return-void

    .line 147
    :cond_3
    :goto_0
    return-void
.end method

.method static drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;)Z
    .locals 1

    .line 303
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/miku/tc/BlurEngine;->drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;I)Z

    move-result p0

    return p0
.end method

.method static drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;I)Z
    .locals 11

    .line 307
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_c

    invoke-virtual {p2}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 308
    :cond_0
    sget-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    .line 309
    const/4 v1, 0x2

    const/4 v3, 0x1

    if-ne p3, v3, :cond_1

    sget-object v4, Lcom/miku/tc/BlurEngine;->sDockNode:Landroid/graphics/RenderNode;

    if-eqz v4, :cond_1

    sget-object v0, Lcom/miku/tc/BlurEngine;->sDockNode:Landroid/graphics/RenderNode;

    goto :goto_0

    .line 310
    :cond_1
    if-ne p3, v1, :cond_2

    sget-object v4, Lcom/miku/tc/BlurEngine;->sSegmentNode:Landroid/graphics/RenderNode;

    if-eqz v4, :cond_2

    sget-object v0, Lcom/miku/tc/BlurEngine;->sSegmentNode:Landroid/graphics/RenderNode;

    goto :goto_0

    .line 311
    :cond_2
    const/4 v4, 0x4

    if-ne p3, v4, :cond_3

    sget-object v4, Lcom/miku/tc/BlurEngine;->sTopBtnNode:Landroid/graphics/RenderNode;

    if-eqz v4, :cond_3

    sget-object v0, Lcom/miku/tc/BlurEngine;->sTopBtnNode:Landroid/graphics/RenderNode;

    goto :goto_0

    .line 312
    :cond_3
    const/4 v4, 0x3

    if-ne p3, v4, :cond_4

    sget-object p3, Lcom/miku/tc/BlurEngine;->sPopupNode:Landroid/graphics/RenderNode;

    if-eqz p3, :cond_4

    sget-object v0, Lcom/miku/tc/BlurEngine;->sPopupNode:Landroid/graphics/RenderNode;

    .line 313
    :cond_4
    :goto_0
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result p3

    if-eqz p3, :cond_b

    if-eqz p1, :cond_b

    sget p3, Lcom/miku/tc/BlurEngine;->sNodeW:I

    if-lez p3, :cond_b

    sget p3, Lcom/miku/tc/BlurEngine;->sNodeH:I

    if-gtz p3, :cond_5

    goto/16 :goto_3

    .line 315
    :cond_5
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result p3

    .line 316
    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v4

    .line 317
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x3a83126f    # 0.001f

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_a

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v5, v5, v6

    if-gez v5, :cond_6

    goto/16 :goto_2

    .line 318
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getPivotX()F

    move-result v5

    .line 319
    invoke-virtual {p0}, Landroid/view/View;->getPivotY()F

    move-result v6

    .line 322
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v7, v7, Landroid/view/View;

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v7, :cond_7

    .line 323
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 324
    sget-object v9, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    invoke-virtual {v7, v9}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 325
    sget-object v7, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget v7, v7, v2

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v9

    add-int/2addr v7, v9

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v9

    sub-int/2addr v7, v9

    int-to-float v7, v7

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v9

    add-float/2addr v7, v9

    .line 326
    sget-object v9, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget v9, v9, v3

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v10

    add-int/2addr v9, v10

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v10

    sub-int/2addr v9, v10

    int-to-float v9, v9

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result p0

    add-float/2addr v9, p0

    .line 327
    goto :goto_1

    .line 328
    :cond_7
    sget-object v7, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    invoke-virtual {p0, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 329
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget p0, p0, v2

    int-to-float p0, p0

    sub-float v7, v8, p3

    mul-float/2addr v7, v5

    sub-float v7, p0, v7

    .line 330
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget p0, p0, v3

    int-to-float p0, p0

    sub-float v9, v8, v4

    mul-float/2addr v9, v6

    sub-float v9, p0, v9

    .line 332
    :goto_1
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 334
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    aget p0, p0, v2

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result v10

    sub-float/2addr p0, v10

    sub-float/2addr v7, p0

    .line 335
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    aget p0, p0, v3

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    sub-float/2addr p0, p1

    sub-float/2addr v9, p0

    .line 336
    sget p0, Lcom/miku/tc/BlurEngine;->sNodeW:I

    int-to-float p0, p0

    sget p1, Lcom/miku/tc/BlurEngine;->sNodeW:I

    div-int/2addr p1, v1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    .line 337
    sget p1, Lcom/miku/tc/BlurEngine;->sNodeH:I

    int-to-float p1, p1

    sget v10, Lcom/miku/tc/BlurEngine;->sNodeH:I

    div-int/2addr v10, v1

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p1, v1

    .line 338
    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    .line 340
    cmpl-float v1, p3, v8

    if-nez v1, :cond_8

    cmpl-float v1, v4, v8

    if-eqz v1, :cond_9

    .line 341
    :cond_8
    div-float p3, v8, p3

    div-float/2addr v8, v4

    invoke-virtual {p2, p3, v8, v5, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 343
    :cond_9
    neg-float p3, v7

    neg-float v1, v9

    invoke-virtual {p2, p3, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 344
    invoke-virtual {p2, p0, p1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 345
    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 346
    invoke-virtual {p2}, Landroid/graphics/Canvas;->restore()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 347
    return v3

    .line 317
    :cond_a
    :goto_2
    return v2

    .line 348
    :catchall_0
    move-exception p0

    .line 349
    return v2

    .line 313
    :cond_b
    :goto_3
    return v2

    .line 307
    :cond_c
    :goto_4
    return v2
.end method

.method static isInBlurDraw()Z
    .locals 1

    .line 87
    sget-boolean v0, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    return v0
.end method

.method private static makeSurfaceNode(Ljava/lang/String;IILandroid/graphics/RenderEffect;)Landroid/graphics/RenderNode;
    .locals 1

    .line 128
    new-instance v0, Landroid/graphics/RenderNode;

    invoke-direct {v0, p0}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    .line 129
    const/4 p0, 0x0

    invoke-virtual {v0, p0, p0, p1, p2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 130
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 131
    invoke-virtual {v0, p3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 132
    return-object v0
.end method

.method static markDirty(Z)V
    .locals 4

    .line 95
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/BlurEngine;->sDirty:Z

    .line 96
    if-eqz p0, :cond_0

    .line 97
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0x35a4e900

    add-long/2addr v0, v2

    sput-wide v0, Lcom/miku/tc/BlurEngine;->sSettleUntilNs:J

    .line 99
    :cond_0
    return-void
.end method

.method static noteUserTouch()V
    .locals 2

    .line 91
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sput-wide v0, Lcom/miku/tc/BlurEngine;->sLastTouchNs:J

    .line 92
    return-void
.end method

.method private static popupBlurRadiusHalfRes(Landroid/content/Context;)F
    .locals 1

    .line 122
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40600000    # 3.5f

    .line 123
    :goto_0
    const v0, 0x4236db6e

    mul-float/2addr p0, v0

    .line 124
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p0, v0

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x42a00000    # 80.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method private static recordChildNode(Landroid/graphics/RenderNode;Landroid/graphics/RenderNode;II)V
    .locals 0

    .line 136
    invoke-virtual {p0, p2, p3}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object p2

    .line 138
    :try_start_0
    invoke-virtual {p2, p1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    invoke-virtual {p0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 141
    nop

    .line 142
    return-void

    .line 140
    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 141
    throw p1
.end method

.method static refreshSnapshot(Landroid/view/View;IFFZ)Z
    .locals 6

    .line 198
    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/miku/tc/BlurEngine;->refreshSnapshot(Landroid/view/View;Landroid/view/View;IFFZ)Z

    move-result p0

    return p0
.end method

.method static refreshSnapshot(Landroid/view/View;Landroid/view/View;IFFZ)Z
    .locals 17

    .line 202
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    const/4 v5, 0x0

    if-lt v3, v4, :cond_11

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_11

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    if-gtz v3, :cond_0

    move/from16 v16, v5

    goto/16 :goto_a

    .line 205
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 206
    if-nez p5, :cond_1

    sget-object v6, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    if-eqz v6, :cond_1

    sget-wide v6, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long v6, v3, v6

    const-wide/32 v8, 0xf42400

    cmp-long v6, v6, v8

    if-gez v6, :cond_1

    .line 207
    return v5

    .line 209
    :cond_1
    sput-wide v3, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    .line 210
    sput-boolean v5, Lcom/miku/tc/BlurEngine;->sDirty:Z

    .line 211
    sput v2, Lcom/miku/tc/BlurEngine;->sLastTab:I

    .line 212
    sput p3, Lcom/miku/tc/BlurEngine;->sLastScroll:F

    .line 213
    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v3

    sput v3, Lcom/miku/tc/BlurEngine;->sLastFragTx:F

    .line 214
    sput p4, Lcom/miku/tc/BlurEngine;->sLastListTy:F

    .line 216
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 217
    invoke-static {v3}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v4

    .line 218
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v6

    .line 219
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v7

    .line 220
    div-int/lit8 v8, v6, 0x2

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 221
    div-int/lit8 v10, v7, 0x2

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 223
    sput-boolean v9, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    .line 225
    :try_start_0
    sget v11, Lcom/miku/tc/BlurEngine;->sNodeW:I

    if-ne v11, v6, :cond_3

    sget v11, Lcom/miku/tc/BlurEngine;->sNodeH:I

    if-ne v11, v7, :cond_3

    sget-boolean v11, Lcom/miku/tc/BlurEngine;->sLastDark:Z

    if-ne v11, v4, :cond_3

    sget-object v11, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    if-eqz v11, :cond_3

    sget-object v11, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    if-nez v11, :cond_2

    goto :goto_0

    :cond_2
    move v11, v5

    goto :goto_1

    :cond_3
    :goto_0
    move v11, v9

    .line 226
    :goto_1
    if-eqz v11, :cond_8

    .line 227
    sput v6, Lcom/miku/tc/BlurEngine;->sNodeW:I

    .line 228
    sput v7, Lcom/miku/tc/BlurEngine;->sNodeH:I

    .line 229
    sput-boolean v4, Lcom/miku/tc/BlurEngine;->sLastDark:Z

    .line 230
    new-instance v11, Landroid/graphics/RenderNode;

    const-string v12, "MikuTcSharedSrc"

    invoke-direct {v11, v12}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v11, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    .line 231
    sget-object v11, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v5, v5, v8, v10}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 232
    sget-object v11, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v11, v9}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 234
    const-string v11, "MikuTcSharedHeavy"

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 235
    const/high16 v13, 0x41b00000    # 22.0f

    invoke-static {v13, v13, v12}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v12

    .line 234
    invoke-static {v11, v8, v10, v12}, Lcom/miku/tc/BlurEngine;->makeSurfaceNode(Ljava/lang/String;IILandroid/graphics/RenderEffect;)Landroid/graphics/RenderNode;

    move-result-object v11

    sput-object v11, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    .line 238
    const-string v11, "MikuTcDockBlur"

    .line 239
    const v12, -0x660a0a0b

    const/high16 v13, 0x41480000    # 12.5f

    if-eqz v4, :cond_4

    .line 240
    sget-object v14, Landroid/graphics/BlendMode;->OVERLAY:Landroid/graphics/BlendMode;

    sget-object v15, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move/from16 v16, v5

    const v5, -0x7f99999a

    move/from16 p3, v9

    const v9, -0x4cd9d9da

    :try_start_1
    invoke-static {v13, v5, v14, v9, v15}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v5

    goto :goto_2

    .line 241
    :cond_4
    move/from16 v16, v5

    move/from16 p3, v9

    sget-object v5, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    sget-object v9, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    const v14, -0x4c99999a

    invoke-static {v13, v14, v5, v12, v9}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v5

    .line 238
    :goto_2
    invoke-static {v11, v8, v10, v5}, Lcom/miku/tc/BlurEngine;->makeSurfaceNode(Ljava/lang/String;IILandroid/graphics/RenderEffect;)Landroid/graphics/RenderNode;

    move-result-object v5

    sput-object v5, Lcom/miku/tc/BlurEngine;->sDockNode:Landroid/graphics/RenderNode;

    .line 244
    const-string v5, "MikuTcSegmentBlur"

    .line 245
    if-eqz v4, :cond_5

    .line 246
    sget-object v9, Landroid/graphics/BlendMode;->OVERLAY:Landroid/graphics/BlendMode;

    sget-object v11, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    const v14, 0x7f7f7f7f

    const v15, -0x66d9d9da

    invoke-static {v13, v14, v9, v15, v11}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v9

    goto :goto_3

    .line 247
    :cond_5
    sget-object v9, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    sget-object v11, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    const v14, 0x7f333333

    const v15, -0x66101011

    invoke-static {v13, v14, v9, v15, v11}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v9

    .line 244
    :goto_3
    invoke-static {v5, v8, v10, v9}, Lcom/miku/tc/BlurEngine;->makeSurfaceNode(Ljava/lang/String;IILandroid/graphics/RenderEffect;)Landroid/graphics/RenderNode;

    move-result-object v5

    sput-object v5, Lcom/miku/tc/BlurEngine;->sSegmentNode:Landroid/graphics/RenderNode;

    .line 250
    const-string v5, "MikuTcTopBtnBlur"

    .line 251
    const/high16 v9, 0x41200000    # 10.0f

    if-eqz v4, :cond_6

    .line 252
    sget-object v11, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    sget-object v12, Landroid/graphics/BlendMode;->OVERLAY:Landroid/graphics/BlendMode;

    const v13, -0x33d9d9da    # -4.355497E7f

    const v14, -0x4c808081

    invoke-static {v9, v13, v11, v14, v12}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v9

    goto :goto_4

    .line 253
    :cond_6
    sget-object v11, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    sget-object v13, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    const v14, 0x66333333

    invoke-static {v9, v14, v11, v12, v13}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v9

    .line 250
    :goto_4
    invoke-static {v5, v8, v10, v9}, Lcom/miku/tc/BlurEngine;->makeSurfaceNode(Ljava/lang/String;IILandroid/graphics/RenderEffect;)Landroid/graphics/RenderNode;

    move-result-object v5

    sput-object v5, Lcom/miku/tc/BlurEngine;->sTopBtnNode:Landroid/graphics/RenderNode;

    .line 256
    invoke-static {v3}, Lcom/miku/tc/BlurEngine;->popupBlurRadiusHalfRes(Landroid/content/Context;)F

    move-result v3

    .line 257
    const-string v5, "MikuTcPopupBlur"

    .line 258
    if-eqz v4, :cond_7

    .line 259
    sget-object v9, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    sget-object v11, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    const v12, 0x50262626

    const v13, -0x66f0f0f1

    invoke-static {v3, v12, v9, v13, v11}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v3

    goto :goto_5

    .line 260
    :cond_7
    sget-object v9, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    sget-object v11, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    const v12, -0x66323233

    const v13, -0x40111112

    invoke-static {v3, v12, v9, v13, v11}, Lcom/miku/tc/BlurEngine;->buildDualTintBlur(FILandroid/graphics/BlendMode;ILandroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object v3

    .line 257
    :goto_5
    invoke-static {v5, v8, v10, v3}, Lcom/miku/tc/BlurEngine;->makeSurfaceNode(Ljava/lang/String;IILandroid/graphics/RenderEffect;)Landroid/graphics/RenderNode;

    move-result-object v3

    sput-object v3, Lcom/miku/tc/BlurEngine;->sPopupNode:Landroid/graphics/RenderNode;

    goto :goto_6

    .line 226
    :cond_8
    move/from16 v16, v5

    move/from16 p3, v9

    .line 263
    :goto_6
    sget-object v3, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v3, v8, v10}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 265
    if-eqz v4, :cond_9

    const/high16 v4, -0x1000000

    goto :goto_7

    :cond_9
    const/4 v4, -0x1

    :goto_7
    :try_start_2
    invoke-virtual {v3, v4}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 266
    int-to-float v4, v8

    int-to-float v5, v6

    div-float/2addr v4, v5

    int-to-float v5, v10

    int-to-float v6, v7

    div-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    .line 267
    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v4

    .line 268
    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    if-eqz v6, :cond_a

    .line 269
    invoke-virtual {v3}, Landroid/graphics/RecordingCanvas;->save()I

    .line 270
    invoke-virtual {v3, v4, v5}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 271
    invoke-virtual {v0, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 272
    invoke-virtual {v3}, Landroid/graphics/RecordingCanvas;->restore()V

    goto :goto_8

    .line 274
    :cond_a
    invoke-virtual {v0, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 276
    :goto_8
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_b

    .line 277
    invoke-virtual {v1, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 280
    :cond_b
    :try_start_3
    sget-object v0, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 281
    nop

    .line 283
    sget-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-static {v0, v1, v8, v10}, Lcom/miku/tc/BlurEngine;->recordChildNode(Landroid/graphics/RenderNode;Landroid/graphics/RenderNode;II)V

    .line 284
    sget-object v0, Lcom/miku/tc/BlurEngine;->sDockNode:Landroid/graphics/RenderNode;

    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-static {v0, v1, v8, v10}, Lcom/miku/tc/BlurEngine;->recordChildNode(Landroid/graphics/RenderNode;Landroid/graphics/RenderNode;II)V

    .line 285
    if-eqz v2, :cond_c

    const/4 v0, 0x2

    if-ne v2, v0, :cond_d

    .line 286
    :cond_c
    sget-object v0, Lcom/miku/tc/BlurEngine;->sTopBtnNode:Landroid/graphics/RenderNode;

    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-static {v0, v1, v8, v10}, Lcom/miku/tc/BlurEngine;->recordChildNode(Landroid/graphics/RenderNode;Landroid/graphics/RenderNode;II)V

    .line 288
    :cond_d
    if-nez v2, :cond_e

    .line 289
    sget-object v0, Lcom/miku/tc/BlurEngine;->sSegmentNode:Landroid/graphics/RenderNode;

    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-static {v0, v1, v8, v10}, Lcom/miku/tc/BlurEngine;->recordChildNode(Landroid/graphics/RenderNode;Landroid/graphics/RenderNode;II)V

    .line 291
    :cond_e
    if-nez p5, :cond_f

    invoke-static {}, Lcom/miku/tc/GlassPopupMenu;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 292
    :cond_f
    sget-object v0, Lcom/miku/tc/BlurEngine;->sPopupNode:Landroid/graphics/RenderNode;

    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-static {v0, v1, v8, v10}, Lcom/miku/tc/BlurEngine;->recordChildNode(Landroid/graphics/RenderNode;Landroid/graphics/RenderNode;II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 294
    :cond_10
    nop

    .line 298
    sput-boolean v16, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    .line 294
    return p3

    .line 280
    :catchall_0
    move-exception v0

    :try_start_4
    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 281
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 295
    :catchall_1
    move-exception v0

    goto :goto_9

    :catchall_2
    move-exception v0

    move/from16 v16, v5

    .line 296
    :goto_9
    nop

    .line 298
    sput-boolean v16, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    .line 296
    return v16

    .line 202
    :cond_11
    move/from16 v16, v5

    .line 203
    :goto_a
    return v16
.end method

.method static resetForResume()V
    .locals 2

    .line 103
    const/4 v0, 0x0

    sput-object v0, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    .line 104
    sput-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    .line 105
    sput-object v0, Lcom/miku/tc/BlurEngine;->sDockNode:Landroid/graphics/RenderNode;

    .line 106
    sput-object v0, Lcom/miku/tc/BlurEngine;->sSegmentNode:Landroid/graphics/RenderNode;

    .line 107
    sput-object v0, Lcom/miku/tc/BlurEngine;->sPopupNode:Landroid/graphics/RenderNode;

    .line 108
    const/4 v0, 0x0

    sput v0, Lcom/miku/tc/BlurEngine;->sNodeW:I

    .line 109
    sput v0, Lcom/miku/tc/BlurEngine;->sNodeH:I

    .line 110
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    .line 111
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 112
    return-void
.end method

.method static shouldRefresh(ILandroid/view/View;FFJ)Z
    .locals 3

    .line 175
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 176
    :cond_0
    sget-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    const/4 v1, 0x1

    if-eqz v0, :cond_b

    sget-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-boolean v0, Lcom/miku/tc/BlurEngine;->sDirty:Z

    if-nez v0, :cond_b

    sget v0, Lcom/miku/tc/BlurEngine;->sLastTab:I

    if-eq p0, v0, :cond_1

    goto :goto_1

    .line 177
    :cond_1
    sget-boolean v0, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    if-eqz v0, :cond_3

    .line 178
    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long/2addr p4, p0

    const-wide/32 p0, 0xf42400

    cmp-long p0, p4, p0

    if-ltz p0, :cond_2

    move v2, v1

    :cond_2
    return v2

    .line 180
    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    .line 181
    :goto_0
    sget v0, Lcom/miku/tc/BlurEngine;->sLastFragTx:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_5

    return v1

    .line 182
    :cond_5
    sget p1, Lcom/miku/tc/BlurEngine;->sLastScroll:F

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_6

    return v1

    .line 183
    :cond_6
    sget p1, Lcom/miku/tc/BlurEngine;->sLastListTy:F

    sub-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_7

    return v1

    .line 186
    :cond_7
    if-ne p0, v1, :cond_9

    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastTouchNs:J

    sub-long p0, p4, p0

    const-wide/32 p2, 0x26be3680

    cmp-long p0, p0, p2

    if-gez p0, :cond_9

    .line 187
    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long/2addr p4, p0

    const-wide/32 p0, 0x16e3600

    cmp-long p0, p4, p0

    if-ltz p0, :cond_8

    move v2, v1

    :cond_8
    return v2

    .line 191
    :cond_9
    sget-wide p0, Lcom/miku/tc/BlurEngine;->sSettleUntilNs:J

    cmp-long p0, p4, p0

    if-gez p0, :cond_a

    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long/2addr p4, p0

    const-wide/32 p0, 0x7270e00

    cmp-long p0, p4, p0

    if-ltz p0, :cond_a

    .line 192
    return v1

    .line 194
    :cond_a
    return v2

    .line 176
    :cond_b
    :goto_1
    return v1
.end method
