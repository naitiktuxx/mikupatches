.class public final Lcom/miku/tc/ColorOsPhysics;
.super Ljava/lang/Object;
.source "ColorOsPhysics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/ColorOsPhysics$Light;,
        Lcom/miku/tc/ColorOsPhysics$TouchMotionController;,
        Lcom/miku/tc/ColorOsPhysics$Spring;,
        Lcom/miku/tc/ColorOsPhysics$FabSkin;,
        Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;
    }
.end annotation


# static fields
.field private static final ANCHOR_SMOOTH_PX:F = 48.0f

.field public static final CANDY_DOWN_BOUNCE:F = 0.0f

.field public static final CANDY_DOWN_RESPONSE:F = 0.3f

.field public static final CANDY_UP_RESPONSE:F = 0.5f

.field public static final DEAD_ZONE_PX:F = 5.0f

.field public static final DEFORM_CURVE_RATIO:F = 0.55f

.field public static final DEFORM_K1:I = 0x55730

.field public static final DEFORM_K2:I = 0xf

.field public static final DEFORM_K_MIN_AREA_PX:I = 0x9610

.field public static final DEFORM_K_MIN_SCALE:F = 1.03f

.field public static final DEFORM_MIN_VIS:F = 5.0E-4f

.field public static final DRAG_BOUNCE:F = 0.15f

.field public static final DRAG_RESPONSE:F = 0.15f

.field public static final GLOW_FOLLOW_BOUNCE:F = 0.15f

.field public static final GLOW_FOLLOW_RESPONSE:F = 0.35f

.field public static final GLOW_IN_BOUNCE:F = 0.0f

.field public static final GLOW_IN_RESPONSE:F = 0.15f

.field public static final GLOW_OUT_BOUNCE:F = 0.0f

.field public static final GLOW_OUT_RESPONSE:F = 0.4f

.field private static final HANDUP_AREA_BEZIER:Landroid/view/animation/PathInterpolator;

.field public static final HANDUP_LARGE_REF_WIDTH_DP:F = 100.0f

.field public static final HANDUP_LARGE_RESPONSE:F = 0.45f

.field public static final HANDUP_SMALL_REF_WIDTH_DP:F = 56.0f

.field public static final HANDUP_SMALL_RESPONSE:F = 0.42f

.field public static final JELLY_DOWN_BOUNCE:F = 0.0f

.field public static final JELLY_DOWN_RESPONSE:F = 0.25f

.field public static final JELLY_UP_RESPONSE:F = 0.5f

.field private static final LIGHT_END_RADIUS_PX:F = 500.0f

.field private static final LIGHT_MAX_ALPHA:I = 0x26

.field public static final MAX_DEFORM_RUBBER_DP:F = 150.0f

.field public static final MAX_DEFORM_SCALE_BASE:F = 1.2f

.field public static final MAX_STRETCH_DP:F = 28.0f

.field public static final MERGE_D:F = 0.68f

.field public static final MERGE_K:F = 500.0f

.field public static final PRESS_AR_BASE_SCALE:F = 0.9f

.field public static final PRESS_AR_EXTREME:F = 30.0f

.field public static final PRESS_AR_EXTREME_SCALE:F = 0.95f

.field public static final PRESS_AR_THRESHOLD:F = 2.0f

.field public static final PRESS_HANDUP_MIN_VIS:F = 1.0E-4f

.field public static final PRESS_MAX_AREA_WIDTH_DP:F = 150.0f

.field public static final PRESS_MAX_SCALE:F = 0.97f

.field public static final PRESS_MIN_AREA_WIDTH_DP:F = 20.0f

.field public static final PRESS_MIN_SCALE:F = 0.85f

.field public static final PRESS_MIN_VIS:F = 0.001f

.field public static final RELEASE_DAMPING:F = 0.5f

.field public static final RUBBER_CURVE_RATIO:F = 0.05f

