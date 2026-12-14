.class public final Lapp/patches/ui/MikuFxHelper;
.super Ljava/lang/Object;
.source "MikuFxHelper.java"


# static fields
.field private static final KEY_BATTERY_SAVER:Ljava/lang/String; = "battery_saver"

.field private static final KEY_HAPTICS_ENABLED:Ljava/lang/String; = "haptics_enabled"

.field private static final PREFS_NAME:Ljava/lang/String; = "miku_fx_prefs"

.field private static volatile sAppCtx:Landroid/content/Context;

.field private static volatile sBatterySaver:Z

.field private static sBlurMethodResolved:Z

.field private static volatile sHapticsPref:Z

.field private static sHeaderLastH:I

.field private static sHeaderLastOled:Z

.field private static sHeaderPaint:Landroid/graphics/Paint;

.field private static volatile sLastRootRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastTakMs:J

.field private static final sPillFillPaint:Landroid/graphics/Paint;

.field private static final sPillRect:Landroid/graphics/RectF;

.field private static final sPillStrokePaint:Landroid/graphics/Paint;

.field private static volatile sPrefsLoaded:Z

.field private static sSetRenderEffectMethod:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 41
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/MikuFxHelper;->sPrefsLoaded:Z

    .line 42
    sput-boolean v0, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    .line 43
    const/4 v1, 0x1

    sput-boolean v1, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    .line 44
    const/4 v2, 0x0

    sput-object v2, Lapp/patches/ui/MikuFxHelper;->sAppCtx:Landroid/content/Context;

    .line 45
    sput-object v2, Lapp/patches/ui/MikuFxHelper;->sLastRootRef:Ljava/lang/ref/WeakReference;

    .line 46
    const-wide/16 v2, 0x0

    sput-wide v2, Lapp/patches/ui/MikuFxHelper;->sLastTakMs:J

    .line 49
    const/4 v2, -0x1

    sput v2, Lapp/patches/ui/MikuFxHelper;->sHeaderLastH:I

    .line 50
    sput-boolean v0, Lapp/patches/ui/MikuFxHelper;->sHeaderLastOled:Z

    .line 52
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v2, Lapp/patches/ui/MikuFxHelper;->sPillFillPaint:Landroid/graphics/Paint;

    .line 53
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v2, Lapp/patches/ui/MikuFxHelper;->sPillStrokePaint:Landroid/graphics/Paint;

    .line 54
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    sput-object v1, Lapp/patches/ui/MikuFxHelper;->sPillRect:Landroid/graphics/RectF;

    .line 57
    sput-boolean v0, Lapp/patches/ui/MikuFxHelper;->sBlurMethodResolved:Z

    .line 60
    sget-object v0, Lapp/patches/ui/MikuFxHelper;->sPillFillPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    sget-object v0, Lapp/patches/ui/MikuFxHelper;->sPillStrokePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 62
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    return-void
.end method

