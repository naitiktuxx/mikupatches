.class Lcom/miku/tc/BlurEngine$SeamlessBlurView;
.super Landroid/view/View;
.source "BlurEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/miku/tc/BlurEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SeamlessBlurView"
.end annotation


# instance fields
.field private cachedDark:Z

.field private cachedH:I

.field private final isTop:Z

.field private final maskPaint:Landroid/graphics/Paint;

.field private final scrimPaint:Landroid/graphics/Paint;

.field private final srcRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private visibleHeight:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Z)V
    .locals 0

    .line 902
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 895
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->scrimPaint:Landroid/graphics/Paint;

    .line 896
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->maskPaint:Landroid/graphics/Paint;

    .line 897
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->visibleHeight:I

    .line 898
    iput p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->cachedH:I

    .line 903
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->srcRef:Ljava/lang/ref/WeakReference;

    .line 904
    iput-boolean p3, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->isTop:Z

    .line 905
    iget-object p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->maskPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 906
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->setImportantForAccessibility(I)V

    .line 907
    return-void
.end method

.method private ensureShaders(IZ)V
    .locals 21

    .line 918
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget v3, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->cachedH:I

    if-ne v3, v1, :cond_0

    iget-boolean v3, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->cachedDark:Z

    if-ne v3, v2, :cond_0

    return-void

    .line 919
    :cond_0
    iput v1, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->cachedH:I

    .line 920
    iput-boolean v2, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->cachedDark:Z

    .line 921
    const v3, 0xffffff

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v3

    .line 922
    :goto_0
    iget-boolean v6, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->isTop:Z

    .line 938
    iget-object v7, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->scrimPaint:Landroid/graphics/Paint;

    .line 922
    const/high16 v8, -0x1000000

    const/4 v9, 0x3

    if-eqz v6, :cond_3

    .line 923
    new-instance v10, Landroid/graphics/LinearGradient;

    int-to-float v14, v1

    .line 925
    const/4 v1, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    .line 926
    new-array v2, v9, [I

    const/high16 v3, 0x6e000000

    aput v3, v2, v4

    const/high16 v3, 0x36000000

    aput v3, v2, v5

    aput v4, v2, v1

    move-object v15, v2

    goto :goto_1

    .line 927
    :cond_2
    new-array v2, v9, [I

    const v6, 0x7affffff

    aput v6, v2, v4

    const v6, 0x3cffffff    # 0.031249998f

    aput v6, v2, v5

    aput v3, v2, v1

    move-object v15, v2

    :goto_1
    new-array v1, v9, [F

    fill-array-data v1, :array_0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v16, v1

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 923
    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 931
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->maskPaint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const/high16 v2, -0x14000000

    filled-new-array {v8, v2, v4}, [I

    move-result-object v16

    new-array v2, v9, [F

    fill-array-data v2, :array_1

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v15, v14

    const/4 v14, 0x0

    move-object/from16 v17, v2

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    .line 938
    :cond_3
    new-instance v12, Landroid/graphics/LinearGradient;

    int-to-float v1, v1

    or-int/lit8 v2, v5, 0x0

    const/high16 v3, 0x58000000

    or-int/2addr v3, v5

    const/high16 v6, -0x5c000000

    or-int/2addr v5, v6

    filled-new-array {v2, v3, v5}, [I

    move-result-object v17

    new-array v2, v9, [F

    fill-array-data v2, :array_2

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move/from16 v16, v1

    move-object/from16 v18, v2

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 944
    iget-object v1, v0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->maskPaint:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    const/high16 v2, -0x1a000000

    filled-new-array {v4, v2, v8}, [I

    move-result-object v18

    new-array v2, v9, [F

    fill-array-data v2, :array_3

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v19, v2

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 951
    :goto_2
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f147ae1    # 0.58f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 955
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->getWidth()I

    move-result v0

    .line 956
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->getHeight()I

    move-result v1

    .line 957
    iget-boolean v2, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->isTop:Z

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->visibleHeight:I

    if-lez v2, :cond_0

    iget v2, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->visibleHeight:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 958
    :cond_0
    if-lez v0, :cond_3

    if-gtz v1, :cond_1

    goto :goto_1

    .line 960
    :cond_1
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v2

    .line 961
    invoke-direct {p0, v1, v2}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->ensureShaders(IZ)V

    .line 962
    iget-object v2, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->srcRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/view/View;

    .line 964
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/miku/tc/BlurEngine;->-$$Nest$sfgetsHeavyNode()Landroid/graphics/RenderNode;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 965
    int-to-float v3, v0

    int-to-float v4, v1

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v7

    .line 966
    invoke-static {p0, v6, p1}, Lcom/miku/tc/BlurEngine;->drawBackdrop(Landroid/view/View;Landroid/view/View;Landroid/graphics/Canvas;)Z

    .line 967
    iget-object v5, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 968
    iget-object v5, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->maskPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 969
    invoke-virtual {p1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 970
    goto :goto_0

    .line 971
    :cond_2
    int-to-float v3, v0

    int-to-float v4, v1

    iget-object v5, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->scrimPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 973
    :goto_0
    return-void

    .line 958
    :cond_3
    :goto_1
    return-void
.end method

.method setVisibleHeight(I)V
    .locals 1

    .line 910
    iget v0, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->visibleHeight:I

    if-eq v0, p1, :cond_0

    .line 911
    iput p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->visibleHeight:I

    .line 912
    const/4 p1, -0x1

    iput p1, p0, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->cachedH:I

    .line 913
    invoke-virtual {p0}, Lcom/miku/tc/BlurEngine$SeamlessBlurView;->invalidate()V

    .line 915
    :cond_0
    return-void
.end method
