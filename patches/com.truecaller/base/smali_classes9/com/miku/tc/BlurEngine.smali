.class final Lcom/miku/tc/BlurEngine;
.super Ljava/lang/Object;
.source "BlurEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/BlurEngine$SeamlessBlurView;,
        Lcom/miku/tc/BlurEngine$BackdropGlassFrame;
    }
.end annotation


# static fields
.field private static final BLUR_RADIUS:F = 22.0f

.field private static final LOC_SRC:[I

.field private static final LOC_VIEW:[I

.field private static final MIN_REFRESH_NS:J = 0xf42400L

.field private static final MSG_ACTIVE_WINDOW_NS:J = 0x26be3680L

.field private static final MSG_REFRESH_NS:J = 0x16e3600L

.field private static final SETTLE_STEP_NS:J = 0x7270e00L

.field private static final SETTLE_WINDOW_NS:J = 0x35a4e900L

.field private static volatile sDirty:Z

.field private static sHeavyNode:Landroid/graphics/RenderNode;

.field private static volatile sInBlurDraw:Z

.field private static sLastFragTx:F

.field private static sLastListTy:F

.field private static sLastScroll:F

.field private static sLastSnapshotNs:J

.field private static sLastTab:I

.field private static volatile sLastTouchNs:J

.field private static sNodeH:I

.field private static sNodeW:I

.field private static volatile sSettleUntilNs:J

.field private static sSrcNode:Landroid/graphics/RenderNode;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsHeavyNode()Landroid/graphics/RenderNode;
    .locals 1

    sget-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 49
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/BlurEngine;->sDirty:Z

    .line 53
    const/4 v0, -0x1

    sput v0, Lcom/miku/tc/BlurEngine;->sLastTab:I

    .line 64
    const/4 v0, 0x2

    new-array v1, v0, [I

    sput-object v1, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    .line 65
    new-array v0, v0, [I

    sput-object v0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;)Z
    .locals 10

    .line 194
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_8

    invoke-virtual {p2}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 195
    :cond_0
    sget-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    if-eqz v0, :cond_7

    if-eqz p1, :cond_7

    sget v0, Lcom/miku/tc/BlurEngine;->sNodeW:I

    if-lez v0, :cond_7

    sget v0, Lcom/miku/tc/BlurEngine;->sNodeH:I

    if-gtz v0, :cond_1

    goto/16 :goto_2

    .line 197
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    .line 198
    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v1

    .line 199
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_6

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2

    goto/16 :goto_1

    .line 200
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getPivotX()F

    move-result v3

    .line 201
    invoke-virtual {p0}, Landroid/view/View;->getPivotY()F

    move-result v4

    .line 204
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v5, :cond_3

    .line 205
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 206
    sget-object v8, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    invoke-virtual {v5, v8}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 207
    sget-object v5, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget v5, v5, v2

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v8

    add-int/2addr v5, v8

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v8

    sub-int/2addr v5, v8

    int-to-float v5, v5

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v8

    add-float/2addr v5, v8

    .line 208
    sget-object v8, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget v8, v8, v6

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v9

    add-int/2addr v8, v9

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v9

    sub-int/2addr v8, v9

    int-to-float v8, v8

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result p0

    add-float/2addr v8, p0

    .line 209
    goto :goto_0

    .line 210
    :cond_3
    sget-object v5, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    invoke-virtual {p0, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 211
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget p0, p0, v2

    int-to-float p0, p0

    sub-float v5, v7, v0

    mul-float/2addr v5, v3

    sub-float v5, p0, v5

    .line 212
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_VIEW:[I

    aget p0, p0, v6

    int-to-float p0, p0

    sub-float v8, v7, v1

    mul-float/2addr v8, v4

    sub-float v8, p0, v8

    .line 214
    :goto_0
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 216
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    aget p0, p0, v2

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result v9

    sub-float/2addr p0, v9

    sub-float/2addr v5, p0

    .line 217
    sget-object p0, Lcom/miku/tc/BlurEngine;->LOC_SRC:[I

    aget p0, p0, v6

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    sub-float/2addr p0, p1

    sub-float/2addr v8, p0

    .line 218
    sget p0, Lcom/miku/tc/BlurEngine;->sNodeW:I

    int-to-float p0, p0

    sget p1, Lcom/miku/tc/BlurEngine;->sNodeW:I

    div-int/lit8 p1, p1, 0x2

    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    .line 219
    sget p1, Lcom/miku/tc/BlurEngine;->sNodeH:I

    int-to-float p1, p1

    sget v9, Lcom/miku/tc/BlurEngine;->sNodeH:I

    div-int/lit8 v9, v9, 0x2

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-float v9, v9

    div-float/2addr p1, v9

    .line 220
    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    .line 222
    cmpl-float v9, v0, v7

    if-nez v9, :cond_4

    cmpl-float v9, v1, v7

    if-eqz v9, :cond_5

    .line 223
    :cond_4
    div-float v0, v7, v0

    div-float/2addr v7, v1

    invoke-virtual {p2, v0, v7, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 225
    :cond_5
    neg-float v0, v5

    neg-float v1, v8

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 226
    invoke-virtual {p2, p0, p1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 227
    sget-object p0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {p2, p0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 228
    invoke-virtual {p2}, Landroid/graphics/Canvas;->restore()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    return v6

    .line 199
    :cond_6
    :goto_1
    return v2

    .line 230
    :catchall_0
    move-exception p0

    .line 231
    return v2

    .line 195
    :cond_7
    :goto_2
    return v2

    .line 194
    :cond_8
    :goto_3
    return v2
.end method

.method static isInBlurDraw()Z
    .locals 1

    .line 70
    sget-boolean v0, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    return v0
.end method

.method static markDirty(Z)V
    .locals 4

    .line 78
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/BlurEngine;->sDirty:Z

    .line 79
    if-eqz p0, :cond_0

    .line 80
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0x35a4e900

    add-long/2addr v0, v2

    sput-wide v0, Lcom/miku/tc/BlurEngine;->sSettleUntilNs:J

    .line 82
    :cond_0
    return-void
.end method

.method static noteUserTouch()V
    .locals 2

    .line 74
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sput-wide v0, Lcom/miku/tc/BlurEngine;->sLastTouchNs:J

    .line 75
    return-void
.end method

.method static refreshSnapshot(Landroid/view/View;IFFZ)Z
    .locals 6

    .line 118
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
    .locals 7

    .line 122
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_9

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_4

    .line 125
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 126
    if-nez p5, :cond_1

    sget-object p5, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    if-eqz p5, :cond_1

    sget-wide v3, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long v3, v0, v3

    const-wide/32 v5, 0xf42400

    cmp-long p5, v3, v5

    if-gez p5, :cond_1

    .line 127
    return v2

    .line 129
    :cond_1
    sput-wide v0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    .line 130
    sput-boolean v2, Lcom/miku/tc/BlurEngine;->sDirty:Z

    .line 131
    sput p2, Lcom/miku/tc/BlurEngine;->sLastTab:I

    .line 132
    sput p3, Lcom/miku/tc/BlurEngine;->sLastScroll:F

    .line 133
    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p2

    sput p2, Lcom/miku/tc/BlurEngine;->sLastFragTx:F

    .line 134
    sput p4, Lcom/miku/tc/BlurEngine;->sLastListTy:F

    .line 136
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p2

    .line 137
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p3

    .line 138
    div-int/lit8 p4, p2, 0x2

    const/4 p5, 0x1

    invoke-static {p5, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 139
    div-int/lit8 v0, p3, 0x2

    invoke-static {p5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 141
    sput-boolean p5, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    .line 143
    :try_start_0
    sget v1, Lcom/miku/tc/BlurEngine;->sNodeW:I

    if-ne v1, p2, :cond_3

    sget v1, Lcom/miku/tc/BlurEngine;->sNodeH:I

    if-eq v1, p3, :cond_2

    goto :goto_0

    :cond_2
    move v1, v2

    goto :goto_1

    :cond_3
    :goto_0
    move v1, p5

    .line 144
    :goto_1
    if-nez v1, :cond_4

    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    if-eqz v1, :cond_4

    sget-object v1, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    if-nez v1, :cond_5

    .line 145
    :cond_4
    sput p2, Lcom/miku/tc/BlurEngine;->sNodeW:I

    .line 146
    sput p3, Lcom/miku/tc/BlurEngine;->sNodeH:I

    .line 147
    new-instance v1, Landroid/graphics/RenderNode;

    const-string v3, "MikuTcSharedSrc"

    invoke-direct {v1, v3}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    .line 148
    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v2, v2, p4, v0}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 149
    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1, p5}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 151
    new-instance v1, Landroid/graphics/RenderNode;

    const-string v3, "MikuTcSharedHeavy"

    invoke-direct {v1, v3}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    .line 152
    sget-object v1, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v2, v2, p4, v0}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 153
    sget-object v1, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1, p5}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 154
    sget-object v1, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 155
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v4, v4, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v3

    .line 154
    invoke-virtual {v1, v3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 159
    :cond_5
    sget-object v1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1, p4, v0}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 161
    :try_start_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/high16 v3, -0x1000000

    goto :goto_2

    :cond_6
    const/4 v3, -0x1

    :goto_2
    invoke-virtual {v1, v3}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 162
    int-to-float v3, p4

    int-to-float p2, p2

    div-float/2addr v3, p2

    int-to-float p2, v0

    int-to-float p3, p3

    div-float/2addr p2, p3

    invoke-virtual {v1, v3, p2}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    .line 163
    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p2

    .line 164
    const/4 p3, 0x0

    cmpl-float v3, p2, p3

    if-eqz v3, :cond_7

    .line 165
    invoke-virtual {v1}, Landroid/graphics/RecordingCanvas;->save()I

    .line 166
    invoke-virtual {v1, p2, p3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 167
    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 168
    invoke-virtual {v1}, Landroid/graphics/RecordingCanvas;->restore()V

    goto :goto_3

    .line 170
    :cond_7
    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 172
    :goto_3
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_8

    .line 173
    invoke-virtual {p1, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 176
    :cond_8
    :try_start_2
    sget-object p0, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 177
    nop

    .line 179
    sget-object p0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {p0, p4, v0}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 181
    :try_start_3
    sget-object p1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {p0, p1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 183
    :try_start_4
    sget-object p0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 184
    nop

    .line 185
    nop

    .line 189
    sput-boolean v2, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    .line 185
    return p5

    .line 183
    :catchall_0
    move-exception p0

    :try_start_5
    sget-object p1, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 184
    throw p0

    .line 176
    :catchall_1
    move-exception p0

    sget-object p1, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 177
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 186
    :catchall_2
    move-exception p0

    .line 187
    nop

    .line 189
    sput-boolean v2, Lcom/miku/tc/BlurEngine;->sInBlurDraw:Z

    .line 187
    return v2

    .line 123
    :cond_9
    :goto_4
    return v2
.end method

.method static resetForResume()V
    .locals 2

    .line 86
    const/4 v0, 0x0

    sput-object v0, Lcom/miku/tc/BlurEngine;->sSrcNode:Landroid/graphics/RenderNode;

    .line 87
    sput-object v0, Lcom/miku/tc/BlurEngine;->sHeavyNode:Landroid/graphics/RenderNode;

    .line 88
    const/4 v0, 0x0

    sput v0, Lcom/miku/tc/BlurEngine;->sNodeW:I

    .line 89
    sput v0, Lcom/miku/tc/BlurEngine;->sNodeH:I

    .line 90
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    .line 91
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 92
    return-void
.end method

.method static shouldRefresh(ILandroid/view/View;FFJ)Z
    .locals 3

    .line 95
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 96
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

    .line 97
    :cond_1
    sget-boolean v0, Lcom/miku/tc/GestureController;->sOverscrollActive:Z

    if-eqz v0, :cond_3

    .line 98
    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long/2addr p4, p0

    const-wide/32 p0, 0xf42400

    cmp-long p0, p4, p0

    if-ltz p0, :cond_2

    move v2, v1

    :cond_2
    return v2

    .line 100
    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    .line 101
    :goto_0
    sget v0, Lcom/miku/tc/BlurEngine;->sLastFragTx:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_5

    return v1

    .line 102
    :cond_5
    sget p1, Lcom/miku/tc/BlurEngine;->sLastScroll:F

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_6

    return v1

    .line 103
    :cond_6
    sget p1, Lcom/miku/tc/BlurEngine;->sLastListTy:F

    sub-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_7

    return v1

    .line 106
    :cond_7
    if-ne p0, v1, :cond_9

    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastTouchNs:J

    sub-long p0, p4, p0

    const-wide/32 p2, 0x26be3680

    cmp-long p0, p0, p2

    if-gez p0, :cond_9

    .line 107
    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long/2addr p4, p0

    const-wide/32 p0, 0x16e3600

    cmp-long p0, p4, p0

    if-ltz p0, :cond_8

    move v2, v1

    :cond_8
    return v2

    .line 111
    :cond_9
    sget-wide p0, Lcom/miku/tc/BlurEngine;->sSettleUntilNs:J

    cmp-long p0, p4, p0

    if-gez p0, :cond_a

    sget-wide p0, Lcom/miku/tc/BlurEngine;->sLastSnapshotNs:J

    sub-long/2addr p4, p0

    const-wide/32 p0, 0x7270e00

    cmp-long p0, p4, p0

    if-ltz p0, :cond_a

    .line 112
    return v1

    .line 114
    :cond_a
    return v2

    .line 96
    :cond_b
    :goto_1
    return v1
.end method
