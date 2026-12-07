.class public final Lapp/patches/ui/DialogRedesignHelper;
.super Ljava/lang/Object;
.source "DialogRedesignHelper.java"


# static fields
.field private static final KEY_BOUNCE_ATTACHED:I = 0x5f4d4b01

.field private static final PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

.field private static final PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/DialogRedesignHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    .line 28
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3fe66666    # 1.8f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/DialogRedesignHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/view/animation/DecelerateInterpolator;
    .locals 1

    .line 25
    sget-object v0, Lapp/patches/ui/DialogRedesignHelper;->PRESS_DOWN_INTERP:Landroid/view/animation/DecelerateInterpolator;

    return-object v0
.end method

.method static synthetic access$100()Landroid/view/animation/OvershootInterpolator;
    .locals 1

    .line 25
    sget-object v0, Lapp/patches/ui/DialogRedesignHelper;->PRESS_UP_INTERP:Landroid/view/animation/OvershootInterpolator;

    return-object v0
.end method

.method public static applySheetWindowChrome(Landroid/view/Window;)V
    .locals 3

    .line 172
    if-nez p0, :cond_0

    .line 173
    return-void

    .line 176
    :cond_0
    const v0, 0xc000400

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 179
    const/high16 v0, -0x80000000

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    .line 180
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 181
    invoke-virtual {p0}, Landroid/view/Window;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lapp/patches/ui/DialogRedesignHelper;->resolveSheetBgColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 182
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_1

    .line 183
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 185
    :cond_1
    const v0, 0x3e8f5c29    # 0.28f

    invoke-virtual {p0, v0}, Landroid/view/Window;->setDimAmount(F)V

    .line 186
    const/16 v0, 0x50

    invoke-virtual {p0, v0}, Landroid/view/Window;->setGravity(I)V

    .line 188
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 189
    if-eqz v1, :cond_2

    .line 190
    const/4 v2, -0x2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 191
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 192
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 195
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->setDecorFitsSystemWindowsFalse(Landroid/view/Window;)V

    .line 196
    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->configureBottomSheetContainer(Landroid/view/View;)V

    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->applySheetSurface(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    goto :goto_0

    .line 197
    :catchall_0
    move-exception p0

    .line 199
    :goto_0
    return-void
.end method

.method public static attachPressBounce(Landroid/view/View;)V
    .locals 3

    .line 33
    if-nez p0, :cond_0

    .line 34
    return-void

    .line 36
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x5f4d4b01

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    return-void

    .line 39
    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 40
    new-instance v0, Lapp/patches/ui/DialogRedesignHelper$1;

    invoke-direct {v0}, Lapp/patches/ui/DialogRedesignHelper$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 65
    return-void
.end method

.method public static bindLanguageOption(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    .locals 3

    .line 69
    if-nez p0, :cond_0

    .line 70
    return-void

    .line 72
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 73
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 74
    const-string v1, "drawable"

    if-eqz p3, :cond_1

    .line 75
    const-string v2, "bg_modern_sheet_option_selected"

    invoke-static {v0, v2, v1}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    .line 76
    :cond_1
    const-string v2, "bg_modern_sheet_option_card"

    invoke-static {v0, v2, v1}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 77
    :goto_0
    if-eqz v0, :cond_2

    .line 78
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 81
    :cond_2
    const/4 v0, -0x1

    if-eqz p1, :cond_4

    .line 82
    if-eqz p3, :cond_3

    move v1, v0

    goto :goto_1

    :cond_3
    const v1, -0x141410

    :goto_1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 83
    nop

    .line 84
    const-string v1, "sans-serif-medium"

    invoke-static {v1, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    .line 83
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 86
    :cond_4
    if-eqz p2, :cond_8

    .line 87
    if-nez p1, :cond_6

    .line 88
    if-eqz p3, :cond_5

    goto :goto_2

    :cond_5
    const v0, -0x272721

    :goto_2
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    nop

    .line 90
    const-string p1, "sans-serif"

    invoke-static {p1, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 89
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_4

    .line 92
    :cond_6
    if-eqz p3, :cond_7

    const p1, -0x4c000001

    goto :goto_3

    :cond_7
    const p1, -0x7f67675e

    :goto_3
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    :cond_8
    :goto_4
    const-string p1, "miku_check_icon"

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 97
    if-eqz p0, :cond_a

    .line 98
    if-eqz p3, :cond_9

    const/4 p1, 0x0

    goto :goto_5

    :cond_9
    const/16 p1, 0x8

    :goto_5
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 100
    :cond_a
    return-void
.end method

.method public static bindMoreActionItem(Landroid/view/View;Landroid/widget/TextView;ZZ)V
    .locals 6

    .line 104
    if-eqz p0, :cond_0

    .line 105
    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 107
    :cond_0
    if-nez p1, :cond_1

    .line 108
    return-void

    .line 110
    :cond_1
    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 111
    const/16 v1, 0xc

    const-string v2, "sans-serif-medium"

    const-string v3, "drawable"

    const/4 v4, 0x0

    if-eqz p2, :cond_4

    .line 112
    const-string p2, "bg_modern_sheet_option_danger"

    invoke-static {v0, p2, v3}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 113
    if-eqz p0, :cond_2

    if-eqz p2, :cond_2

    .line 114
    invoke-virtual {p0, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 116
    :cond_2
    const p0, -0xbac6

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 118
    const-string p0, "ic_sheet_trash_red"

    invoke-static {v0, p0, v3}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 119
    invoke-virtual {p1, p0, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 120
    if-eqz p0, :cond_3

    invoke-static {v0, v1}, Lapp/patches/ui/DialogRedesignHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    :cond_3
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 121
    goto :goto_0

    :cond_4
    const p2, -0xd0d09

    const-string v5, "bg_modern_sheet_option_card"

    if-eqz p3, :cond_7

    .line 122
    invoke-static {v0, v5, v3}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 123
    if-eqz p0, :cond_5

    if-eqz p3, :cond_5

    .line 124
    invoke-virtual {p0, p3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 126
    :cond_5
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 128
    const-string p0, "ic_sheet_phone_save"

    invoke-static {v0, p0, v3}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 129
    invoke-virtual {p1, p0, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 130
    if-eqz p0, :cond_6

    invoke-static {v0, v1}, Lapp/patches/ui/DialogRedesignHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    :cond_6
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 131
    goto :goto_0

    .line 132
    :cond_7
    invoke-static {v0, v5, v3}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 133
    if-eqz p0, :cond_8

    if-eqz p3, :cond_8

    .line 134
    invoke-virtual {p0, p3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 136
    :cond_8
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 138
    invoke-virtual {p1, v4, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 139
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 141
    :goto_0
    return-void
.end method

.method private static configureBottomSheetContainer(Landroid/view/View;)V
    .locals 5

    .line 211
    const-string v0, "id"

    const-string v1, "design_bottom_sheet"

    if-nez p0, :cond_0

    .line 212
    return-void

    .line 215
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 216
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 217
    if-nez v3, :cond_1

    .line 218
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "com.google.android.material"

    invoke-virtual {v2, v1, v0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 220
    :cond_1
    if-eqz v3, :cond_4

    .line 221
    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 222
    if-eqz p0, :cond_4

    .line 223
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 224
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 225
    if-eqz v0, :cond_2

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v2, -0x2

    if-eq v1, v2, :cond_2

    .line 226
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 227
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 230
    :cond_2
    :try_start_1
    const-string v0, "com.google.android.material.bottomsheet.BottomSheetBehavior"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 232
    const-string v1, "from"

    const-class v2, Landroid/view/View;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 233
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 234
    if-eqz p0, :cond_3

    .line 235
    const-string v1, "setSkipCollapsed"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    const-string v1, "setState"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 239
    :cond_3
    goto :goto_0

    .line 238
    :catchall_0
    move-exception p0

    .line 243
    :cond_4
    :goto_0
    goto :goto_1

    .line 242
    :catchall_1
    move-exception p0

    .line 244
    :goto_1
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 254
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 255
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 247
    if-nez p0, :cond_0

    .line 248
    const/4 p0, 0x0

    return p0

    .line 250
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static setDecorFitsSystemWindowsFalse(Landroid/view/Window;)V
    .locals 4

    .line 203
    :try_start_0
    const-string v0, "androidx.core.view.WindowCompat"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 204
    const-string v1, "setDecorFitsSystemWindows"

    const-class v2, Landroid/view/Window;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 205
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    goto :goto_0

    .line 206
    :catchall_0
    move-exception p0

    .line 208
    :goto_0
    return-void
.end method

.method public static styleClearHistoryViews(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 149
    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 150
    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 151
    if-eqz p0, :cond_0

    .line 152
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 153
    const-string v0, "ic_sheet_trash_red"

    const-string v1, "drawable"

    invoke-static {p1, v0, v1}, Lapp/patches/ui/DialogRedesignHelper;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 154
    if-eqz v0, :cond_0

    .line 155
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 156
    const/16 v0, 0xc

    invoke-static {p1, v0}, Lapp/patches/ui/DialogRedesignHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 159
    :cond_0
    return-void
.end method

.method public static styleConfirmButtons(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 144
    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 145
    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 146
    return-void
.end method

.method public static styleDownloadingTipsViews(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/ImageView;)V
    .locals 0

    .line 163
    invoke-static {p0}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 164
    invoke-static {p1}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 165
    invoke-static {p2}, Lapp/patches/ui/DialogRedesignHelper;->attachPressBounce(Landroid/view/View;)V

    .line 166
    if-eqz p3, :cond_0

    .line 167
    const p0, -0x1af6ec

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 169
    :cond_0
    return-void
.end method

.method private static resolveSheetBgColor(Landroid/content/Context;)I
    .locals 4

    if-eqz p0, :cond_fallback

    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "resolveBgColor"

    const-class v2, Landroid/content/Context;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_fallback

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception v0

    :cond_fallback
    const p0, -0xf4f4f1

    return p0
.end method

.method public static applySheetSurface(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "applySurface"

    const-class v2, Landroid/view/View;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
