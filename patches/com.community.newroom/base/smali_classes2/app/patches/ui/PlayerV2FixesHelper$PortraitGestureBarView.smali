.class final Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;
.super Landroid/view/View;
.source "PlayerV2FixesHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PlayerV2FixesHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PortraitGestureBarView"
.end annotation


# instance fields
.field private final bgPaint:Landroid/graphics/Paint;

.field private final borderPaint:Landroid/graphics/Paint;

.field private final fillPaint:Landroid/graphics/Paint;

.field private final iconPaint:Landroid/graphics/Paint;

.field private final iconPath:Landroid/graphics/Path;

.field private isVolume:Z

.field private progress:I

.field private final rect:Landroid/graphics/RectF;

.field private final trackPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 810
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 799
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    .line 800
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    .line 801
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    .line 802
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    .line 803
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    .line 804
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    .line 805
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    .line 806
    const/4 p1, 0x0

    iput-boolean p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->isVolume:Z

    .line 807
    iput p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    .line 811
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    const v0, -0x66efede8

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 812
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 813
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    const v0, 0x36ffffff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 814
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 815
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v0

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 816
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 817
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 818
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 819
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    const v1, 0x52ffffff

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 820
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 821
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 822
    iget-object p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 823
    return-void
.end method

.method private dpF(F)F
    .locals 1

    .line 832
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 833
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

