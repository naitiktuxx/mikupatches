.class public final Lapp/patches/ui/GpuUiCompat;
.super Ljava/lang/Object;
.source "GpuUiCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;,
        Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;
    }
.end annotation


# static fields
.field public static final DECEL:Landroid/view/animation/Interpolator;

.field public static final EASE_IN_OUT:Landroid/view/animation/Interpolator;

.field public static final OVERSHOOT:Landroid/view/animation/Interpolator;

.field public static final OVERSHOOT_SUBTLE:Landroid/view/animation/Interpolator;

.field private static final sSharedPools:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/content/Context;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "*>;",
            "Landroidx/recyclerview/widget/RecyclerView$s;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Lapp/patches/ui/GpuUiCompat;->DECEL:Landroid/view/animation/Interpolator;

    .line 33
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x404ccccd    # 3.2f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/GpuUiCompat;->OVERSHOOT:Landroid/view/animation/Interpolator;

    .line 34
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x40200000    # 2.5f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/GpuUiCompat;->OVERSHOOT_SUBTLE:Landroid/view/animation/Interpolator;

    .line 35
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    sput-object v0, Lapp/patches/ui/GpuUiCompat;->EASE_IN_OUT:Landroid/view/animation/Interpolator;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/GpuUiCompat;->sSharedPools:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyPillOutline(Landroid/view/View;F)V
    .registers 3

    .line 56
    if-nez p0, :cond_3

    return-void

    .line 57
    :cond_3
    new-instance v0, Lapp/patches/ui/GpuUiCompat$1;

    invoke-direct {v0, p1}, Lapp/patches/ui/GpuUiCompat$1;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 68
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 69
    return-void
.end method