.method public static drawBatterySaverFlatHeader(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 13

    .line 329
    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto :goto_4

    .line 332
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 333
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 334
    if-lez v0, :cond_7

    if-gtz v1, :cond_1

    goto :goto_3

    .line 337
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isOled(Landroid/content/Context;)Z

    move-result p0

    .line 338
    sget-object v2, Lapp/patches/ui/MikuFxHelper;->sHeaderPaint:Landroid/graphics/Paint;

    if-eqz v2, :cond_2

    sget v2, Lapp/patches/ui/MikuFxHelper;->sHeaderLastH:I

    if-ne v2, v1, :cond_2

    sget-boolean v2, Lapp/patches/ui/MikuFxHelper;->sHeaderLastOled:Z

    if-eq v2, p0, :cond_6

    .line 339
    :cond_2
    sput v1, Lapp/patches/ui/MikuFxHelper;->sHeaderLastH:I

    .line 340
    sput-boolean p0, Lapp/patches/ui/MikuFxHelper;->sHeaderLastOled:Z

    .line 341
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 342
    if-eqz p0, :cond_3

    const/high16 v3, -0xb000000

    goto :goto_0

    :cond_3
    const v3, -0xaf4f4f1

    .line 343
    :goto_0
    if-eqz p0, :cond_4

    const/high16 v4, -0x48000000

    goto :goto_1

    :cond_4
    const v4, -0x47f4f4f1

    .line 344
    :goto_1
    if-eqz p0, :cond_5

    const/4 p0, 0x0

    goto :goto_2

    :cond_5
    const p0, 0xb0b0f

    .line 345
    :goto_2
    new-instance v5, Landroid/graphics/LinearGradient;

    int-to-float v9, v1

    filled-new-array {v3, v4, p0}, [I

    move-result-object v10

    const/4 p0, 0x3

    new-array v11, p0, [F

    fill-array-data v11, :array_0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 350
    sput-object v2, Lapp/patches/ui/MikuFxHelper;->sHeaderPaint:Landroid/graphics/Paint;

    .line 352
    :cond_6
    int-to-float v9, v0

    int-to-float v10, v1

    sget-object v11, Lapp/patches/ui/MikuFxHelper;->sHeaderPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 353
    return-void

    .line 335
    :cond_7
    :goto_3
    return-void

    .line 330
    :cond_8
    :goto_4
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static drawBatterySaverFlatPill(Landroid/graphics/Canvas;IIFFLandroid/content/Context;)V
    .locals 2

    .line 362
    if-eqz p0, :cond_3

    if-lez p1, :cond_3

    if-gtz p2, :cond_0

    goto :goto_2

    .line 365
    :cond_0
    invoke-static {p5}, Lapp/patches/ui/MikuFxHelper;->isOled(Landroid/content/Context;)Z

    move-result p5

    .line 366
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v1, p4, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 367
    sget-object v1, Lapp/patches/ui/MikuFxHelper;->sPillRect:Landroid/graphics/RectF;

    int-to-float p1, p1

    sub-float/2addr p1, v0

    int-to-float p2, p2

    sub-float/2addr p2, v0

    invoke-virtual {v1, v0, v0, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 368
    sget-object p1, Lapp/patches/ui/MikuFxHelper;->sPillFillPaint:Landroid/graphics/Paint;

    if-eqz p5, :cond_1

    const p2, -0x14f8f8f7

    goto :goto_0

    :cond_1
    const p2, -0x14ecece6    # -1.778023E26f

    :goto_0
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 369
    sget-object p1, Lapp/patches/ui/MikuFxHelper;->sPillStrokePaint:Landroid/graphics/Paint;

    if-eqz p5, :cond_2

    const p2, 0x26ffffff

    goto :goto_1

    :cond_2
    const p2, 0x20ffffff

    :goto_1
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 370
    sget-object p1, Lapp/patches/ui/MikuFxHelper;->sPillStrokePaint:Landroid/graphics/Paint;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p4}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 371
    sget-object p1, Lapp/patches/ui/MikuFxHelper;->sPillRect:Landroid/graphics/RectF;

    sget-object p2, Lapp/patches/ui/MikuFxHelper;->sPillFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p3, p3, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 372
    sget-object p1, Lapp/patches/ui/MikuFxHelper;->sPillRect:Landroid/graphics/RectF;

    sget-object p2, Lapp/patches/ui/MikuFxHelper;->sPillStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p3, p3, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 373
    return-void

    .line 363
    :cond_3
    :goto_2
    return-void
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .locals 2

    .line 114
    sget-boolean v0, Lapp/patches/ui/MikuFxHelper;->sPrefsLoaded:Z

    if-eqz v0, :cond_0

    .line 115
    return-void

    .line 117
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 118
    if-nez p0, :cond_1

    .line 119
    return-void

    .line 122
    :cond_1
    :try_start_0
    const-string v0, "miku_fx_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 123
    const-string v0, "battery_saver"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    .line 124
    const-string v0, "haptics_enabled"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    .line 125
    sput-boolean v1, Lapp/patches/ui/MikuFxHelper;->sPrefsLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    goto :goto_0

    .line 126
    :catchall_0
    move-exception p0

    .line 128
    :goto_0
    return-void
.end method

.method private static findAnyResumedDecorView()Landroid/view/View;
    .locals 5

    .line 285
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "app.patches.ui.OledModeHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 286
    const-string v2, "sActivities"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 287
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 288
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 289
    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_3

    .line 290
    nop

    .line 291
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v2, v0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 292
    instance-of v4, v3, Landroid/app/Activity;

    if-eqz v4, :cond_1

    .line 293
    check-cast v3, Landroid/app/Activity;

    .line 294
    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 295
    nop

    .line 296
    move-object v2, v3

    goto :goto_1

    .line 298
    :cond_0
    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_1

    .line 299
    move-object v2, v3

    .line 302
    :cond_1
    goto :goto_0

    .line 303
    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 304
    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 308
    :cond_3
    goto :goto_2

    .line 307
    :catchall_0
    move-exception v1

    .line 309
    :goto_2
    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 68
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 69
    if-eqz p0, :cond_0

    sget-boolean v0, Lapp/patches/ui/MikuFxHelper;->sPrefsLoaded:Z

    if-nez v0, :cond_0

    .line 70
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 72
    :cond_0
    return-void
.end method

.method public static invalidateBlurTree(Landroid/view/View;)V
    .locals 5

    .line 376
    if-nez p0, :cond_0

    .line 377
    return-void

    .line 379
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 380
    const-string v1, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 381
    const-string v1, "RealtimeBlur"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 382
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 384
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_5

    .line 386
    :try_start_0
    sget-boolean v0, Lapp/patches/ui/MikuFxHelper;->sBlurMethodResolved:Z

    if-nez v0, :cond_3

    .line 387
    const/4 v0, 0x1

    sput-boolean v0, Lapp/patches/ui/MikuFxHelper;->sBlurMethodResolved:Z

    .line 388
    const-string v1, "android.graphics.RenderEffect"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 389
    const-class v3, Landroid/view/View;

    const-string v4, "setRenderEffect"

    new-array v0, v0, [Ljava/lang/Class;

    aput-object v1, v0, v2

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuFxHelper;->sSetRenderEffectMethod:Ljava/lang/reflect/Method;

    .line 391
    :cond_3
    sget-object v0, Lapp/patches/ui/MikuFxHelper;->sSetRenderEffectMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_4

    .line 393
    const v0, 0x5f4d4b35

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    .line 394
    if-eqz v1, :cond_4

    .line 395
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 396
    sget-object v0, Lapp/patches/ui/MikuFxHelper;->sSetRenderEffectMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 400
    :cond_4
    goto :goto_0

    .line 399
    :catchall_0
    move-exception v0

    .line 402
    :cond_5
    :goto_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    .line 403
    check-cast p0, Landroid/view/ViewGroup;

    .line 404
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_6

    .line 405
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->invalidateBlurTree(Landroid/view/View;)V

    .line 404
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 408
    :cond_6
    return-void
.end method

.method public static isBatterySaverEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 135
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 136
    sget-boolean p0, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    return p0
.end method

.method public static isBlurAllowed(Landroid/content/Context;)Z
    .locals 0

    .line 140
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->isBatterySaverEnabled(Landroid/content/Context;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isHapticsEffectiveEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 176
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 177
    sget-boolean p0, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    if-nez p0, :cond_0

    sget-boolean p0, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isHapticsUserPrefEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 171
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 172
    sget-boolean p0, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    return p0
.end method

.method private static isOled(Landroid/content/Context;)Z
    .locals 6

    .line 318
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "app.patches.ui.OledModeHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 319
    const-string v2, "isEnabled"

    new-array v3, v0, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 320
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 321
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 324
    :cond_0
    goto :goto_0

    .line 323
    :catchall_0
    move-exception p0

    .line 325
    :goto_0
    return v0
.end method

.method public static performTak(Landroid/view/View;)V
    .locals 7

    .line 205
    if-nez p0, :cond_0

    .line 206
    return-void

    .line 208
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 209
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 210
    sget-object v1, Lapp/patches/ui/MikuFxHelper;->sAppCtx:Landroid/content/Context;

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    .line 211
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->resolveAppContext(Landroid/content/Context;)Landroid/content/Context;

    .line 213
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 214
    if-eqz v0, :cond_2

    .line 215
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lapp/patches/ui/MikuFxHelper;->sLastRootRef:Ljava/lang/ref/WeakReference;

    .line 217
    :cond_2
    sget-boolean v1, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    if-nez v1, :cond_6

    sget-boolean v1, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    if-nez v1, :cond_3

    goto :goto_1

    .line 220
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 221
    sget-wide v3, Lapp/patches/ui/MikuFxHelper;->sLastTakMs:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x12

    cmp-long v3, v3, v5

    if-gez v3, :cond_4

    .line 222
    return-void

    .line 224
    :cond_4
    sput-wide v1, Lapp/patches/ui/MikuFxHelper;->sLastTakMs:J

    .line 226
    const/4 v1, 0x1

    const/4 v2, 0x4

    :try_start_0
    invoke-virtual {p0, v2, v1}, Landroid/view/View;->performHapticFeedback(II)Z

    move-result v3

    .line 229
    if-nez v3, :cond_5

    if-eqz v0, :cond_5

    if-eq v0, p0, :cond_5

    .line 230
    invoke-virtual {v0, v2, v1}, Landroid/view/View;->performHapticFeedback(II)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    :cond_5
    goto :goto_0

    .line 234
    :catchall_0
    move-exception p0

    .line 236
    :goto_0
    return-void

    .line 218
    :cond_6
    :goto_1
    return-void
.end method

.method public static performTakFromCompose()V
    .locals 2

    .line 239
    const/4 v0, 0x0

    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 240
    sget-boolean v1, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    if-nez v1, :cond_4

    sget-boolean v1, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    sget-object v1, Lapp/patches/ui/MikuFxHelper;->sLastRootRef:Ljava/lang/ref/WeakReference;

    .line 244
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 245
    :cond_1
    if-nez v0, :cond_2

    .line 246
    invoke-static {}, Lapp/patches/ui/MikuFxHelper;->findAnyResumedDecorView()Landroid/view/View;

    move-result-object v0

    .line 248
    :cond_2
    if-eqz v0, :cond_3

    .line 249
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V

    .line 251
    :cond_3
    return-void

    .line 241
    :cond_4
    :goto_0
    return-void
.end method

.method public static performTakGlobal(Landroid/content/Context;)V
    .locals 0

    .line 254
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveDecor(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    .line 255
    if-eqz p0, :cond_0

    .line 256
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V

    goto :goto_0

    .line 258
    :cond_0
    invoke-static {}, Lapp/patches/ui/MikuFxHelper;->performTakFromCompose()V

    .line 260
    :goto_0
    return-void
.end method

.method private static refreshWindowVisuals(Landroid/content/Context;)V
    .locals 2

    .line 411
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveDecor(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    .line 412
    if-eqz p0, :cond_0

    .line 413
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->invalidateBlurTree(Landroid/view/View;)V

    .line 414
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 417
    :cond_0
    :try_start_0
    const-string p0, "app.patches.ui.OledModeHelper"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 418
    const-string v0, "sActivities"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 419
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 420
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 421
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_2

    .line 422
    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 423
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1

    .line 424
    check-cast v0, Landroid/app/Activity;

    .line 425
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 426
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 427
    if-eqz v0, :cond_1

    .line 428
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->invalidateBlurTree(Landroid/view/View;)V

    .line 429
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 433
    :cond_1
    goto :goto_0

    .line 436
    :cond_2
    goto :goto_1

    .line 435
    :catchall_0
    move-exception p0

    .line 437
    :goto_1
    return-void
.end method

.method private static resolveAppContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 4

    .line 89
    if-eqz p0, :cond_1

    .line 90
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 91
    if-eqz v0, :cond_0

    .line 92
    sput-object v0, Lapp/patches/ui/MikuFxHelper;->sAppCtx:Landroid/content/Context;

    .line 93
    return-object v0

    .line 95
    :cond_0
    return-object p0

    .line 97
    :cond_1
    sget-object p0, Lapp/patches/ui/MikuFxHelper;->sAppCtx:Landroid/content/Context;

    if-eqz p0, :cond_2

    .line 98
    sget-object p0, Lapp/patches/ui/MikuFxHelper;->sAppCtx:Landroid/content/Context;

    return-object p0

    .line 101
    :cond_2
    const/4 p0, 0x0

    :try_start_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 102
    const-string v1, "currentApplication"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 103
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 104
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_3

    .line 105
    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/MikuFxHelper;->sAppCtx:Landroid/content/Context;

    .line 106
    sget-object p0, Lapp/patches/ui/MikuFxHelper;->sAppCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 109
    :cond_3
    goto :goto_0

    .line 108
    :catchall_0
    move-exception v0

    .line 110
    :goto_0
    return-object p0
.end method

.method private static resolveDecor(Landroid/content/Context;)Landroid/view/View;
    .locals 2

    .line 263
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 264
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    .line 265
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 266
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 269
    :cond_0
    nop

    .line 270
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_2

    .line 271
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 272
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    .line 273
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 274
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 277
    :cond_1
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 279
    :cond_2
    sget-object p0, Lapp/patches/ui/MikuFxHelper;->sLastRootRef:Ljava/lang/ref/WeakReference;

    .line 280
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public static toggleBatterySaver(Landroid/content/Context;)Z
    .locals 5

    .line 144
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 145
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 146
    sget-boolean v1, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    .line 147
    xor-int/lit8 v2, v1, 0x1

    sput-boolean v2, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    .line 148
    const/4 v3, 0x1

    sput-boolean v3, Lapp/patches/ui/MikuFxHelper;->sPrefsLoaded:Z

    .line 149
    if-eqz v0, :cond_0

    .line 151
    :try_start_0
    const-string v3, "miku_fx_prefs"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 152
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "battery_saver"

    .line 153
    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 154
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    goto :goto_0

    .line 155
    :catchall_0
    move-exception v0

    .line 159
    :cond_0
    :goto_0
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->refreshWindowVisuals(Landroid/content/Context;)V

    .line 160
    if-eqz v1, :cond_1

    sget-boolean v0, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    if-eqz v0, :cond_1

    .line 161
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveDecor(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V

    .line 163
    :cond_1
    return v2
.end method

.method public static toggleHaptics(Landroid/content/Context;Landroid/view/View;)Z
    .locals 5

    .line 181
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 182
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 183
    sget-boolean v1, Lapp/patches/ui/MikuFxHelper;->sBatterySaver:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 184
    return v2

    .line 186
    :cond_0
    sget-boolean v1, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    .line 187
    xor-int/lit8 v3, v1, 0x1

    sput-boolean v3, Lapp/patches/ui/MikuFxHelper;->sHapticsPref:Z

    .line 188
    const/4 v4, 0x1

    sput-boolean v4, Lapp/patches/ui/MikuFxHelper;->sPrefsLoaded:Z

    .line 189
    if-eqz v0, :cond_1

    .line 191
    :try_start_0
    const-string v4, "miku_fx_prefs"

    invoke-virtual {v0, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 192
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "haptics_enabled"

    .line 193
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 194
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 196
    goto :goto_0

    .line 195
    :catchall_0
    move-exception v0

    .line 198
    :cond_1
    :goto_0
    if-nez v1, :cond_3

    .line 199
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p0}, Lapp/patches/ui/MikuFxHelper;->resolveDecor(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lapp/patches/ui/MikuFxHelper;->performTak(Landroid/view/View;)V

    .line 201
    :cond_3
    return v3
.end method

.method public static trackView(Landroid/view/View;)V
    .locals 1

    .line 75
    if-nez p0, :cond_0

    .line 76
    return-void

    .line 78
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 79
    if-eqz v0, :cond_1

    .line 80
    invoke-static {v0}, Lapp/patches/ui/MikuFxHelper;->resolveAppContext(Landroid/content/Context;)Landroid/content/Context;

    .line 82
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 83
    if-eqz p0, :cond_2

    .line 84
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/patches/ui/MikuFxHelper;->sLastRootRef:Ljava/lang/ref/WeakReference;

    .line 86
    :cond_2
    return-void
.end method
