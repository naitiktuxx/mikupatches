.class public final Lapp/patches/ui/OfflinePlayerBridge;
.super Ljava/lang/Object;
.source "OfflinePlayerBridge.java"


# static fields
.field private static final sOfflineLayers:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final sOfflineSpeeds:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineLayers:Ljava/util/WeakHashMap;

    .line 15
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineSpeeds:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 13
    invoke-static {p0, p1}, Lapp/patches/ui/OfflinePlayerBridge;->enableControl(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static addOfflineAudioNote(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 8

    .line 154
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 155
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 156
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 157
    const-string v2, "AUDIO"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    const/high16 v2, 0x41300000    # 11.0f

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 159
    const v2, -0x615c50

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 160
    const v2, 0x3da3d70a    # 0.08f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 161
    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 162
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 166
    const-string p0, "Audio track is fixed in downloaded video."

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    const/high16 p0, 0x41580000    # 13.5f

    invoke-virtual {v1, v3, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 168
    const p0, -0x858179

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, p0, v3, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 170
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    return-void

    .line 154
    :cond_1
    :goto_0
    return-void
.end method

.method public static applySpeed(Landroid/view/View;F)Z
    .locals 7

    .line 100
    invoke-static {p0}, Lapp/patches/ui/OfflinePlayerBridge;->isOffline(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 101
    :cond_0
    sget-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineSpeeds:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineLayers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 103
    const-string v2, "b0"

    invoke-static {v0, v2}, Lapp/patches/ui/OfflinePlayerBridge;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 104
    const-string v2, "b"

    invoke-static {v0, v2}, Lapp/patches/ui/OfflinePlayerBridge;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 105
    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 107
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setSpeed"

    new-array v5, v2, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 108
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v1

    invoke-virtual {v3, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    goto :goto_0

    .line 109
    :catchall_0
    move-exception v0

    .line 112
    :cond_1
    :goto_0
    invoke-static {p0, p1}, Lapp/patches/ui/OfflinePlayerBridge;->updateSpeedLabel(Landroid/view/View;F)V

    .line 113
    return v2
.end method

.method public static attachLand(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 38
    if-nez p1, :cond_0

    return-void

    .line 39
    :cond_0
    sget-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineLayers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1, p0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    new-instance p0, Lapp/patches/ui/OfflinePlayerBridge$2;

    invoke-direct {p0, p1}, Lapp/patches/ui/OfflinePlayerBridge$2;-><init>(Landroid/view/View;)V

    .line 47
    if-eqz p2, :cond_1

    .line 48
    invoke-static {p2, p0}, Lapp/patches/ui/OfflinePlayerBridge;->enableControl(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 50
    :cond_1
    if-eqz p3, :cond_2

    .line 51
    invoke-static {p3, p0}, Lapp/patches/ui/OfflinePlayerBridge;->enableControl(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 53
    :cond_2
    if-eqz p4, :cond_3

    .line 54
    new-instance p0, Lapp/patches/ui/OfflinePlayerBridge$3;

    invoke-direct {p0, p1}, Lapp/patches/ui/OfflinePlayerBridge$3;-><init>(Landroid/view/View;)V

    .line 60
    invoke-static {p4, p0}, Lapp/patches/ui/OfflinePlayerBridge;->enableControl(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 61
    new-instance p2, Lapp/patches/ui/OfflinePlayerBridge$4;

    invoke-direct {p2, p4, p0, p1}, Lapp/patches/ui/OfflinePlayerBridge$4;-><init>(Landroid/view/View;Landroid/view/View$OnClickListener;Landroid/view/View;)V

    invoke-virtual {p4, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 68
    invoke-static {p1}, Lapp/patches/ui/OfflinePlayerBridge;->getSpeed(Landroid/view/View;)F

    move-result p0

    invoke-static {p1, p0}, Lapp/patches/ui/OfflinePlayerBridge;->updateSpeedLabel(Landroid/view/View;F)V

    .line 70
    :cond_3
    return-void
.end method

.method public static attachMiddle(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 21
    if-nez p1, :cond_0

    return-void

    .line 22
    :cond_0
    sget-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineLayers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1, p0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    if-nez p2, :cond_1

    return-void

    .line 24
    :cond_1
    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Landroid/view/View;->setVisibility(I)V

    .line 25
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {p2, p0}, Landroid/view/View;->setAlpha(F)V

    .line 26
    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Landroid/view/View;->setEnabled(Z)V

    .line 27
    invoke-virtual {p2, p0}, Landroid/view/View;->setClickable(Z)V

    .line 28
    new-instance p0, Lapp/patches/ui/OfflinePlayerBridge$1;

    invoke-direct {p0, p1}, Lapp/patches/ui/OfflinePlayerBridge$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    invoke-static {p2}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    .line 35
    return-void
.end method

.method public static disableTab(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 141
    if-eqz p0, :cond_0

    .line 142
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 143
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 144
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 145
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    const v0, 0x3ee66666    # 0.45f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 148
    :cond_0
    if-eqz p1, :cond_1

    .line 149
    const p0, -0x858179

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    :cond_1
    return-void
.end method

.method private static enableControl(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 73
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 74
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 75
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 76
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 77
    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    invoke-static {p0}, Lapp/patches/ui/JioPlayerSettingsHelper;->attachPressFeedbackView(Landroid/view/View;)V

    .line 79
    return-void
.end method

.method private static findByIdName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 184
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 186
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 187
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, p1, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 188
    if-eqz p1, :cond_1

    .line 189
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    if-eqz p0, :cond_1

    return-object p0

    .line 193
    :cond_1
    goto :goto_0

    .line 192
    :catchall_0
    move-exception p0

    .line 194
    :goto_0
    return-object v0

    .line 184
    :cond_2
    :goto_1
    return-object v0
.end method

.method private static formatSpeedShort(F)Ljava/lang/String;
    .locals 2

    .line 130
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ca3d70a    # 0.02f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const-string p0, "1x"

    return-object p0

    .line 131
    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    const-string p0, "0.5x"

    return-object p0

    .line 132
    :cond_1
    const/high16 v0, 0x3f400000    # 0.75f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    const-string p0, "0.75x"

    return-object p0

    .line 133
    :cond_2
    const/high16 v0, 0x3fa00000    # 1.25f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    const-string p0, "1.25x"

    return-object p0

    .line 134
    :cond_3
    const/high16 v0, 0x3fc00000    # 1.5f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4

    const-string p0, "1.5x"

    return-object p0

    .line 135
    :cond_4
    const/high16 v0, 0x3fe00000    # 1.75f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_5

    const-string p0, "1.75x"

    return-object p0

    .line 136
    :cond_5
    const/high16 v0, 0x40000000    # 2.0f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_6

    const-string p0, "2x"

    return-object p0

    .line 137
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 198
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 199
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 200
    :goto_0
    if-eqz v1, :cond_1

    .line 202
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 203
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 204
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 207
    :catchall_0
    move-exception p0

    .line 208
    return-object v0

    .line 205
    :catch_0
    move-exception v2

    .line 206
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    .line 209
    goto :goto_0

    .line 211
    :cond_1
    return-object v0

    .line 198
    :cond_2
    :goto_1
    return-object v0
.end method

.method public static getSpeed(Landroid/view/View;)F
    .locals 2

    .line 94
    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p0, :cond_0

    return v0

    .line 95
    :cond_0
    sget-object v1, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineSpeeds:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    .line 96
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :cond_1
    return v0
.end method

.method public static isOffline(Landroid/view/View;)Z
    .locals 1

    .line 82
    if-eqz p0, :cond_0

    sget-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineLayers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static resolvePortraitTopOffset(Landroid/view/View;)I
    .locals 2

    .line 175
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 176
    :cond_0
    const-string v1, "guideline"

    invoke-static {p0, v1}, Lapp/patches/ui/OfflinePlayerBridge;->findByIdName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 177
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v1

    if-lez v1, :cond_1

    .line 178
    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result p0

    return p0

    .line 180
    :cond_1
    return v0
.end method

.method public static resolveSubCtrl(Landroid/view/View;)Ljava/lang/Object;
    .locals 2

    .line 86
    sget-object v0, Lapp/patches/ui/OfflinePlayerBridge;->sOfflineLayers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 87
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 88
    :cond_0
    const-string v1, "b0"

    invoke-static {p0, v1}, Lapp/patches/ui/OfflinePlayerBridge;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 89
    if-nez p0, :cond_1

    return-object v0

    .line 90
    :cond_1
    const-string v0, "N"

    invoke-static {p0, v0}, Lapp/patches/ui/OfflinePlayerBridge;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static updateSpeedLabel(Landroid/view/View;F)V
    .locals 2

    .line 117
    if-nez p0, :cond_0

    return-void

    .line 118
    :cond_0
    const-string v0, "tvPlaySpeed"

    invoke-static {p0, v0}, Lapp/patches/ui/OfflinePlayerBridge;->findByIdName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 119
    if-nez v0, :cond_1

    .line 120
    const-string v0, "tv_play_speed"

    invoke-static {p0, v0}, Lapp/patches/ui/OfflinePlayerBridge;->findByIdName(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 122
    :cond_1
    instance-of p0, v0, Landroid/widget/TextView;

    if-eqz p0, :cond_2

    .line 123
    check-cast v0, Landroid/widget/TextView;

    .line 124
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 125
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Speed  "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lapp/patches/ui/OfflinePlayerBridge;->formatSpeedShort(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    :cond_2
    return-void
.end method