.field public static final RUBBER_MIN_VIS:F = 0.5f

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/miku/tc/ColorOsPhysics;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final dock:Landroid/view/ViewGroup;

.field private final dockLoc:[I

.field private final dockMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

.field private final fab:Landroid/view/View;

.field private final fabMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

.field private final fabTouch:Landroid/view/View;

.field private final glow:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final glowX:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final glowY:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private final items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final light:Lcom/miku/tc/ColorOsPhysics$Light;

.field private lightExtinguishing:Z

.field private final merge:Lcom/miku/tc/ColorOsPhysics$Spring;

.field private travel:F


# direct methods
.method public static synthetic $r8$lambda$U85d7WcQCPnyAj5MckJ--f4fBRA(Lcom/miku/tc/ColorOsPhysics;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/miku/tc/ColorOsPhysics;->onDock(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$eG2KrHuzQwYTfEo7zJoi0hmI5nw(Lcom/miku/tc/ColorOsPhysics;)V
    .locals 0

    invoke-direct {p0}, Lcom/miku/tc/ColorOsPhysics;->applyDock()V

    return-void
.end method

.method public static synthetic $r8$lambda$gpMgr04nR5ZqYVUFmnFxEChXRu4(Lcom/miku/tc/ColorOsPhysics;)V
    .locals 0

    invoke-direct {p0}, Lcom/miku/tc/ColorOsPhysics;->applyFab()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetHANDUP_AREA_BEZIER()Landroid/view/animation/PathInterpolator;
    .locals 1

    sget-object v0, Lcom/miku/tc/ColorOsPhysics;->HANDUP_AREA_BEZIER:Landroid/view/animation/PathInterpolator;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcalculateMaxDeformScale(II)F
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/ColorOsPhysics;->calculateMaxDeformScale(II)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smcalculatePressScale(Landroid/content/Context;II)F
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/miku/tc/ColorOsPhysics;->calculatePressScale(Landroid/content/Context;II)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smclamp(FFF)F
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/miku/tc/ColorOsPhysics;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdpToPx(Landroid/content/Context;F)F
    .locals 0

    invoke-static {p0, p1}, Lcom/miku/tc/ColorOsPhysics;->dpToPx(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 56
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f643b99

    const v2, 0x3e4056b0

    const v3, 0x3f0cde23

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/miku/tc/ColorOsPhysics;->HANDUP_AREA_BEZIER:Landroid/view/animation/PathInterpolator;

    .line 89
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/ColorOsPhysics;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V
    .locals 21

    .line 182
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v4, Lcom/miku/tc/ColorOsPhysics$Light;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/miku/tc/ColorOsPhysics$Light;-><init>(Lcom/miku/tc/ColorOsPhysics-IA;)V

    iput-object v4, v0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    .line 95
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lcom/miku/tc/ColorOsPhysics;->items:Ljava/util/ArrayList;

    .line 99
    const/4 v4, 0x2

    new-array v4, v4, [I

    iput-object v4, v0, Lcom/miku/tc/ColorOsPhysics;->dockLoc:[I

    .line 183
    iput-object v1, v0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    .line 184
    iput-object v2, v0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    .line 185
    iput-object v3, v0, Lcom/miku/tc/ColorOsPhysics;->fabTouch:Landroid/view/View;

    .line 186
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 188
    new-instance v6, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    new-instance v7, Lcom/miku/tc/ColorOsPhysics$0;

    invoke-direct {v7, v0}, Lcom/miku/tc/ColorOsPhysics$0;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    invoke-direct {v6, v4, v1, v7}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    iput-object v6, v0, Lcom/miku/tc/ColorOsPhysics;->dockMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    .line 189
    if-eqz v2, :cond_0

    new-instance v6, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    new-instance v7, Lcom/miku/tc/ColorOsPhysics$1;

    invoke-direct {v7, v0}, Lcom/miku/tc/ColorOsPhysics$1;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    invoke-direct {v6, v4, v2, v7}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    move-object v6, v5

    :goto_0
    iput-object v6, v0, Lcom/miku/tc/ColorOsPhysics;->fabMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    .line 191
    new-instance v7, Lcom/miku/tc/ColorOsPhysics$Spring;

    const v6, 0x3e19999a    # 0.15f

    invoke-static {v6}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v9

    const/4 v13, 0x0

    invoke-static {v13}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v10

    new-instance v12, Lcom/miku/tc/ColorOsPhysics$2;

    invoke-direct {v12, v0}, Lcom/miku/tc/ColorOsPhysics$2;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    const/4 v8, 0x0

    const v11, 0x3a83126f    # 0.001f

    invoke-direct/range {v7 .. v12}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v7, v0, Lcom/miku/tc/ColorOsPhysics;->glow:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 201
    new-instance v14, Lcom/miku/tc/ColorOsPhysics$Spring;

    const v7, 0x3eb33333    # 0.35f

    invoke-static {v7}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v16

    invoke-static {v6}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v17

    new-instance v8, Lcom/miku/tc/ColorOsPhysics$3;

    invoke-direct {v8, v0}, Lcom/miku/tc/ColorOsPhysics$3;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    const/4 v15, 0x0

    const v18, 0x3c23d70a    # 0.01f

    move-object/from16 v19, v8

    invoke-direct/range {v14 .. v19}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v14, v0, Lcom/miku/tc/ColorOsPhysics;->glowX:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 205
    new-instance v15, Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-static {v7}, Lcom/miku/tc/ColorOsPhysics;->responseToStiffness(F)F

    move-result v17

    invoke-static {v6}, Lcom/miku/tc/ColorOsPhysics;->bounceToDamping(F)F

    move-result v18

    new-instance v6, Lcom/miku/tc/ColorOsPhysics$4;

    invoke-direct {v6, v0}, Lcom/miku/tc/ColorOsPhysics$4;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    const/16 v16, 0x0

    const v19, 0x3c23d70a    # 0.01f

    move-object/from16 v20, v6

    invoke-direct/range {v15 .. v20}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v15, v0, Lcom/miku/tc/ColorOsPhysics;->glowY:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 209
    new-instance v6, Lcom/miku/tc/ColorOsPhysics$Spring;

    new-instance v11, Lcom/miku/tc/ColorOsPhysics$5;

    invoke-direct {v11, v0}, Lcom/miku/tc/ColorOsPhysics$5;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    const/4 v7, 0x0

    const/high16 v8, 0x43fa0000    # 500.0f

    const v9, 0x3f2e147b    # 0.68f

    const v10, 0x3a83126f    # 0.001f

    invoke-direct/range {v6 .. v11}, Lcom/miku/tc/ColorOsPhysics$Spring;-><init>(FFFFLcom/miku/tc/ColorOsPhysics$Spring$Out;)V

    iput-object v6, v0, Lcom/miku/tc/ColorOsPhysics;->merge:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 211
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v6

    iget-object v7, v0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    invoke-virtual {v6, v7}, Landroid/view/ViewGroupOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 212
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/ViewGroup;

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    .line 213
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup;

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 215
    :cond_1
    invoke-direct/range {p0 .. p1}, Lcom/miku/tc/ColorOsPhysics;->collect(Landroid/view/ViewGroup;)V

    .line 216
    new-instance v6, Lcom/miku/tc/ColorOsPhysics$6;

    invoke-direct {v6, v0}, Lcom/miku/tc/ColorOsPhysics$6;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 218
    if-eqz v2, :cond_2

    .line 219
    new-instance v1, Lcom/miku/tc/ColorOsPhysics$FabSkin;

    invoke-direct {v1, v4}, Lcom/miku/tc/ColorOsPhysics$FabSkin;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 220
    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 221
    invoke-virtual {v2, v5}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 222
    invoke-virtual {v2, v13}, Landroid/view/View;->setElevation(F)V

    .line 223
    invoke-virtual {v2, v7}, Landroid/view/View;->setClipToOutline(Z)V

    .line 224
    invoke-virtual {v2, v5}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 225
    instance-of v1, v2, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2

    .line 226
    move-object v1, v2

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 227
    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 230
    :cond_2
    if-eqz v2, :cond_3

    new-instance v5, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;

    const/4 v1, 0x1

    invoke-direct {v5, v4, v1, v13, v13}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;-><init>(Landroid/content/Context;ZFF)V

    .line 231
    :cond_3
    if-eqz v2, :cond_4

    if-eqz v5, :cond_4

    .line 232
    invoke-virtual {v2}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 234
    :cond_4
    if-eqz v3, :cond_5

    iget-object v1, v0, Lcom/miku/tc/ColorOsPhysics;->fabMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    if-eqz v1, :cond_5

    .line 235
    new-instance v1, Lcom/miku/tc/ColorOsPhysics$7;

    invoke-direct {v1, v0, v5}, Lcom/miku/tc/ColorOsPhysics$7;-><init>(Lcom/miku/tc/ColorOsPhysics;Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 246
    :cond_5
    return-void
.end method

.method private applyDock()V
    .locals 4

    .line 331
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->dockMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->applyTo(Landroid/view/View;FFF)V

    .line 332
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidate()V

    .line 333
    return-void
.end method

.method private applyFab()V
    .locals 8

    .line 349
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->fabMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    if-nez v0, :cond_0

    goto :goto_0

    .line 350
    :cond_0
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->merge:Lcom/miku/tc/ColorOsPhysics$Spring;

    iget v0, v0, Lcom/miku/tc/ColorOsPhysics$Spring;->x:F

    .line 351
    const v1, 0x3e19999a    # 0.15f

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v3, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v3, v1, v3

    .line 352
    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics;->fabMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    iget-object v5, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    iget v6, p0, Lcom/miku/tc/ColorOsPhysics;->travel:F

    neg-float v6, v6

    mul-float/2addr v6, v0

    sub-float v0, v1, v0

    const/high16 v7, 0x40a00000    # 5.0f

    mul-float/2addr v0, v7

    invoke-static {v0, v2, v1}, Lcom/miku/tc/ColorOsPhysics;->clamp(FFF)F

    move-result v0

    invoke-virtual {v4, v5, v3, v6, v0}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->applyTo(Landroid/view/View;FFF)V

    .line 353
    return-void

    .line 349
    :cond_1
    :goto_0
    return-void
.end method

.method public static attach(Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0

    .line 104
    invoke-static {p0, p1, p1}, Lcom/miku/tc/ColorOsPhysics;->attach(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V

    .line 105
    return-void
.end method

.method public static attach(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/ref/WeakReference;

    new-instance v1, Lcom/miku/tc/ColorOsPhysics;

    invoke-direct {v1, p0, p1, p2}, Lcom/miku/tc/ColorOsPhysics;-><init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/ColorOsPhysics;->current:Ljava/lang/ref/WeakReference;

    .line 109
    return-void
.end method

.method public static bounceToDamping(F)F
    .locals 1

    .line 128
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    const p0, 0x3d4ccccd    # 0.05f

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static calculateMaxDeformScale(II)F
    .locals 6

    .line 151
    int-to-float v0, p0

    int-to-float v1, p1

    mul-float/2addr v0, v1

    .line 152
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    .line 153
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    .line 154
    const p1, 0x47161000    # 38416.0f

    cmpg-float v2, v0, p1

    if-lez v2, :cond_1

    const/4 v2, 0x0

    cmpg-float v2, p0, v2

    if-gtz v2, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    div-float/2addr v0, p1

    float-to-double v2, v0

    .line 156
    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    const-wide v4, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v2, v4

    div-float/2addr v1, p0

    float-to-double p0, v1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p0, v0

    const-wide v4, 0x3f8eb851eb851eb8L    # 0.015

    mul-double/2addr p0, v4

    add-double/2addr v2, p0

    .line 155
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    .line 160
    sub-double/2addr v0, p0

    double-to-float p0, v0

    const p1, 0x3e2e1480    # 0.17000008f

    mul-float/2addr p0, p1

    const p1, 0x3f83d70a    # 1.03f

    add-float/2addr p0, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0

    .line 154
    :cond_1
    :goto_0
    const p0, 0x3f99999a    # 1.2f

    return p0
.end method

.method private static calculatePressScale(Landroid/content/Context;II)F
    .locals 4

    .line 167
    const/high16 v0, 0x3f800000    # 1.0f

    if-lez p1, :cond_2

    if-gtz p2, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    int-to-float p1, p1

    int-to-float p2, p2

    mul-float v1, p1, p2

    .line 169
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {p0, v2}, Lcom/miku/tc/ColorOsPhysics;->dpToPx(Landroid/content/Context;F)F

    move-result v2

    .line 170
    const/high16 v3, 0x43160000    # 150.0f

    invoke-static {p0, v3}, Lcom/miku/tc/ColorOsPhysics;->dpToPx(Landroid/content/Context;F)F

    move-result p0

    .line 171
    mul-float/2addr v2, v2

    .line 172
    mul-float/2addr p0, p0

    .line 173
    sub-float/2addr v1, v2

    sub-float/2addr p0, v2

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr v1, p0

    const/4 p0, 0x0

    invoke-static {v1, p0, v0}, Lcom/miku/tc/ColorOsPhysics;->clamp(FFF)F

    move-result v1

    .line 174
    const v2, 0x3df5c290    # 0.120000005f

    mul-float/2addr v1, v2

    const v2, 0x3f59999a    # 0.85f

    add-float/2addr v1, v2

    .line 175
    div-float v2, p1, p2

    div-float/2addr p2, p1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 176
    const/high16 p2, 0x40000000    # 2.0f

    cmpg-float v2, p1, p2

    if-gtz v2, :cond_1

    return v1

    .line 177
    :cond_1
    sub-float/2addr p1, p2

    const/high16 p2, 0x41e00000    # 28.0f

    div-float/2addr p1, p2

    invoke-static {p1, p0, v0}, Lcom/miku/tc/ColorOsPhysics;->clamp(FFF)F

    move-result p0

    .line 178
    const p1, 0x3d4cccd0    # 0.050000012f

    mul-float/2addr p0, p1

    const p1, 0x3f666666    # 0.9f

    add-float/2addr p0, p1

    .line 179
    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr v1, p0

    mul-float/2addr v1, p1

    return v1

    .line 167
    :cond_2
    :goto_0
    return v0
.end method

.method private static clamp(FFF)F
    .locals 0

    .line 147
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private collect(Landroid/view/ViewGroup;)V
    .locals 3

    .line 249
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 250
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 251
    invoke-virtual {v1}, Landroid/view/View;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 252
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 253
    new-instance v2, Lcom/miku/tc/ColorOsPhysics$6;

    invoke-direct {v2, p0}, Lcom/miku/tc/ColorOsPhysics$6;-><init>(Lcom/miku/tc/ColorOsPhysics;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_1

    .line 254
    :cond_0
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    .line 255
    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {p0, v1}, Lcom/miku/tc/ColorOsPhysics;->collect(Landroid/view/ViewGroup;)V

    .line 249
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 258
    :cond_2
    return-void
.end method

.method private static dpToPx(Landroid/content/Context;F)F
    .locals 1

    .line 118
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method public static inverseRubberBand(FFF)F
    .locals 3

    .line 139
    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    if-gtz v1, :cond_0

    return p0

    .line 140
    :cond_0
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 141
    cmpl-float v2, v1, p2

    if-ltz v2, :cond_1

    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    mul-float/2addr p0, p2

    return p0

    .line 142
    :cond_1
    cmpg-float v0, p1, v0

    if-gtz v0, :cond_2

    return p0

    .line 143
    :cond_2
    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    mul-float v0, p2, v1

    sub-float/2addr p2, v1

    mul-float/2addr p1, p2

    div-float/2addr v0, p1

    mul-float/2addr p0, v0

    return p0
.end method

.method private itemAt(FF)Landroid/view/View;
    .locals 5

    .line 321
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 322
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->items:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 323
    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 324
    const/4 v3, 0x0

    aget v4, v0, v3

    int-to-float v4, v4

    cmpl-float v4, p1, v4

    if-ltz v4, :cond_0

    aget v3, v0, v3

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v3, p1, v3

    if-gez v3, :cond_0

    const/4 v3, 0x1

    aget v4, v0, v3

    int-to-float v4, v4

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_0

    aget v3, v0, v3

    .line 325
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v3, p2, v3

    if-gez v3, :cond_0

    return-object v2

    .line 326
    :cond_0
    goto :goto_0

    .line 327
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private merge(Z)V
    .locals 5

    .line 336
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 337
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1

    .line 338
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getRight()I

    move-result v2

    int-to-float v2, v2

    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    sub-float/2addr v2, v4

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/miku/tc/ColorOsPhysics;->travel:F

    .line 339
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getElevation()F

    move-result v2

    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTranslationZ()F

    move-result v3

    add-float/2addr v2, v3

    add-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setTranslationZ(F)V

    .line 341
    :cond_1
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    xor-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 342
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->fabTouch:Landroid/view/View;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->fabTouch:Landroid/view/View;

    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->fab:Landroid/view/View;

    if-eq v1, v2, :cond_2

    .line 343
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->fabTouch:Landroid/view/View;

    xor-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 345
    :cond_2
    iget-object v1, p0, Lcom/miku/tc/ColorOsPhysics;->merge:Lcom/miku/tc/ColorOsPhysics$Spring;

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 346
    return-void
.end method

.method private onDock(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 277
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    .line 278
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    .line 279
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 280
    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 281
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v5

    .line 283
    const/4 v6, 0x0

    const/4 v7, 0x0

    if-nez v5, :cond_1

    .line 284
    iget-object v8, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    instance-of v8, v8, Landroid/view/View;

    .line 289
    iget-object v9, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    .line 284
    if-eqz v8, :cond_0

    .line 285
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    iget-object v9, p0, Lcom/miku/tc/ColorOsPhysics;->dockLoc:[I

    invoke-virtual {v8, v9}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 286
    iget-object v8, p0, Lcom/miku/tc/ColorOsPhysics;->dockLoc:[I

    aget v9, v8, v7

    iget-object v10, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getLeft()I

    move-result v10

    add-int/2addr v9, v10

    aput v9, v8, v7

    .line 287
    iget-object v8, p0, Lcom/miku/tc/ColorOsPhysics;->dockLoc:[I

    aget v9, v8, v3

    iget-object v10, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getTop()I

    move-result v10

    add-int/2addr v9, v10

    aput v9, v8, v3

    goto :goto_0

    .line 289
    :cond_0
    iget-object v8, p0, Lcom/miku/tc/ColorOsPhysics;->dockLoc:[I

    invoke-virtual {v9, v8}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 291
    :goto_0
    iget-object v8, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    invoke-virtual {v8, v7, v7, v2, v4}, Lcom/miku/tc/ColorOsPhysics$Light;->setBounds(IIII)V

    .line 292
    iput-boolean v7, p0, Lcom/miku/tc/ColorOsPhysics;->lightExtinguishing:Z

    .line 293
    invoke-direct {p0, v0, v1, v3}, Lcom/miku/tc/ColorOsPhysics;->updateLightTarget(FFZ)V

    .line 294
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->glow:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v4, 0x3e19999a    # 0.15f

    invoke-virtual {v2, v4, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 295
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->glow:Lcom/miku/tc/ColorOsPhysics$Spring;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    goto :goto_1

    .line 296
    :cond_1
    const/4 v2, 0x2

    if-ne v5, v2, :cond_2

    .line 297
    invoke-direct {p0, v0, v1, v7}, Lcom/miku/tc/ColorOsPhysics;->updateLightTarget(FFZ)V

    goto :goto_1

    .line 298
    :cond_2
    const/4 v2, 0x3

    if-eq v5, v3, :cond_3

    if-ne v5, v2, :cond_5

    .line 299
    :cond_3
    if-ne v5, v2, :cond_4

    .line 300
    invoke-virtual {p1, v7}, Landroid/view/View;->setPressed(Z)V

    .line 302
    :cond_4
    iput-boolean v3, p0, Lcom/miku/tc/ColorOsPhysics;->lightExtinguishing:Z

    .line 303
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->glow:Lcom/miku/tc/ColorOsPhysics$Spring;

    const v4, 0x3ecccccd    # 0.4f

    invoke-virtual {v2, v4, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->tuneResponseBounce(FF)V

    .line 304
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->glow:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {v2, v6}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 307
    :cond_5
    :goto_1
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->dockMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    invoke-virtual {v2, p2}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 309
    if-ne v5, v3, :cond_6

    .line 310
    invoke-direct {p0, v0, v1}, Lcom/miku/tc/ColorOsPhysics;->itemAt(FF)Landroid/view/View;

    move-result-object p2

    .line 311
    if-eqz p2, :cond_6

    if-eq p2, p1, :cond_6

    .line 312
    invoke-virtual {p1, v7}, Landroid/view/View;->setPressed(Z)V

    .line 313
    invoke-virtual {p2}, Landroid/view/View;->performClick()Z

    .line 314
    return v3

    .line 317
    :cond_6
    iget-object p2, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    if-ne p1, p2, :cond_7

    goto :goto_2

    :cond_7
    move v3, v7

    :goto_2
    return v3
.end method

.method public static responseToStiffness(F)F
    .locals 4

    .line 122
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    .line 123
    :cond_0
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p0

    div-double/2addr v0, v2

    .line 124
    mul-double/2addr v0, v0

    double-to-float p0, v0

    return p0
.end method

.method public static rubberBand(FFF)F
    .locals 2

    .line 133
    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    if-lez v1, :cond_1

    cmpl-float v1, p0, v0

    if-nez v1, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 135
    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    mul-float/2addr p0, p2

    mul-float/2addr p1, v0

    div-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    add-float/2addr p1, p2

    div-float p1, p2, p1

    sub-float/2addr p2, p1

    mul-float/2addr p0, p2

    return p0

    .line 133
    :cond_1
    :goto_0
    return v0
.end method

.method public static setMerged(Z)V
    .locals 1

    .line 113
    sget-object v0, Lcom/miku/tc/ColorOsPhysics;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miku/tc/ColorOsPhysics;

    .line 114
    if-eqz v0, :cond_0

    invoke-direct {v0, p0}, Lcom/miku/tc/ColorOsPhysics;->merge(Z)V

    .line 115
    :cond_0
    return-void
.end method

.method private updateLightTarget(FFZ)V
    .locals 6

    .line 261
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getScaleX()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 262
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getScaleY()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 263
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPivotX()F

    move-result v2

    .line 264
    iget-object v3, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPivotY()F

    move-result v3

    .line 265
    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics;->dockLoc:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    int-to-float v4, v4

    sub-float/2addr p1, v4

    iget-object v4, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getTranslationX()F

    move-result v4

    sub-float/2addr p1, v4

    sub-float/2addr p1, v2

    div-float/2addr p1, v0

    add-float/2addr v2, p1

    .line 266
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->dockLoc:[I

    const/4 v0, 0x1

    aget p1, p1, v0

    int-to-float p1, p1

    sub-float/2addr p2, p1

    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->dock:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result p1

    sub-float/2addr p2, p1

    sub-float/2addr p2, v3

    div-float/2addr p2, v1

    add-float/2addr v3, p2

    .line 267
    nop

    .line 271
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->glowX:Lcom/miku/tc/ColorOsPhysics$Spring;

    .line 267
    if-eqz p3, :cond_0

    .line 268
    invoke-virtual {p1, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->snap(F)V

    .line 269
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->glowY:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v3}, Lcom/miku/tc/ColorOsPhysics$Spring;->snap(F)V

    goto :goto_0

    .line 271
    :cond_0
    invoke-virtual {p1, v2}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 272
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->glowY:Lcom/miku/tc/ColorOsPhysics$Spring;

    invoke-virtual {p1, v3}, Lcom/miku/tc/ColorOsPhysics$Spring;->to(F)V

    .line 274
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-miku-tc-ColorOsPhysics(F)V
    .locals 4

    .line 192
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/miku/tc/ColorOsPhysics;->clamp(FFF)F

    move-result p1

    .line 193
    iget-object v2, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    iput p1, v2, Lcom/miku/tc/ColorOsPhysics$Light;->a:F

    .line 194
    const/high16 v2, 0x43c80000    # 400.0f

    mul-float/2addr v2, p1

    const/high16 v3, 0x42c80000    # 100.0f

    add-float/2addr v2, v3

    .line 195
    iget-boolean v3, p0, Lcom/miku/tc/ColorOsPhysics;->lightExtinguishing:Z

    if-eqz v3, :cond_0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    .line 196
    const/high16 v0, 0x447a0000    # 1000.0f

    sub-float/2addr v1, p1

    mul-float/2addr v1, v0

    add-float/2addr v2, v1

    .line 198
    :cond_0
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    iput v2, p1, Lcom/miku/tc/ColorOsPhysics$Light;->radius:F

    .line 199
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    invoke-virtual {p1}, Lcom/miku/tc/ColorOsPhysics$Light;->invalidateSelf()V

    .line 200
    return-void
.end method

.method synthetic lambda$new$1$com-miku-tc-ColorOsPhysics(F)V
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    iput p1, v0, Lcom/miku/tc/ColorOsPhysics$Light;->x:F

    .line 203
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    invoke-virtual {p1}, Lcom/miku/tc/ColorOsPhysics$Light;->invalidateSelf()V

    .line 204
    return-void
.end method

.method synthetic lambda$new$2$com-miku-tc-ColorOsPhysics(F)V
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    iput p1, v0, Lcom/miku/tc/ColorOsPhysics$Light;->y:F

    .line 207
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->light:Lcom/miku/tc/ColorOsPhysics$Light;

    invoke-virtual {p1}, Lcom/miku/tc/ColorOsPhysics$Light;->invalidateSelf()V

    .line 208
    return-void
.end method

.method synthetic lambda$new$3$com-miku-tc-ColorOsPhysics(F)V
    .locals 0

    .line 209
    invoke-direct {p0}, Lcom/miku/tc/ColorOsPhysics;->applyFab()V

    return-void
.end method

.method synthetic lambda$new$4$com-miku-tc-ColorOsPhysics(Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 236
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 237
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    invoke-virtual {p1, v0, v0, v1, p2}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->setBounds(IIII)V

    .line 238
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    .line 239
    const/4 v1, 0x1

    if-nez p2, :cond_0

    invoke-virtual {p1, v1}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->setPressed(Z)V

    goto :goto_0

    .line 240
    :cond_0
    if-eq p2, v1, :cond_1

    const/4 v1, 0x3

    if-ne p2, v1, :cond_2

    :cond_1
    invoke-virtual {p1, v0}, Lcom/miku/tc/ColorOsPhysics$PressMaskDrawable;->setPressed(Z)V

    .line 242
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/miku/tc/ColorOsPhysics;->fabMotion:Lcom/miku/tc/ColorOsPhysics$TouchMotionController;

    invoke-virtual {p1, p3}, Lcom/miku/tc/ColorOsPhysics$TouchMotionController;->onTouch(Landroid/view/MotionEvent;)V

    .line 243
    return v0
.end method
