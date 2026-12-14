.class final Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;
.super Landroid/view/View;
.source "PermissionsHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/patches/ui/PermissionsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SettingsBottomBlurView"
.end annotation


# instance fields
.field private final mFogPaint:Landroid/graphics/Paint;

.field private mGpuHelper:Ljava/lang/Object;

.field private final mHeavyMaskPaint:Landroid/graphics/Paint;

.field private mIsCapturing:Z

.field private mLastOled:Z

.field private mLastScrollSig:I

.field private mLastShaderH:I

.field private final mLightMaskPaint:Landroid/graphics/Paint;

.field private final mTarget:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$smisOledActive(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->isOledActive(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 1606
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1596
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mFogPaint:Landroid/graphics/Paint;

    .line 1597
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLightMaskPaint:Landroid/graphics/Paint;

    .line 1598
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mHeavyMaskPaint:Landroid/graphics/Paint;

    .line 1600
    const/4 p1, 0x0

    iput-boolean p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mIsCapturing:Z

    .line 1601
    const/4 v0, -0x1

    iput v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastShaderH:I

    .line 1602
    iput-boolean p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastOled:Z

    .line 1603
    const/high16 p1, -0x80000000

    iput p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastScrollSig:I

    .line 1607
    iput-object p2, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mTarget:Landroid/view/View;

    .line 1608
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLightMaskPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, v0}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1609
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mHeavyMaskPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, v0}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1610
    return-void
.end method

.method private computeSig()I
    .locals 2

    .line 1645
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mTarget:Landroid/view/View;

    if-nez v0, :cond_0

    .line 1646
    const/4 v0, 0x0

    return v0

    .line 1648
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mTarget:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mTarget:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v0, v1

    .line 1649
    return v0
.end method

.method private ensureShaders(IIZ)V
    .locals 10

    .line 1613
    iget v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastShaderH:I

    if-ne v0, p1, :cond_0

    iget-boolean v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastOled:Z

    if-ne v0, p3, :cond_0

    .line 1614
    return-void

    .line 1616
    :cond_0
    iput p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastShaderH:I

    .line 1617
    iput-boolean p3, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastOled:Z

    .line 1618
    if-eqz p3, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    const p3, 0xb0b0f

    .line 1619
    :goto_0
    iget-object v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mFogPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    int-to-float v5, p1

    const/high16 p1, 0x14000000

    or-int/2addr p1, p3

    const/high16 v2, 0x48000000    # 131072.0f

    or-int/2addr v2, p3

    const/high16 v3, -0x6a000000

    or-int/2addr v3, p3

    const/high16 v4, -0x24000000

    or-int/2addr v4, p3

    filled-new-array {p3, p1, v2, v3, v4}, [I

    move-result-object v6

    const/4 p1, 0x5

    new-array v7, p1, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1631
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLightMaskPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    int-to-float v4, p2

    const p2, 0x45ffffff    # 8191.9995f

    const p3, -0x47000001

    const v8, 0xffffff

    const/4 v9, -0x1

    filled-new-array {v8, p2, p3, v9}, [I

    move-result-object v5

    const/4 p2, 0x4

    new-array v6, p2, [F

    fill-array-data v6, :array_1

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1637
    iget-object p1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mHeavyMaskPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const p3, 0x18ffffff

    const v0, -0x7f000001

    filled-new-array {v8, p3, v0, v9}, [I

    move-result-object v6

    new-array v7, p2, [F

    fill-array-data v7, :array_2

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v5, v4

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1642
    return-void

    :array_0
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f0ccccd    # 0.55f
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static isOledActive(Landroid/content/Context;)Z
    .locals 5

    .line 1716
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1717
    return v0

    .line 1720
    :cond_0
    :try_start_0
    const-string v1, "app.patches.ui.OledModeHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1721
    const-string v2, "isEnabled"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1722
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1723
    :catchall_0
    move-exception p0

    .line 1724
    return v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 1654
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1655
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 1656
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1657
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 1658
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1662
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 1663
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1664
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 1665
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1666
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1687
    iget-boolean v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mIsCapturing:Z

    if-eqz v0, :cond_0

    .line 1688
    return-void

    .line 1690
    :cond_0
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->getWidth()I

    move-result v0

    .line 1691
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->getHeight()I

    move-result v1

    .line 1692
    if-lez v0, :cond_4

    if-gtz v1, :cond_1

    goto :goto_1

    .line 1695
    :cond_1
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->isOledActive(Landroid/content/Context;)Z

    move-result v2

    .line 1696
    div-int/lit8 v3, v1, 0x2

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1697
    invoke-direct {p0, v1, v3, v2}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->ensureShaders(IIZ)V

    .line 1699
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result v2

    .line 1700
    if-nez v2, :cond_3

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mTarget:Landroid/view/View;

    if-eqz v2, :cond_3

    .line 1701
    iget-object v2, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mGpuHelper:Ljava/lang/Object;

    if-nez v2, :cond_2

    .line 1702
    new-instance v2, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;-><init>(Lapp/patches/ui/PermissionsHelper-IA;)V

    iput-object v2, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mGpuHelper:Ljava/lang/Object;

    .line 1704
    :cond_2
    iput-boolean v4, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mIsCapturing:Z

    .line 1706
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mGpuHelper:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;

    iget-object v7, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mTarget:Landroid/view/View;

    iget-object v8, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLightMaskPaint:Landroid/graphics/Paint;

    iget-object v9, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mHeavyMaskPaint:Landroid/graphics/Paint;

    move-object v5, p0

    move-object v6, p1

    invoke-virtual/range {v4 .. v9}, Lapp/patches/ui/PermissionsHelper$BottomApi31BlurHelper;->draw(Landroid/view/View;Landroid/graphics/Canvas;Landroid/view/View;Landroid/graphics/Paint;Landroid/graphics/Paint;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v6

    .line 1709
    iput-boolean v2, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mIsCapturing:Z

    .line 1710
    goto :goto_0

    .line 1709
    :catchall_0
    move-exception v0

    move-object p1, v0

    iput-boolean v2, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mIsCapturing:Z

    .line 1710
    throw p1

    .line 1700
    :cond_3
    move-object v3, p1

    .line 1712
    :goto_0
    int-to-float v6, v0

    int-to-float v7, v1

    iget-object v8, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mFogPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1713
    return-void

    .line 1693
    :cond_4
    :goto_1
    return-void
.end method

.method public onPreDraw()Z
    .locals 2

    .line 1675
    iget-boolean v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mIsCapturing:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1676
    invoke-direct {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->computeSig()I

    move-result v0

    .line 1677
    iget v1, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastScrollSig:I

    if-eq v0, v1, :cond_0

    .line 1678
    iput v0, p0, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->mLastScrollSig:I

    .line 1679
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->invalidate()V

    .line 1682
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public onScrollChanged()V
    .locals 0

    .line 1670
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsHelper$SettingsBottomBlurView;->invalidate()V

    .line 1671
    return-void
.end method