.method private drawGlyph(Landroid/graphics/Canvas;FFF)V
    .locals 12

    .line 873
    move v6, p2

    move v7, p3

    const v1, 0x3dd70a3d    # 0.105f

    mul-float v1, v1, p4

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 874
    iget-boolean v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->isVolume:Z

    if-nez v2, :cond_1

    .line 875
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 876
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 877
    const v1, 0x3e570a3d    # 0.21f

    mul-float v1, v1, p4

    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 878
    const/4 v1, 0x0

    move v8, v1

    :goto_0
    const/16 v1, 0x8

    if-ge v8, v1, :cond_0

    .line 879
    int-to-double v1, v8

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4010000000000000L    # 4.0

    div-double/2addr v1, v3

    .line 880
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 881
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 882
    const v2, 0x3ea3d70a    # 0.32f

    mul-float v2, v2, p4

    mul-float v4, v3, v2

    add-float/2addr v4, v6

    mul-float/2addr v2, v1

    add-float/2addr v2, v7

    const v5, 0x3ee147ae    # 0.44f

    mul-float v5, v5, p4

    mul-float/2addr v3, v5

    add-float/2addr v3, v6

    mul-float/2addr v1, v5

    add-float/2addr v1, v7

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    move v0, v4

    move v4, v1

    move v1, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 878
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 889
    :cond_0
    return-void

    .line 892
    :cond_1
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 893
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 894
    const v2, 0x3eb851ec    # 0.36f

    mul-float v2, v2, p4

    sub-float v2, v6, v2

    .line 895
    const v3, 0x3e23d70a    # 0.16f

    mul-float v3, v3, p4

    sub-float v4, v6, v3

    .line 896
    const v5, 0x3d75c28f    # 0.06f

    mul-float v5, v5, p4

    add-float/2addr v5, v6

    .line 897
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    const v9, 0x3e0f5c29    # 0.14f

    mul-float v9, v9, p4

    sub-float v10, v7, v9

    invoke-virtual {v8, v2, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 898
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v8, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 899
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    const v10, 0x3e99999a    # 0.3f

    mul-float v10, v10, p4

    sub-float v11, v7, v10

    invoke-virtual {v8, v5, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 900
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    add-float/2addr v10, v7

    invoke-virtual {v8, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 901
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    add-float/2addr v9, v7

    invoke-virtual {v8, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 902
    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v4, v2, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 903
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 904
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPath:Landroid/graphics/Path;

    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 906
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 907
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 908
    iget v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    if-gtz v1, :cond_2

    .line 909
    const v1, 0x3e3851ec    # 0.18f

    mul-float v1, v1, p4

    add-float/2addr v1, v6

    .line 910
    const v2, 0x3ec28f5c    # 0.38f

    mul-float v2, v2, p4

    add-float v3, v6, v2

    .line 911
    const v2, 0x3df5c28f    # 0.12f

    mul-float v2, v2, p4

    .line 912
    sub-float v4, v7, v2

    add-float/2addr v2, v7

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    move v0, v4

    move v4, v2

    move v2, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 913
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    move v0, v4

    move v4, v2

    move v2, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 914
    goto :goto_1

    .line 915
    :cond_2
    nop

    .line 916
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    const v1, 0x3ca3d70a    # 0.02f

    mul-float v1, v1, p4

    add-float v6, v5, v1

    sub-float v1, v6, v3

    sub-float v2, v7, v3

    add-float v4, v6, v3

    add-float/2addr v3, v7

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 917
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x3dc00000    # -48.0f

    const/high16 v3, 0x42c00000    # 96.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 918
    iget v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    const/16 v1, 0x23

    if-le v0, v1, :cond_3

    .line 919
    const v0, 0x3e8f5c29    # 0.28f

    mul-float v0, v0, p4

    .line 920
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    sub-float v2, v6, v0

    sub-float v3, v7, v0

    add-float/2addr v6, v0

    add-float/2addr v0, v7

    invoke-virtual {v1, v2, v3, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 921
    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->iconPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x3dc00000    # -48.0f

    const/high16 v3, 0x42c00000    # 96.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 924
    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 838
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->getWidth()I

    move-result v0

    .line 839
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->getHeight()I

    move-result v1

    .line 840
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto/16 :goto_1

    .line 842
    :cond_0
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 843
    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    int-to-float v0, v0

    sub-float v5, v0, v2

    int-to-float v1, v1

    sub-float v6, v1, v2

    invoke-virtual {v4, v2, v2, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 844
    mul-float/2addr v1, v3

    .line 845
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 846
    iget-object v2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 848
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v2

    .line 849
    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {p0, v4}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v4

    .line 850
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v5

    .line 851
    nop

    .line 852
    mul-float v6, v4, v3

    add-float/2addr v6, v2

    .line 854
    invoke-direct {p0, p1, v6, v1, v4}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->drawGlyph(Landroid/graphics/Canvas;FFF)V

    .line 856
    add-float/2addr v4, v2

    add-float/2addr v4, v5

    .line 857
    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v5

    add-float/2addr v5, v4

    sub-float/2addr v0, v2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 858
    const v2, 0x40866666    # 4.2f

    invoke-direct {p0, v2}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->dpF(F)F

    move-result v2

    .line 859
    mul-float/2addr v3, v2

    .line 860
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    sub-float v6, v1, v3

    add-float/2addr v1, v3

    invoke-virtual {v5, v4, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 861
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v7, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v3, v3, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 863
    iget v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    const/16 v7, 0x64

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v5, v8

    .line 864
    const/4 v8, 0x0

    cmpl-float v8, v5, v8

    if-lez v8, :cond_2

    .line 865
    iget-object v8, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    iget v9, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    if-le v9, v7, :cond_1

    const v7, -0x1af6ec

    goto :goto_0

    :cond_1
    const/4 v7, -0x1

    :goto_0
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 866
    sub-float v7, v0, v4

    mul-float/2addr v7, v5

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 867
    iget-object v5, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    add-float/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {v5, v4, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 868
    iget-object v0, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 870
    :cond_2
    return-void

    .line 840
    :cond_3
    :goto_1
    return-void
.end method

.method updateState(ZI)V
    .locals 0

    .line 826
    iput-boolean p1, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->isVolume:Z

    .line 827
    iput p2, p0, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->progress:I

    .line 828
    invoke-virtual {p0}, Lapp/patches/ui/PlayerV2FixesHelper$PortraitGestureBarView;->invalidate()V

    .line 829
    return-void
.end method
