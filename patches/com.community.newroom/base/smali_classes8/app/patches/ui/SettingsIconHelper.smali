.class public final Lapp/patches/ui/SettingsIconHelper;
.super Ljava/lang/Object;
.source "SettingsIconHelper.java"


# static fields
.field public static final ICON_TINT:I = -0x47473e

.field private static sFlatFadePaint:Landroid/graphics/Paint;

.field private static sFlatSolidPaint:Landroid/graphics/Paint;

.field private static sLastFadeEnd:I

.field private static sLastFadeOled:Z

.field private static sLastFadeStart:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const/4 v0, -0x1

    sput v0, Lapp/patches/ui/SettingsIconHelper;->sLastFadeStart:I

    .line 24
    sput v0, Lapp/patches/ui/SettingsIconHelper;->sLastFadeEnd:I

    .line 25
    const/4 v0, 0x0

    sput-boolean v0, Lapp/patches/ui/SettingsIconHelper;->sLastFadeOled:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method public static addLeadingIconView(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V
    .locals 6

    .line 180
    if-nez p0, :cond_0

    return-void

    .line 181
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 182
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 183
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-static {v0, v3}, Lapp/patches/ui/SettingsIconHelper;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v3}, Lapp/patches/ui/SettingsIconHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, Lapp/patches/ui/SettingsIconHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 185
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 186
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 187
    invoke-static {v3, p1}, Lapp/patches/ui/SettingsIconHelper;->applyToImageView(Landroid/widget/ImageView;Ljava/lang/CharSequence;)V

    .line 188
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v0, v4}, Lapp/patches/ui/SettingsIconHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v4}, Lapp/patches/ui/SettingsIconHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    const/16 v4, 0x11

    invoke-direct {p1, v5, v0, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-virtual {p0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    return-void
.end method

.method public static applyAlpha(Landroid/view/View;F)V
    .locals 2

    .line 125
    if-nez p0, :cond_0

    return-void

    .line 126
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 127
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    .line 128
    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 129
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 130
    return-void

    .line 132
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 133
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 134
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 135
    const-wide/16 v0, 0xaa

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 136
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 137
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 139
    :cond_2
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 141
    :goto_0
    return-void
.end method

.method public static applyArrowCircleBackground(Landroid/view/View;Z)V
    .locals 3

    .line 153
    if-nez p0, :cond_0

    return-void

    .line 154
    :cond_0
    if-eqz p1, :cond_2

    .line 155
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 156
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "bg_miku_header_logo_btn"

    invoke-virtual {v0, v2, v1, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 157
    if-eqz p1, :cond_1

    .line 158
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 160
    :cond_1
    goto :goto_0

    .line 161
    :cond_2
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 163
    :goto_0
    return-void
.end method

.method public static applyArrowRowIcon(Landroid/view/View;Ljava/lang/CharSequence;Z)V
    .locals 1

    .line 166
    if-nez p0, :cond_0

    return-void

    .line 167
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 168
    invoke-static {p0, p2}, Lapp/patches/ui/SettingsIconHelper;->applyArrowCircleBackground(Landroid/view/View;Z)V

    .line 169
    const-string v0, "miku_row_lead_icon"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 170
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 171
    if-eqz p2, :cond_1

    .line 172
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 174
    :cond_1
    check-cast p0, Landroid/widget/ImageView;

    invoke-static {p0, p1}, Lapp/patches/ui/SettingsIconHelper;->applyToImageView(Landroid/widget/ImageView;Ljava/lang/CharSequence;)V

    .line 177
    :cond_2
    :goto_0
    return-void
.end method

.method public static applySwitchIcon(Landroid/view/View;Ljava/lang/CharSequence;F)V
    .locals 1

    .line 144
    if-nez p0, :cond_0

    return-void

    .line 145
    :cond_0
    const-string v0, "miku_row_lead_icon"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 146
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 147
    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v0, p1}, Lapp/patches/ui/SettingsIconHelper;->applyToImageView(Landroid/widget/ImageView;Ljava/lang/CharSequence;)V

    .line 148
    invoke-static {p0, p2}, Lapp/patches/ui/SettingsIconHelper;->applyAlpha(Landroid/view/View;F)V

    .line 150
    :cond_1
    return-void
.end method

.method public static applyToImageView(Landroid/widget/ImageView;Ljava/lang/CharSequence;)V
    .locals 1

    .line 112
    if-nez p0, :cond_0

    return-void

    .line 113
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lapp/patches/ui/SettingsIconHelper;->resolveDrawableId(Landroid/content/Context;Ljava/lang/CharSequence;)I

    move-result p1

    .line 114
    if-eqz p1, :cond_1

    .line 115
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 116
    const p1, -0x47473e

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 117
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 119
    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 120
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 122
    :goto_0
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 31
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static drawFlatHeader(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 13

    .line 263
    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 264
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 265
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 266
    if-lez v0, :cond_8

    if-gtz v1, :cond_1

    goto/16 :goto_2

    .line 268
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 269
    invoke-static {v2}, Lapp/patches/ui/SettingsIconHelper;->isOledActive(Landroid/content/Context;)Z

    move-result v3

    .line 270
    if-eqz v3, :cond_2

    const/high16 v4, -0x1000000

    goto :goto_0

    :cond_2
    const v4, -0xf4f4f1

    :goto_0
    move v10, v4

    .line 271
    if-eqz v3, :cond_3

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    const v4, 0xb0b0f

    :goto_1
    move v11, v4

    .line 273
    invoke-static {p0, v1}, Lapp/patches/ui/SettingsIconHelper;->resolveHeaderSolidBottom(Landroid/view/View;I)I

    move-result p0

    .line 274
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v4}, Lapp/patches/ui/SettingsIconHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v2, p0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 276
    sget-object v2, Lapp/patches/ui/SettingsIconHelper;->sFlatSolidPaint:Landroid/graphics/Paint;

    if-nez v2, :cond_4

    .line 277
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    sput-object v2, Lapp/patches/ui/SettingsIconHelper;->sFlatSolidPaint:Landroid/graphics/Paint;

    .line 279
    :cond_4
    sget-object v2, Lapp/patches/ui/SettingsIconHelper;->sFlatSolidPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 280
    int-to-float v7, v0

    int-to-float v6, p0

    sget-object v9, Lapp/patches/ui/SettingsIconHelper;->sFlatSolidPaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    move v8, v6

    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 282
    move p1, v7

    if-le v1, p0, :cond_7

    .line 283
    sget-object v0, Lapp/patches/ui/SettingsIconHelper;->sFlatFadePaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_5

    sget v0, Lapp/patches/ui/SettingsIconHelper;->sLastFadeStart:I

    if-ne v0, p0, :cond_5

    sget v0, Lapp/patches/ui/SettingsIconHelper;->sLastFadeEnd:I

    if-ne v0, v1, :cond_5

    sget-boolean v0, Lapp/patches/ui/SettingsIconHelper;->sLastFadeOled:Z

    if-eq v0, v3, :cond_6

    .line 284
    :cond_5
    sput p0, Lapp/patches/ui/SettingsIconHelper;->sLastFadeStart:I

    .line 285
    sput v1, Lapp/patches/ui/SettingsIconHelper;->sLastFadeEnd:I

    .line 286
    sput-boolean v3, Lapp/patches/ui/SettingsIconHelper;->sLastFadeOled:Z

    .line 287
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    sput-object p0, Lapp/patches/ui/SettingsIconHelper;->sFlatFadePaint:Landroid/graphics/Paint;

    .line 288
    sget-object p0, Lapp/patches/ui/SettingsIconHelper;->sFlatFadePaint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    int-to-float v9, v1

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    move v7, v8

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move v8, v7

    invoke-virtual {p0, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 294
    :cond_6
    int-to-float p0, v1

    sget-object v9, Lapp/patches/ui/SettingsIconHelper;->sFlatFadePaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    move v7, p1

    move v6, v8

    move v8, p0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 296
    :cond_7
    return-void

    .line 266
    :cond_8
    :goto_2
    return-void

    .line 263
    :cond_9
    :goto_3
    return-void
.end method

.method private static isOledActive(Landroid/content/Context;)Z
    .locals 6

    .line 193
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 195
    :cond_0
    :try_start_0
    const-string v1, "app.patches.ui.OledModeHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isEnabled"

    new-array v3, v0, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 196
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    aput-object p0, v2, v5

    const/4 p0, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 197
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 199
    :cond_1
    goto :goto_0

    .line 198
    :catchall_0
    move-exception p0

    .line 200
    :goto_0
    return v0
.end method

.method public static resolveDrawableId(Landroid/content/Context;Ljava/lang/CharSequence;)I
    .locals 3

    .line 101
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 102
    :cond_0
    invoke-static {p1}, Lapp/patches/ui/SettingsIconHelper;->resolveIconName(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 103
    if-nez p1, :cond_1

    return v0

    .line 105
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 106
    :catchall_0
    move-exception p0

    .line 107
    return v0
.end method

.method private static resolveHeaderSolidBottom(Landroid/view/View;I)I
    .locals 6

    .line 204
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 205
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    return p1

    .line 206
    :cond_0
    check-cast v0, Landroid/view/ViewGroup;

    .line 209
    instance-of v1, v0, Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 210
    const-string v1, "miku_blur_target"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 211
    if-eqz v1, :cond_2

    .line 212
    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 213
    if-lez v3, :cond_1

    if-gt v3, p1, :cond_1

    return v3

    .line 214
    :cond_1
    instance-of v3, v1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_2

    .line 215
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 216
    if-eqz v1, :cond_2

    .line 217
    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 218
    if-lez v1, :cond_2

    if-gt v1, p1, :cond_2

    return v1

    .line 225
    :cond_2
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 226
    nop

    :goto_0
    if-ge v2, v1, :cond_c

    .line 227
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 228
    if-eqz v3, :cond_b

    if-eq v3, p0, :cond_b

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_3

    .line 229
    goto/16 :goto_3

    .line 231
    :cond_3
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    .line 232
    const/4 v5, -0x1

    if-eq v4, v5, :cond_9

    .line 234
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4

    .line 235
    const-string v5, "ll_tab"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 237
    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    .line 238
    if-lez v4, :cond_4

    if-gt v4, p1, :cond_4

    .line 239
    return v4

    .line 241
    :cond_4
    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v4

    if-lez v4, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v4

    if-gt v4, p1, :cond_5

    .line 242
    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result p0

    return p0

    .line 244
    :cond_5
    goto :goto_1

    :cond_6
    const-string v5, "miku_me_header_container"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "search_blur_anchor"

    .line 245
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 246
    :cond_7
    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v4

    .line 247
    if-lez v4, :cond_8

    if-gt v4, p1, :cond_8

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz v5, :cond_8

    return v4

    .line 250
    :cond_8
    :goto_1
    goto :goto_2

    .line 249
    :catchall_0
    move-exception v4

    .line 252
    :cond_9
    :goto_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    .line 253
    const-string v5, "TitleLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "Toolbar"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "PopupFilterView"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 254
    :cond_a
    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v4

    .line 255
    if-lez v4, :cond_b

    if-gt v4, p1, :cond_b

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    if-ltz v3, :cond_b

    return v4

    .line 226
    :cond_b
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 259
    :cond_c
    return p1
.end method

.method public static resolveIconName(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 3

    .line 35
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 36
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 37
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 40
    const-string v2, "downloading"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_25

    const-string v2, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u094d\u0930\u0917\u0924\u093f"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_11

    .line 43
    :cond_1
    const-string v2, "download finished"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_24

    const-string v2, "download complete"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_24

    const-string v2, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u0942\u0930\u094d\u0923"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_10

    .line 46
    :cond_2
    const-string v2, "suggestion"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_23

    const-string v2, "reminder"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_23

    const-string v2, "\u0938\u0941\u091d\u093e\u0935"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_23

    const-string v2, "\u0930\u093f\u092e\u093e\u0907\u0902\u0921\u0930"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_f

    .line 49
    :cond_3
    const-string v2, "widget"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_22

    const-string v2, "\u0935\u093f\u091c\u0947\u091f"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_e

    .line 52
    :cond_4
    const-string v2, "picture-in-picture"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21

    const-string v2, "pip"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21

    const-string v2, "\u092a\u093f\u0915\u094d\u091a\u0930"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_d

    .line 55
    :cond_5
    const-string v2, "media player"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    const-string v2, "control center"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    const-string v2, "\u092e\u0940\u0921\u093f\u092f\u093e"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_c

    .line 58
    :cond_6
    const-string v2, "notification"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1f

    const-string v2, "\u0938\u0942\u091a\u0928\u093e"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto/16 :goto_b

    .line 61
    :cond_7
    const-string v2, "background"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1e

    const-string v2, "\u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto/16 :goto_a

    .line 64
    :cond_8
    const-string v2, "storage"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1d

    const-string v2, "gallery"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1d

    const-string v2, "\u0938\u094d\u091f\u094b\u0930\u0947\u091c"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1d

    const-string v2, "\u0917\u0948\u0932\u0930\u0940"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto/16 :goto_9

    .line 67
    :cond_9
    const-string v2, "oled"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 68
    const-string p0, "ic_miku_set_moon"

    return-object p0

    .line 70
    :cond_a
    const-string v2, "language"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "\u092d\u093e\u0937\u093e"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    goto/16 :goto_8

    .line 73
    :cond_b
    const-string v2, "permission"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1b

    const-string v2, "\u0905\u0928\u0941\u092e\u0924\u093f"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto/16 :goto_7

    .line 76
    :cond_c
    const-string v2, "nsfw"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1a

    const-string v2, "\u0935\u092f\u0938\u094d\u0915"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto/16 :goto_6

    .line 79
    :cond_d
    const-string v2, "battery saver"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_19

    const-string v2, "\u092c\u0948\u091f\u0930\u0940 \u0938\u0947\u0935\u0930"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto/16 :goto_5

    .line 82
    :cond_e
    const-string v2, "haptics"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_18

    const-string v2, "\u0939\u0948\u092a\u094d\u091f\u093f\u0915\u094d\u0938"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_4

    .line 85
    :cond_f
    const-string v2, "cache"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "clear"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "\u0915\u0948\u0936"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_3

    .line 88
    :cond_10
    const-string v2, "report an issue"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_16

    const-string v2, "report bug"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_16

    const-string v2, "\u0938\u092e\u0938\u094d\u092f\u093e"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_2

    .line 91
    :cond_11
    const-string v2, "support group"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "\u0938\u092a\u094b\u0930\u094d\u091f"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_1

    .line 94
    :cond_12
    const-string v2, "community"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "\u0938\u092e\u0941\u0926\u093e\u092f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_0

    .line 97
    :cond_13
    return-object v0

    .line 95
    :cond_14
    :goto_0
    const-string p0, "ic_miku_set_megaphone"

    return-object p0

    .line 92
    :cond_15
    :goto_1
    const-string p0, "ic_miku_set_chat"

    return-object p0

    .line 89
    :cond_16
    :goto_2
    const-string p0, "ic_miku_set_bug"

    return-object p0

    .line 86
    :cond_17
    :goto_3
    const-string p0, "ic_miku_set_broom"

    return-object p0

    .line 83
    :cond_18
    :goto_4
    const-string p0, "ic_miku_set_haptics"

    return-object p0

    .line 80
    :cond_19
    :goto_5
    const-string p0, "ic_miku_set_battery_leaf"

    return-object p0

    .line 77
    :cond_1a
    :goto_6
    const-string p0, "ic_miku_set_eye_off"

    return-object p0

    .line 74
    :cond_1b
    :goto_7
    const-string p0, "ic_miku_set_shield"

    return-object p0

    .line 71
    :cond_1c
    :goto_8
    const-string p0, "ic_action_language"

    return-object p0

    .line 65
    :cond_1d
    :goto_9
    const-string p0, "ic_miku_set_folder"

    return-object p0

    .line 62
    :cond_1e
    :goto_a
    const-string p0, "ic_miku_set_bg_sync"

    return-object p0

    .line 59
    :cond_1f
    :goto_b
    const-string p0, "ic_miku_set_bell"

    return-object p0

    .line 56
    :cond_20
    :goto_c
    const-string p0, "ic_miku_set_play_pause"

    return-object p0

    .line 53
    :cond_21
    :goto_d
    const-string p0, "ic_miku_set_pip"

    return-object p0

    .line 50
    :cond_22
    :goto_e
    const-string p0, "ic_miku_set_widget_grid"

    return-object p0

    .line 47
    :cond_23
    :goto_f
    const-string p0, "ic_miku_set_clock"

    return-object p0

    .line 44
    :cond_24
    :goto_10
    const-string p0, "ic_miku_set_check_circle"

    return-object p0

    .line 41
    :cond_25
    :goto_11
    const-string p0, "ic_miku_update_download"

    return-object p0
.end method
