.class public final Lapp/patches/ui/OledModeHelper;
.super Ljava/lang/Object;
.source "OledModeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/OledModeHelper$LifecycleCallbacks;,
        Lapp/patches/ui/OledModeHelper$FragmentCallbacks;
    }
.end annotation


# static fields
.field private static final DEFAULT_DARK_BG:I = -0xf4f4f1

.field private static final KEY_ENABLED:Ljava/lang/String; = "oled_enabled"

.field private static final OLED_BLACK:I = -0x1000000

.field private static final PREFS_NAME:Ljava/lang/String; = "miku_oled_prefs"

.field private static final sActivities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sCachedCardBg:I

.field private static volatile sCachedEnabled:Ljava/lang/Boolean;

.field private static final sHookedDecorViews:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final sHookedFragmentActivities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroidx/fragment/app/FragmentActivity;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sInstalled:Z

.field private static final sLastAppliedState:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static sLastBgEnabled:Z

.field private static final sLastAppliedBg:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final sLastWindowState:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/Window;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final sMainHandler:Landroid/os/Handler;

.field private static final sOrigGradientColors:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/graphics/drawable/Drawable;",
            "[I>;"
        }
    .end annotation
.end field

.field private static final sOrigNavColors:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/Window;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sOrigSolidColors:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sOrigStatusColors:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/Window;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsActivities()Ljava/util/Set;
    .registers 1

    sget-object v0, Lapp/patches/ui/OledModeHelper;->sActivities:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsHookedDecorViews()Ljava/util/Set;
    .registers 1

    sget-object v0, Lapp/patches/ui/OledModeHelper;->sHookedDecorViews:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smapplyToActivity(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->applyToActivity(Landroid/app/Activity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyToViewTree(Landroid/view/View;Z)V
    .registers 2

    invoke-static {p0, p1}, Lapp/patches/ui/OledModeHelper;->applyToViewTree(Landroid/view/View;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyToWindowAndTree(Landroid/view/Window;Landroid/view/View;Z)V
    .registers 3

    invoke-static {p0, p1, p2}, Lapp/patches/ui/OledModeHelper;->applyToWindowAndTree(Landroid/view/Window;Landroid/view/View;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smattachActivityHooks(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->attachActivityHooks(Landroid/app/Activity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefreshAllActivities()V
    .registers 0

    invoke-static {}, Lapp/patches/ui/OledModeHelper;->refreshAllActivities()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 44
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 45
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sActivities:Ljava/util/Set;

    .line 46
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 47
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sHookedDecorViews:Ljava/util/Set;

    .line 48
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 49
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sHookedFragmentActivities:Ljava/util/Set;

    .line 50
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sOrigSolidColors:Ljava/util/WeakHashMap;

    .line 52
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sOrigGradientColors:Ljava/util/WeakHashMap;

    .line 54
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sOrigStatusColors:Ljava/util/WeakHashMap;

    .line 56
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sOrigNavColors:Ljava/util/WeakHashMap;

    .line 58
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sLastAppliedState:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sLastAppliedBg:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sLastWindowState:Ljava/util/WeakHashMap;

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sMainHandler:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applySurface(Landroid/view/View;)V
    .registers 2

    .line 146
    if-nez p0, :cond_3

    .line 147
    return-void

    .line 149
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p0, v0}, Lapp/patches/ui/OledModeHelper;->applyToViewTree(Landroid/view/View;Z)V

    .line 150
    return-void
.end method

.method private static applyToActivity(Landroid/app/Activity;)V
    .registers 3

    .line 213
    if-nez p0, :cond_3

    .line 214
    return-void

    .line 216
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 217
    if-nez v0, :cond_a

    .line 218
    return-void

    .line 220
    :cond_a
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result p0

    .line 221
    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_has_decor

    return-void

    :cond_has_decor
    invoke-static {v0, v1, p0}, Lapp/patches/ui/OledModeHelper;->applyToWindowAndTree(Landroid/view/Window;Landroid/view/View;Z)V

    .line 222
    return-void
.end method

.method private static applyToDrawable(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;
    .registers 7

    .line 296
    if-nez p0, :cond_4

    .line 297
    const/4 p0, 0x0

    return-object p0

    .line 299
    :cond_4
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v1, -0x1000000

    if-eqz v0, :cond_47

    .line 300
    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    .line 301
    sget-object v2, Lapp/patches/ui/OledModeHelper;->sOrigSolidColors:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 302
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v3

    .line 303
    if-nez v2, :cond_36

    .line 304
    invoke-static {v3}, Lapp/patches/ui/OledModeHelper;->isCanvasColor(I)Z

    move-result v2

    if-nez v2, :cond_22

    .line 305
    return-object p0

    .line 307
    :cond_22
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 308
    instance-of v2, v0, Landroid/graphics/drawable/ColorDrawable;

    if-nez v2, :cond_2b

    .line 309
    return-object p0

    .line 311
    :cond_2b
    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    .line 312
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 313
    sget-object p0, Lapp/patches/ui/OledModeHelper;->sOrigSolidColors:Ljava/util/WeakHashMap;

    invoke-virtual {p0, v0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    :cond_36
    if-eqz p1, :cond_39

    goto :goto_3d

    :cond_39
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 316
    :goto_3d
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    if-eq p0, v1, :cond_46

    .line 317
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    .line 319
    :cond_46
    return-object v0

    .line 322
    :cond_47
    instance-of v0, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_fd

    .line 323
    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    .line 324
    sget-object v2, Lapp/patches/ui/OledModeHelper;->sOrigSolidColors:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 325
    if-eqz v2, :cond_71

    .line 326
    if-eqz p1, :cond_5b

    goto :goto_5f

    :cond_5b
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 327
    :goto_5f
    nop

    .line 328
    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object p0

    .line 329
    if-eqz p0, :cond_6c

    invoke-virtual {p0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p0

    if-eq p0, v1, :cond_6f

    .line 330
    :cond_6c
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 332
    :cond_6f
    nop

    .line 335
    return-object v0

    .line 337
    :cond_71
    sget-object v2, Lapp/patches/ui/OledModeHelper;->sOrigGradientColors:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 338
    if-eqz v2, :cond_90

    .line 339
    if-eqz p1, :cond_81

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->remapGradientArray([I)[I

    move-result-object v2

    .line 340
    :cond_81
    nop

    .line 341
    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColors()[I

    move-result-object p0

    .line 342
    invoke-static {p0, v2}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p0

    if-nez p0, :cond_8f

    .line 343
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 346
    :cond_8f
    return-object v0

    .line 349
    :cond_90
    nop

    .line 351
    :try_start_91
    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object v2

    .line 352
    if-eqz v2, :cond_c7

    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->isOpaque()Z

    move-result v3

    if-eqz v3, :cond_c7

    .line 353
    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    .line 354
    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isCanvasColor(I)Z

    move-result v3

    if-eqz v3, :cond_c7

    .line 355
    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 356
    instance-of v4, v3, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v4, :cond_c7

    .line 357
    check-cast v3, Landroid/graphics/drawable/GradientDrawable;
    :try_end_b1
    .catchall {:try_start_91 .. :try_end_b1} :catchall_c8

    .line 358
    :try_start_b1
    sget-object v0, Lapp/patches/ui/OledModeHelper;->sOrigSolidColors:Ljava/util/WeakHashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    if-eqz p1, :cond_bd

    goto :goto_be

    :cond_bd
    move v1, v2

    .line 360
    :goto_be
    if-eq v2, v1, :cond_c3

    .line 361
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    :try_end_c3
    .catchall {:try_start_b1 .. :try_end_c3} :catchall_c4

    .line 363
    :cond_c3
    return-object v3

    .line 367
    :catchall_c4
    move-exception v0

    move-object v0, v3

    goto :goto_c9

    .line 368
    :cond_c7
    goto :goto_c9

    .line 367
    :catchall_c8
    move-exception v1

    .line 370
    :goto_c9
    :try_start_c9
    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColors()[I

    move-result-object v1

    .line 371
    if-eqz v1, :cond_fa

    invoke-static {v1}, Lapp/patches/ui/OledModeHelper;->hasAnyCanvasRgb([I)Z

    move-result v2

    if-eqz v2, :cond_fa

    .line 372
    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 373
    instance-of v2, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_fa

    .line 374
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    .line 375
    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 376
    sget-object v3, Lapp/patches/ui/OledModeHelper;->sOrigGradientColors:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    if-eqz p1, :cond_f9

    .line 378
    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->remapGradientArray([I)[I

    move-result-object p1

    .line 379
    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-nez v1, :cond_f9

    .line 380
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V
    :try_end_f9
    .catchall {:try_start_c9 .. :try_end_f9} :catchall_fb

    .line 383
    :cond_f9
    return-object v0

    .line 387
    :cond_fa
    goto :goto_fc

    .line 386
    :catchall_fb
    move-exception p1

    .line 389
    :goto_fc
    return-object p0

    .line 392
    :cond_fd
    instance-of v0, p0, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_117

    .line 393
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v2, v0, Landroid/graphics/drawable/LayerDrawable;

    if-nez v2, :cond_layer_mutated

    return-object p0

    :cond_layer_mutated
    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    .line 394
    invoke-virtual {v0}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v2

    .line 395
    nop

    :goto_10a
    if-ge v1, v2, :cond_116

    .line 396
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-static {v3, p1}, Lapp/patches/ui/OledModeHelper;->applyToDrawable(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_next_layer

    if-eq v4, v3, :cond_next_layer

    invoke-virtual {v0, v1, v4}, Landroid/graphics/drawable/LayerDrawable;->setDrawable(ILandroid/graphics/drawable/Drawable;)V

    :cond_next_layer
    .line 395
    add-int/lit8 v1, v1, 0x1

    goto :goto_10a

    .line 398
    :cond_116
    invoke-virtual {v0}, Landroid/graphics/drawable/LayerDrawable;->invalidateSelf()V

    return-object v0

    .line 401
    :cond_117
    instance-of v0, p0, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v0, :cond_13f

    .line 402
    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/StateListDrawable;

    .line 403
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_137

    .line 405
    :try_start_124
    invoke-virtual {v0}, Landroid/graphics/drawable/StateListDrawable;->getStateCount()I

    move-result v2

    .line 406
    nop

    :goto_129
    if-ge v1, v2, :cond_135

    .line 407
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/StateListDrawable;->getStateDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-static {v3, p1}, Lapp/patches/ui/OledModeHelper;->applyToDrawable(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;
    :try_end_132
    .catchall {:try_start_124 .. :try_end_132} :catchall_136

    .line 406
    add-int/lit8 v1, v1, 0x1

    goto :goto_129

    .line 410
    :cond_135
    goto :goto_137

    .line 409
    :catchall_136
    move-exception v1

    .line 412
    :cond_137
    :goto_137
    invoke-virtual {v0}, Landroid/graphics/drawable/StateListDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/patches/ui/OledModeHelper;->applyToDrawable(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    .line 413
    return-object p0

    .line 416
    :cond_13f
    return-object p0
.end method

.method private static applyToViewBackground(Landroid/view/View;Z)V
    .registers 5

    .line 284
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 285
    if-nez v0, :cond_7

    .line 286
    return-void

    .line 288
    :cond_7
    sget-boolean v1, Lapp/patches/ui/OledModeHelper;->sLastBgEnabled:Z

    if-eq v1, p1, :cond_opt_same

    sput-boolean p1, Lapp/patches/ui/OledModeHelper;->sLastBgEnabled:Z

    sget-object v1, Lapp/patches/ui/OledModeHelper;->sLastAppliedBg:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->clear()V

    sget-object v1, Lapp/patches/ui/OledModeHelper;->sLastAppliedState:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->clear()V

    goto :cond_opt_apply

    :cond_opt_same
    sget-object v1, Lapp/patches/ui/OledModeHelper;->sLastAppliedBg:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_opt_apply

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_opt_apply

    return-void

    :cond_opt_apply
    invoke-static {v0, p1}, Lapp/patches/ui/OledModeHelper;->applyToDrawable(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 289
    if-eqz v2, :cond_12

    if-eq v2, v0, :cond_12

    .line 290
    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move-object v0, v2

    .line 292
    :cond_12
    sget-object v1, Lapp/patches/ui/OledModeHelper;->sLastAppliedBg:Ljava/util/WeakHashMap;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    return-void
.end method

.method private static applyToViewTree(Landroid/view/View;Z)V
    .registers 5

    .line 270
    if-nez p0, :cond_3

    .line 271
    return-void

    .line 273
    :cond_3
    invoke-static {p0, p1}, Lapp/patches/ui/OledModeHelper;->applyToViewBackground(Landroid/view/View;Z)V

    .line 274
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1d

    .line 275
    check-cast p0, Landroid/view/ViewGroup;

    .line 276
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 277
    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_1d

    .line 278
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lapp/patches/ui/OledModeHelper;->applyToViewTree(Landroid/view/View;Z)V

    .line 277
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 281
    :cond_1d
    return-void
.end method

.method private static applyToWindow(Landroid/view/Window;Z)V
    .registers 6

    .line 232
    if-nez p0, :cond_3

    .line 233
    return-void

    .line 235
    :cond_3
    nop

    .line 237
    const/high16 v0, -0x1000000

    :try_start_6
    sget-object v1, Lapp/patches/ui/OledModeHelper;->sOrigStatusColors:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 238
    invoke-virtual {p0}, Landroid/view/Window;->getStatusBarColor()I

    move-result v2

    .line 239
    if-nez v1, :cond_23

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isCanvasColor(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 240
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 241
    sget-object v3, Lapp/patches/ui/OledModeHelper;->sOrigStatusColors:Ljava/util/WeakHashMap;

    invoke-virtual {v3, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    :cond_23
    if-eqz v1, :cond_32

    .line 244
    if-eqz p1, :cond_29

    move v1, v0

    goto :goto_2d

    :cond_29
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 245
    :goto_2d
    if-eq v2, v1, :cond_32

    .line 246
    invoke-virtual {p0, v1}, Landroid/view/Window;->setStatusBarColor(I)V
    :try_end_32
    .catchall {:try_start_6 .. :try_end_32} :catchall_33

    .line 250
    :cond_32
    goto :goto_34

    .line 249
    :catchall_33
    move-exception v1

    .line 252
    :goto_34
    :try_start_34
    sget-object v1, Lapp/patches/ui/OledModeHelper;->sOrigNavColors:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 253
    invoke-virtual {p0}, Landroid/view/Window;->getNavigationBarColor()I

    move-result v2

    .line 254
    if-nez v1, :cond_51

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isCanvasColor(I)Z

    move-result v3

    if-eqz v3, :cond_51

    .line 255
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 256
    sget-object v3, Lapp/patches/ui/OledModeHelper;->sOrigNavColors:Ljava/util/WeakHashMap;

    invoke-virtual {v3, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    :cond_51
    if-eqz v1, :cond_5f

    .line 259
    if-eqz p1, :cond_56

    goto :goto_5a

    :cond_56
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 260
    :goto_5a
    if-eq v2, v0, :cond_5f

    .line 261
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_5f
    .catchall {:try_start_34 .. :try_end_5f} :catchall_60

    .line 265
    :cond_5f
    goto :goto_61

    .line 264
    :catchall_60
    move-exception v0

    .line 267
    :goto_61
    invoke-static {p0, p1}, Lapp/patches/ui/OledModeHelper;->applyNavBarChrome(Landroid/view/Window;Z)V

    return-void
.end method

.method private static applyToWindowAndTree(Landroid/view/Window;Landroid/view/View;Z)V
    .registers 6

    .line 225
    const/4 v0, 0x1

    if-eqz p0, :cond_win_do

    sget-object v1, Lapp/patches/ui/OledModeHelper;->sLastWindowState:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_win_do

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-ne v2, p2, :cond_win_do

    const/4 v0, 0x0

    :cond_win_do
    if-eqz v0, :cond_win_skip

    invoke-static {p0, p2}, Lapp/patches/ui/OledModeHelper;->applyToWindow(Landroid/view/Window;Z)V

    :cond_win_skip
    .line 226
    if-eqz p1, :cond_8

    .line 227
    invoke-static {p1, p2}, Lapp/patches/ui/OledModeHelper;->applyToViewTree(Landroid/view/View;Z)V

    .line 229
    :cond_8
    if-eqz v0, :cond_scrim_skip

    invoke-static {p0, p1, p2}, Lapp/patches/ui/OledModeHelper;->syncActivityNavBarScrim(Landroid/view/Window;Landroid/view/View;Z)V

    if-eqz p0, :cond_scrim_skip

    sget-object v1, Lapp/patches/ui/OledModeHelper;->sLastWindowState:Ljava/util/WeakHashMap;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_scrim_skip
    return-void
.end method

.method private static findHostActivity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 3

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    const/16 v1, 0x8

    if-ge v0, v1, :cond_2

    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    goto :goto_1

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static shouldSkipNavBarStyling(Landroid/view/Window;)Z
    .registers 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0}, Landroid/view/Window;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->findHostActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_4

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    const-string v1, "Player"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_skip

    const-string v1, "Splash"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_skip

    const-string v1, "Camera"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_skip

    const-string v1, "Scan"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_skip

    const-string v1, "MiniApp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_skip
    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private static applyNavBarChrome(Landroid/view/Window;Z)V
    .registers 5

    if-eqz p0, :cond_4

    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->shouldSkipNavBarStyling(Landroid/view/Window;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_1

    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_1
    :try_start_0
    sget-object p1, Lapp/patches/ui/OledModeHelper;->sOrigNavColors:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_2
    const p1, -0xf4f4f1

    :goto_0
    const/high16 v0, -0x80000000

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    const/high16 v0, 0x8000000

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p0, p1}, Landroid/view/Window;->setNavigationBarColor(I)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    const/4 v1, 0x0

    if-lt p1, v0, :cond_3

    invoke-virtual {p0, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    :cond_3
    const/16 v0, 0x1e

    if-lt p1, v0, :cond_legacy

    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    if-eqz p1, :cond_4

    const/16 v0, 0x10

    invoke-interface {p1, v1, v0}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_1

    :cond_legacy
    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    and-int/lit8 p1, p1, -0x11

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_1
    return-void
.end method

.method private static syncActivityNavBarScrim(Landroid/view/Window;Landroid/view/View;Z)V
    .registers 8

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_5

    if-eqz p0, :cond_5

    instance-of v0, p1, Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Dialog;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/Window;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/OledModeHelper;->findHostActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MainActivity"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    :cond_3
    const-string v0, "miku_oled_nav_scrim"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_4

    new-instance v1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setFocusable(Z)V

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/16 v4, 0x50

    invoke-direct {v2, v3, v0, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    move-object v0, p1

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lapp/patches/ui/OledModeHelper$3;

    invoke-direct {v3, v0, v2}, Lapp/patches/ui/OledModeHelper$3;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/ref/WeakReference;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-static {p0, p1, v1, v0, p2}, Lapp/patches/ui/OledModeHelper;->applyActivityNavBarInsetsNow(Landroid/view/Window;Landroid/view/View;Landroid/view/View;Landroid/view/WindowInsets;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_0
    return-void
.end method

.method public static applyActivityNavBarInsetsNow(Landroid/view/Window;Landroid/view/View;Landroid/view/View;Landroid/view/WindowInsets;Z)V
    .registers 11

    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    if-nez p2, :cond_0

    goto/16 :goto_3

    :cond_0
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_1

    return-void

    :cond_1
    if-eqz p4, :cond_2

    const/high16 p4, -0x1000000

    goto :goto_0

    :cond_2
    const p4, -0xf4f4f1

    :goto_0
    invoke-virtual {p2, p4}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    iget p4, p4, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eq p4, v0, :cond_4

    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->shouldSkipNavBarStyling(Landroid/view/Window;)Z

    move-result p0

    if-nez p0, :cond_4

    if-eqz p3, :cond_4

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-virtual {p3, p0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    if-eqz p0, :cond_3

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    goto :goto_1

    :cond_3
    move p0, v1

    goto :goto_1

    :cond_4
    move p0, v1

    :goto_1
    if-lez p0, :cond_6

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    if-eqz p3, :cond_5

    iget p4, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p4, p0, :cond_5

    iput p0, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p2, p3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-eqz p3, :cond_7

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_6
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p3

    const/16 p4, 0x8

    if-eq p3, p4, :cond_7

    invoke-virtual {p2, p4}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    :goto_2
    const p2, 0x1020002

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_9

    const p2, 0x5f4d5223

    invoke-virtual {p1, p2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p3

    instance-of p4, p3, Ljava/lang/Boolean;

    if-nez p4, :cond_8

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result p3

    if-nez p3, :cond_check_child_pad

    const/4 p4, 0x1

    goto :goto_save_pad_flag

    :cond_check_child_pad
    move p4, v1

    :goto_save_pad_flag
    if-eqz p4, :cond_flag_ready

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_flag_ready

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_flag_ready

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_flag_ready

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    if-lez v0, :cond_flag_ready

    if-lez p0, :cond_flag_ready

    if-lt v0, p0, :cond_flag_ready

    move p4, v1

    :cond_flag_ready
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_8
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    if-eq p2, p0, :cond_9

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result p3

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    invoke-virtual {p1, p2, p3, p4, p0}, Landroid/view/View;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_9
    :goto_3
    return-void
.end method

.method private static attachActivityHooks(Landroid/app/Activity;)V
    .registers 4

    .line 169
    if-nez p0, :cond_3

    .line 170
    return-void

    .line 172
    :cond_3
    sget-object v0, Lapp/patches/ui/OledModeHelper;->sActivities:Ljava/util/Set;

    monitor-enter v0

    .line 173
    :try_start_6
    sget-object v1, Lapp/patches/ui/OledModeHelper;->sActivities:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 174
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_5d

    .line 175
    instance-of v0, p0, Landroidx/fragment/app/FragmentActivity;

    if-eqz v0, :cond_34

    .line 176
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    .line 178
    sget-object v1, Lapp/patches/ui/OledModeHelper;->sHookedFragmentActivities:Ljava/util/Set;

    monitor-enter v1

    .line 179
    :try_start_16
    sget-object v2, Lapp/patches/ui/OledModeHelper;->sHookedFragmentActivities:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    .line 180
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_31

    .line 181
    if-eqz v2, :cond_34

    .line 183
    :try_start_1f
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    .line 184
    if-eqz v1, :cond_2e

    .line 185
    new-instance v2, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;

    invoke-direct {v2, v0}, Lapp/patches/ui/OledModeHelper$FragmentCallbacks;-><init>(Landroid/app/Activity;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentManager;->p1(Landroidx/fragment/app/FragmentManager$k;Z)V
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_2f

    .line 188
    :cond_2e
    goto :goto_34

    .line 187
    :catchall_2f
    move-exception v0

    goto :goto_34

    .line 180
    :catchall_31
    move-exception p0

    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw p0

    .line 191
    :cond_34
    :goto_34
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 192
    if-eqz v0, :cond_5c

    .line 193
    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    .line 194
    if-eqz v0, :cond_5c

    .line 196
    sget-object v1, Lapp/patches/ui/OledModeHelper;->sHookedDecorViews:Ljava/util/Set;

    monitor-enter v1

    .line 197
    :try_start_43
    sget-object v2, Lapp/patches/ui/OledModeHelper;->sHookedDecorViews:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    .line 198
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_43 .. :try_end_4a} :catchall_59

    .line 199
    if-eqz v2, :cond_5c

    .line 200
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lapp/patches/ui/OledModeHelper$2;

    invoke-direct {v2, p0, v0}, Lapp/patches/ui/OledModeHelper$2;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    goto :goto_5c

    .line 198
    :catchall_59
    move-exception p0

    :try_start_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_59

    throw p0

    .line 210
    :cond_5c
    :goto_5c
    return-void

    .line 174
    :catchall_5d
    move-exception p0

    :try_start_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5d

    throw p0
.end method

.method private static hasAnyCanvasRgb([I)Z
    .registers 4

    .line 432
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    array-length v2, p0

    if-ge v1, v2, :cond_12

    .line 433
    aget v2, p0, v1

    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isCanvasRgb(I)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 434
    const/4 p0, 0x1

    return p0

    .line 432
    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 437
    :cond_12
    return v0
.end method

.method public static install(Landroid/app/Application;)V
    .registers 3

    .line 66
    if-eqz p0, :cond_17

    sget-boolean v0, Lapp/patches/ui/OledModeHelper;->sInstalled:Z

    if-eqz v0, :cond_7

    goto :goto_17

    .line 69
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/ui/OledModeHelper;->sInstalled:Z

    .line 70
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    .line 71
    new-instance v0, Lapp/patches/ui/OledModeHelper$LifecycleCallbacks;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lapp/patches/ui/OledModeHelper$LifecycleCallbacks;-><init>(Lapp/patches/ui/OledModeHelper-IA;)V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 72
    return-void

    .line 67
    :cond_17
    :goto_17
    return-void
.end method

.method private static isCanvasColor(I)Z
    .registers 3

    .line 420
    const/high16 v0, -0x1000000

    and-int v1, p0, v0

    if-eq v1, v0, :cond_8

    .line 421
    const/4 p0, 0x0

    return p0

    .line 423
    :cond_8
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->isCanvasRgb(I)Z

    move-result p0

    return p0
.end method

.method private static isCanvasRgb(I)Z
    .registers 2

    .line 427
    const v0, 0xffffff

    and-int/2addr p0, v0

    .line 428
    const v0, 0xb0b0f

    if-eq p0, v0, :cond_16

    const v0, 0x101114

    if-eq p0, v0, :cond_16

    const v0, 0x12141c

    if-eq p0, v0, :cond_16

    const v0, 0x14141c

    if-eq p0, v0, :cond_16

    const v0, 0xa0a0c

    if-ne p0, v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 p0, 0x1

    :goto_17
    return p0
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .registers 4

    .line 75
    sget-object v0, Lapp/patches/ui/OledModeHelper;->sCachedEnabled:Ljava/lang/Boolean;

    .line 76
    if-eqz v0, :cond_9

    .line 77
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 79
    :cond_9
    nop

    .line 80
    const/4 v0, 0x1

    if-eqz p0, :cond_24

    .line 82
    :try_start_d
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 83
    if-eqz v1, :cond_14

    move-object p0, v1

    .line 84
    :cond_14
    const-string v1, "miku_oled_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 85
    const-string v1, "oled_enabled"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_21
    .catchall {:try_start_d .. :try_end_21} :catchall_22

    .line 88
    goto :goto_24

    .line 86
    :catchall_22
    move-exception p0

    .line 87
    nop

    .line 90
    :cond_24
    :goto_24
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lapp/patches/ui/OledModeHelper;->sCachedEnabled:Ljava/lang/Boolean;

    .line 91
    return v0
.end method

.method private static refreshAllActivities()V
    .registers 4

    .line 154
    sget-object v0, Lapp/patches/ui/OledModeHelper;->sActivities:Ljava/util/Set;

    monitor-enter v0

    .line 155
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lapp/patches/ui/OledModeHelper;->sActivities:Ljava/util/Set;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 156
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_2e

    .line 157
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_2d

    .line 158
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    .line 159
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_2a

    .line 160
    invoke-virtual {v2}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_27

    .line 161
    goto :goto_2a

    .line 163
    :cond_27
    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->applyToActivity(Landroid/app/Activity;)V

    .line 157
    :cond_2a
    :goto_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 166
    :cond_2d
    return-void

    .line 156
    :catchall_2e
    move-exception v1

    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw v1
.end method

.method private static remapGradientArray([I)[I
    .registers 5

    .line 441
    array-length v0, p0

    new-array v0, v0, [I

    .line 442
    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_1a

    .line 443
    aget v2, p0, v1

    .line 444
    invoke-static {v2}, Lapp/patches/ui/OledModeHelper;->isCanvasRgb(I)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 445
    const/high16 v3, -0x1000000

    and-int/2addr v2, v3

    aput v2, v0, v1

    goto :goto_17

    .line 447
    :cond_15
    aput v2, v0, v1

    .line 442
    :goto_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 450
    :cond_1a
    return-object v0
.end method

.method public static resolveBgColor(Landroid/content/Context;)I
    .registers 5

    .line 127
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 128
    const/high16 p0, -0x1000000

    return p0

    .line 130
    :cond_9
    if-eqz p0, :cond_2d

    .line 132
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "bg_01"

    const-string v2, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 133
    if-eqz v0, :cond_2b

    .line 134
    nop

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0
    :try_end_2a
    .catchall {:try_start_b .. :try_end_2a} :catchall_2c

    return p0

    .line 140
    :cond_2b
    goto :goto_2d

    .line 139
    :catchall_2c
    move-exception p0

    .line 142
    :cond_2d
    :goto_2d
    const p0, -0xf4f4f1

    return p0
.end method

.method public static resolveCardBgColor(Landroid/content/Context;)I
    .registers 5

    sget v0, Lapp/patches/ui/OledModeHelper;->sCachedCardBg:I

    if-eqz v0, :cond_5

    return v0

    :cond_5
    if-eqz p0, :cond_2c

    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "miku_card_bg"

    const-string v2, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2c

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    sput p0, Lapp/patches/ui/OledModeHelper;->sCachedCardBg:I
    :try_end_29
    .catchall {:try_start_7 .. :try_end_29} :catchall_2b

    return p0

    :catchall_2b
    move-exception p0

    :cond_2c
    const p0, -0xf0f0f1

    return p0
.end method

.method public static setEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 101
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/OledModeHelper;->sCachedEnabled:Ljava/lang/Boolean;

    .line 102
    if-eqz p0, :cond_25

    .line 104
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 105
    if-eqz v0, :cond_f

    move-object p0, v0

    .line 106
    :cond_f
    const-string v0, "miku_oled_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 107
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "oled_enabled"

    .line 108
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 109
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_24

    .line 111
    goto :goto_25

    .line 110
    :catchall_24
    move-exception p0

    .line 113
    :cond_25
    :goto_25
    new-instance p0, Lapp/patches/ui/OledModeHelper$1;

    invoke-direct {p0}, Lapp/patches/ui/OledModeHelper$1;-><init>()V

    .line 119
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne p1, v0, :cond_38

    .line 120
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_3d

    .line 122
    :cond_38
    sget-object p1, Lapp/patches/ui/OledModeHelper;->sMainHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 124
    :goto_3d
    return-void
.end method

.method public static toggle(Landroid/app/Activity;)Z
    .registers 2

    .line 95
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 96
    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Lapp/patches/ui/OledModeHelper;->setEnabled(Landroid/content/Context;Z)V

    .line 97
    return v0
.end method
