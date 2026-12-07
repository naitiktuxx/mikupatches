.class final Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;
.super Landroid/view/View;
.source "PlayerV2FixesHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerV2FixesHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CrimsonDownloadEmblemView"
.end annotation


# instance fields
.field private final arcPaint:Landroid/graphics/Paint;

.field private final arrowPath:Landroid/graphics/Path;

.field private final bgPaint:Landroid/graphics/Paint;

.field private final glyphPaint:Landroid/graphics/Paint;

.field private phase:F

.field private final ringRect:Landroid/graphics/RectF;

.field private final ringTrackPaint:Landroid/graphics/Paint;

.field private spinAnim:Landroid/animation/ValueAnimator;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1188
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1178
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->bgPaint:Landroid/graphics/Paint;

    .line 1179
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringTrackPaint:Landroid/graphics/Paint;

    .line 1180
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arcPaint:Landroid/graphics/Paint;

    .line 1181
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    .line 1182
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringRect:Landroid/graphics/RectF;

    .line 1183
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    .line 1185
    const/4 p1, 0x0

    iput p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->phase:F

    .line 1189
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->bgPaint:Landroid/graphics/Paint;

    const v0, -0xe5e5de

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1190
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->bgPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1191
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringTrackPaint:Landroid/graphics/Paint;

    const v0, 0x28ffffff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1192
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringTrackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1193
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringTrackPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x40200000    # 2.5f

    invoke-direct {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->dpF(F)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1194
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arcPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1195
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arcPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1196
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arcPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x40400000    # 3.0f

    invoke-direct {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->dpF(F)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1197
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1198
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1199
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1200
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1201
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    const v0, 0x400ccccd    # 2.2f

    invoke-direct {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->dpF(F)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1202
    return-void
.end method

.method static synthetic access$1002(Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;F)F
    .locals 0

    .line 1177
    iput p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->phase:F

    return p1
.end method

.method private dpF(F)F
    .locals 1

    .line 1205
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1206
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40400000    # 3.0f

    :goto_0
    mul-float/2addr p1, v0

    return p1
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .line 1211
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1212
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    .line 1213
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    .line 1214
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x44c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1215
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1216
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1217
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView$1;

    invoke-direct {v1, p0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView$1;-><init>(Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1224
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1226
    :cond_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1230
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 1231
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1232
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->spinAnim:Landroid/animation/ValueAnimator;

    .line 1234
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1235
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 1239
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->getWidth()I

    move-result v0

    .line 1240
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->getHeight()I

    move-result v1

    .line 1241
    if-lez v0, :cond_2

    if-gtz v1, :cond_0

    goto/16 :goto_0

    .line 1242
    :cond_0
    int-to-float v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 1243
    int-to-float v4, v1

    mul-float/2addr v4, v3

    .line 1244
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->dpF(F)F

    move-result v1

    sub-float/2addr v0, v1

    .line 1246
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1247
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringTrackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1249
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringRect:Landroid/graphics/RectF;

    sub-float v3, v2, v0

    sub-float v5, v4, v0

    add-float v6, v2, v0

    add-float/2addr v0, v4

    invoke-virtual {v1, v3, v5, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1250
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arcPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v0

    const v1, -0x1af6ec

    if-nez v0, :cond_1

    .line 1251
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arcPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/SweepGradient;

    const v5, 0xe50914

    const v6, -0xc4b9

    filled-new-array {v5, v1, v6}, [I

    move-result-object v5

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_0

    invoke-direct {v3, v2, v4, v5, v6}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1255
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1256
    iget v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->phase:F

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v0, v3

    invoke-virtual {p1, v0, v2, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1257
    iget-object v6, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->ringRect:Landroid/graphics/RectF;

    const/4 v9, 0x0

    iget-object v10, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arcPaint:Landroid/graphics/Paint;

    const/high16 v7, -0x3d4c0000    # -90.0f

    const/high16 v8, 0x43700000    # 240.0f

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1258
    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    .line 1260
    iget p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->phase:F

    float-to-double v6, p1

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float p1, v6

    const v0, 0x400ccccd    # 2.2f

    invoke-direct {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->dpF(F)F

    move-result v0

    mul-float/2addr p1, v0

    .line 1261
    const/high16 v0, 0x41080000    # 8.5f

    invoke-direct {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->dpF(F)F

    move-result v0

    .line 1263
    iget-object v3, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1264
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1265
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v0

    sub-float v6, v4, v3

    add-float/2addr v6, p1

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1266
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v0

    add-float/2addr v6, v4

    add-float/2addr v6, p1

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1267
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v0

    sub-float v7, v2, v6

    const v8, 0x3d4ccccd    # 0.05f

    mul-float/2addr v8, v0

    sub-float v8, v4, v8

    add-float/2addr v8, p1

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1268
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    const v7, 0x3ed70a3d    # 0.42f

    mul-float/2addr v7, v0

    add-float/2addr v7, v4

    add-float/2addr v7, p1

    invoke-virtual {v1, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1269
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    add-float/2addr v6, v2

    invoke-virtual {p1, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1270
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1272
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1273
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 1274
    const p1, 0x3f0ccccd    # 0.55f

    mul-float/2addr p1, v0

    add-float/2addr p1, v4

    .line 1275
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    const v6, 0x3f3851ec    # 0.72f

    mul-float/2addr v0, v6

    sub-float v6, v2, v0

    invoke-virtual {v1, v6, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1276
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    add-float/2addr v4, v3

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1277
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    add-float/2addr v2, v0

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1278
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    invoke-virtual {v0, v2, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1279
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->arrowPath:Landroid/graphics/Path;

    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$CrimsonDownloadEmblemView;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1280
    return-void

    .line 1241
    :cond_2
    :goto_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method