.method public static createDockGlassDrawable(Landroid/view/View;IFF)Landroid/graphics/drawable/Drawable;
    .registers 6

    .line 168
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_e

    if-eqz p0, :cond_e

    .line 169
    new-instance v0, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;

    invoke-direct {v0, p0, p1, p2, p3}, Lapp/patches/ui/GpuUiCompat$Api31DockDrawable;-><init>(Landroid/view/View;IFF)V

    return-object v0

    .line 171
    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method public static decel()Landroid/view/animation/Interpolator;
    .registers 1

    .line 40
    sget-object v0, Lapp/patches/ui/GpuUiCompat;->DECEL:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static drawRealtimeBlurApi31(Landroid/view/View;Landroid/graphics/Canvas;Landroid/view/View;FFI[Ljava/lang/Object;)Z
    .registers 11

    .line 179
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_3b

    if-eqz p0, :cond_3b

    if-eqz p1, :cond_3b

    if-eqz p2, :cond_3b

    if-eqz p6, :cond_3b

    array-length v0, p6

    if-nez v0, :cond_13

    goto :goto_3b

    .line 182
    :cond_13
    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 183
    return v2

    .line 186
    :cond_1a
    aget-object v0, p6, v2

    instance-of v0, v0, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;

    if-eqz v0, :cond_25

    .line 187
    aget-object p6, p6, v2

    check-cast p6, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;

    goto :goto_2e

    .line 189
    :cond_25
    new-instance v0, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;-><init>(Lapp/patches/ui/GpuUiCompat$1;)V

    .line 190
    aput-object v0, p6, v2

    move-object p6, v0

    .line 192
    :goto_2e
    move-object v3, p1

    move-object p1, p0

    move-object p0, p6

    move p6, p5

    move p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, v3

    invoke-virtual/range {p0 .. p6}, Lapp/patches/ui/GpuUiCompat$Api31RealtimeBlur;->draw(Landroid/view/View;Landroid/graphics/Canvas;Landroid/view/View;FFI)Z

    move-result p0

    return p0

    .line 180
    :cond_3b
    :goto_3b
    return v2
.end method

.method private static drawSoftFallback(Landroid/view/View;Landroid/graphics/Canvas;I)V
    .registers 11

    .line 115
    if-eqz p0, :cond_d2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_d2

    const/16 v0, 0xe

    if-le p2, v0, :cond_e

    goto/16 :goto_d2

    .line 116
    :cond_e
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 117
    if-eqz v0, :cond_1a

    .line 119
    :try_start_14
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    .line 120
    :goto_17
    goto :goto_1a

    :catchall_18
    move-exception v0

    goto :goto_17

    .line 122
    :cond_1a
    :goto_1a
    instance-of v0, p0, Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-eqz v0, :cond_87

    .line 123
    move-object p2, p0

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 124
    instance-of v0, p2, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_80

    .line 125
    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    .line 126
    if-eqz p2, :cond_80

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_80

    .line 127
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_80

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v0, v2, :cond_80

    .line 128
    nop

    .line 130
    const/4 v0, 0x0

    :try_start_48
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p2, v2, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_4e
    .catchall {:try_start_48 .. :try_end_4e} :catchall_73

    .line 131
    if-eqz p2, :cond_67

    .line 132
    :try_start_50
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const/4 v3, 0x0

    invoke-direct {v1, v3, v3, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 133
    invoke-virtual {p1, p2, v0, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_63
    .catchall {:try_start_50 .. :try_end_63} :catchall_64

    goto :goto_67

    .line 135
    :catchall_64
    move-exception p0

    move-object v0, p2

    goto :goto_74

    .line 137
    :cond_67
    :goto_67
    if-eqz p2, :cond_7f

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_7f

    .line 138
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_7f

    .line 135
    :catchall_73
    move-exception p0

    .line 137
    :goto_74
    if-eqz v0, :cond_7f

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_7f

    .line 138
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 141
    :cond_7f
    :goto_7f
    return-void

    .line 146
    :cond_80
    :try_start_80
    invoke-virtual {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_83
    .catchall {:try_start_80 .. :try_end_83} :catchall_84

    .line 147
    :goto_83
    goto :goto_86

    :catchall_84
    move-exception p0

    goto :goto_83

    .line 148
    :goto_86
    return-void

    .line 150
    :cond_87
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_d1

    .line 151
    check-cast p0, Landroid/view/ViewGroup;

    .line 152
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 153
    move v2, v1

    :goto_92
    if-ge v2, v0, :cond_d1

    .line 154
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 155
    if-eqz v3, :cond_ce

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_ce

    .line 156
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 157
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3}, Landroid/view/View;->getTranslationX()F

    move-result v6

    add-float/2addr v5, v6

    .line 158
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3}, Landroid/view/View;->getTranslationY()F

    move-result v7

    add-float/2addr v6, v7

    .line 157
    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 159
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v6

    invoke-virtual {p1, v1, v1, v5, v6}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 160
    add-int/lit8 v5, p2, 0x1

    invoke-static {v3, p1, v5}, Lapp/patches/ui/GpuUiCompat;->drawSoftFallback(Landroid/view/View;Landroid/graphics/Canvas;I)V

    .line 161
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 153
    :cond_ce
    add-int/lit8 v2, v2, 0x1

    goto :goto_92

    .line 165
    :cond_d1
    return-void

    .line 115
    :cond_d2
    :goto_d2
    return-void
.end method

.method public static easeInOut()Landroid/view/animation/Interpolator;
    .registers 1

    .line 52
    sget-object v0, Lapp/patches/ui/GpuUiCompat;->EASE_IN_OUT:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static findDockBackdropSibling(Landroid/view/View;)Landroid/view/View;
    .registers 7

    .line 72
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 73
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 74
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_d

    return-object v0

    .line 75
    :cond_d
    check-cast v1, Landroid/view/ViewGroup;

    .line 76
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    .line 77
    nop

    .line 78
    const/4 v3, 0x0

    :goto_15
    if-ge v3, v2, :cond_36

    .line 79
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 80
    if-ne v4, p0, :cond_1e

    goto :goto_36

    .line 81
    :cond_1e
    if-eqz v4, :cond_33

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_33

    .line 82
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_33

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v5

    if-lez v5, :cond_33

    .line 83
    move-object v0, v4

    .line 78
    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 86
    :cond_36
    :goto_36
    return-object v0
.end method

.method public static overshoot()Landroid/view/animation/Interpolator;
    .registers 1

    .line 44
    sget-object v0, Lapp/patches/ui/GpuUiCompat;->OVERSHOOT:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static overshootSubtle()Landroid/view/animation/Interpolator;
    .registers 1

    .line 48
    sget-object v0, Lapp/patches/ui/GpuUiCompat;->OVERSHOOT_SUBTLE:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static safeCaptureView(Landroid/view/View;Landroid/graphics/Canvas;IIFF)V
    .registers 9

    .line 90
    if-eqz p0, :cond_3e

    if-nez p1, :cond_5

    goto :goto_3e

    .line 91
    :cond_5
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 93
    :try_start_9
    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 94
    neg-int v1, p2

    int-to-float v1, v1

    neg-int v2, p3

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 95
    invoke-virtual {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_1b

    .line 110
    nop

    .line 111
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 112
    return-void

    .line 96
    :catchall_1b
    move-exception v1

    .line 97
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 98
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_3d

    .line 99
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 101
    :try_start_29
    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 102
    neg-int p2, p2

    int-to-float p2, p2

    neg-int p3, p3

    int-to-float p3, p3

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 103
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lapp/patches/ui/GpuUiCompat;->drawSoftFallback(Landroid/view/View;Landroid/graphics/Canvas;I)V
    :try_end_37
    .catchall {:try_start_29 .. :try_end_37} :catchall_38

    goto :goto_39

    .line 104
    :catchall_38
    move-exception p0

    .line 106
    :goto_39
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 107
    nop

    .line 109
    :cond_3d
    return-void

    .line 90
    :cond_3e
    :goto_3e
    return-void
.end method

.method public static shouldUseApi31RealtimeBlur(Landroid/view/View;)Z
    .registers 3

    .line 175
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_10

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public static attachSharedCarouselPool(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/Object;)V
    .registers 7

    if-eqz p0, :cond_pool_done

    if-nez p1, :cond_pool_go

    goto :cond_pool_done

    :cond_pool_go
    :try_start_pool
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_pool_ctx

    return-void

    :cond_pool_ctx
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Lapp/patches/ui/GpuUiCompat;->sSharedPools:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/HashMap;

    if-nez v3, :cond_pool_map

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v2, v0, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_pool_map
    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$s;

    if-nez v0, :cond_pool_have

    new-instance v0, Landroidx/recyclerview/widget/RecyclerView$s;

    invoke-direct {v0}, Landroidx/recyclerview/widget/RecyclerView$s;-><init>()V

    const/4 v2, 0x0

    const/16 v4, 0x10

    invoke-virtual {v0, v2, v4}, Landroidx/recyclerview/widget/RecyclerView$s;->m(II)V

    invoke-virtual {v3, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_pool_have
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getRecycledViewPool()Landroidx/recyclerview/widget/RecyclerView$s;

    move-result-object v1

    if-eq v1, v0, :cond_pool_done

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$s;)V
    :try_end_pool
    .catchall {:try_start_pool .. :try_end_pool} :catchall_pool

    :catchall_pool
    :cond_pool_done
    return-void
.end method

.method public static animateBottomTabShow(Landroidx/fragment/app/Fragment;Landroidx/fragment/app/Fragment;)V
    .registers 7

    if-eqz p0, :cond_tab_done

    if-eqz p1, :cond_tab_done

    if-ne p0, p1, :cond_tab_go

    goto :cond_tab_done

    :cond_tab_go
    :try_start_tab
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_tab_view

    return-void

    :cond_tab_view
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_tab_anim

    invoke-static {v1}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_tab_anim

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    return-void

    :cond_tab_anim
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    if-eqz v1, :cond_tab_dp

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v1, v3

    goto :goto_tab_ty

    :cond_tab_dp
    const/high16 v1, 0x41a00000    # 20.0f

    :goto_tab_ty
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    const v1, 0x3f7c28f6    # 0.985f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xbe

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lapp/patches/ui/GpuUiCompat;->DECEL:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_tab
    .catchall {:try_start_tab .. :try_end_tab} :catchall_tab

    :catchall_tab
    :cond_tab_done
    return-void
.end method
