.class public final Lapp/patches/ui/HomeSkeletonHelper;
.super Ljava/lang/Object;
.source "HomeSkeletonHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;
    }
.end annotation


# static fields
.field private static final EASE_OUT:Landroid/view/animation/Interpolator;

.field private static final REVEAL_DURATION_MS:J = 0xdcL

.field private static final TAG_ALL_EP_ROOT:Ljava/lang/String; = "miku_all_ep_skeleton"

.field private static final TAG_BLOCK_PREFIX:Ljava/lang/String; = "miku_skel_block|"

.field private static final TAG_CHIP_PREFIX:Ljava/lang/String; = "miku_skel_chip|"

.field private static final TAG_CONTENT_WRAPPER:Ljava/lang/String; = "miku_home_skeleton_content"

.field private static final TAG_DETAIL_ROOT:Ljava/lang/String; = "miku_detail_skeleton_root"

.field private static final TAG_EPISODE_PREFIX:Ljava/lang/String; = "miku_skel_episode|"

.field private static final TAG_EPISODE_ROOT:Ljava/lang/String; = "miku_episode_skeleton"

.field private static final TAG_HERO_FADE:Ljava/lang/String; = "miku_skel_hero_fade"

.field private static final TAG_HERO_TOP_SCRIM:Ljava/lang/String; = "miku_skel_hero_top"

.field private static final TAG_HOME_ROOT:Ljava/lang/String; = "miku_home_skeleton_root"

.field private static final TAG_SHIMMER:Ljava/lang/String; = "miku_home_skeleton_shimmer"

.field private static final TAG_SURFACE_PREFIX:Ljava/lang/String; = "miku_skel_surface|"

.field private static final TAG_TOP_BLOCK_PREFIX:Ljava/lang/String; = "miku_skel_topblock|"

.field private static sFadeTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

.field private static sGrayLogoPaint:Landroid/graphics/Paint;

.field private static sGson:Lcom/google/gson/Gson;

.field private static sMikuLogoBitmap:Landroid/graphics/Bitmap;

.field private static sMikuLogoSearched:Z

.field private static sNoAnimTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

.field private static final sPendingBgRefreshTabs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sRevealedDetailFragments:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sRevealedHomeTabs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetEASE_OUT()Landroid/view/animation/Interpolator;
    .locals 1

    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->EASE_OUT:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smdp(Landroid/content/Context;F)I
    .locals 0

    invoke-static {p0, p1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetGrayLogoPaint()Landroid/graphics/Paint;
    .locals 1

    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->getGrayLogoPaint()Landroid/graphics/Paint;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetMikuLogoBitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->getMikuLogoBitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 79
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lapp/patches/ui/HomeSkeletonHelper;->EASE_OUT:Landroid/view/animation/Interpolator;

    .line 81
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedHomeTabs:Ljava/util/Set;

    .line 82
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sPendingBgRefreshTabs:Ljava/util/Set;

    .line 83
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedDetailFragments:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    return-void
.end method

.method private static addCategoryChipsSection(Landroid/content/Context;Landroid/widget/LinearLayout;I)V
    .locals 6

    .line 1212
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1213
    const-string v1, "miku_skel_block|4"

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1214
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1215
    int-to-float p2, p2

    invoke-static {p0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p2

    iput p2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1216
    const/high16 p2, 0x41400000    # 12.0f

    invoke-static {p0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1217
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1219
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1220
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1221
    invoke-static {p0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, v2, v1, p2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1222
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1224
    const/16 p2, 0x66

    const/16 v2, 0x52

    const/16 v3, 0x40

    const/16 v4, 0x5c

    const/16 v5, 0x4c

    filled-new-array {v3, v4, v5, p2, v2}, [I

    move-result-object p2

    .line 1225
    nop

    :goto_0
    const/high16 v2, 0x42100000    # 36.0f

    const/4 v3, 0x5

    if-ge v1, v3, :cond_0

    aget v3, p2, v1

    .line 1226
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1227
    const-string v5, "miku_skel_surface|18"

    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1228
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v3, v3

    invoke-static {p0, v3}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v5, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1229
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1230
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1225
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1233
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1234
    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1235
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1236
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1237
    return-void
.end method

.method private static addHeroBannerAndWatchCard(Landroid/content/Context;Landroid/widget/LinearLayout;II)V
    .locals 7

    .line 1114
    const/high16 v0, 0x42300000    # 44.0f

    invoke-static {p0, v0}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    add-int/2addr v0, p3

    int-to-float v1, p2

    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41800000    # 16.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    .line 1116
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1117
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1118
    const-string v3, "miku_skel_block|0"

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1119
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1122
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1123
    const-string v3, "miku_skel_hero_top"

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1124
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 1125
    const/high16 v5, 0x42600000    # 56.0f

    invoke-static {p0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr p3, v5

    const/16 v5, 0x30

    invoke-direct {v3, v4, p3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1124
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1127
    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1128
    const-string v2, "miku_skel_hero_fade"

    invoke-virtual {p3, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1129
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1130
    const/high16 v3, 0x42b80000    # 92.0f

    invoke-static {p0, v3}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const/16 v5, 0x50

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1129
    invoke-virtual {v1, p3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1132
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1134
    invoke-virtual {p1, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1137
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1138
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1139
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1140
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1141
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p3, v2, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1143
    const/high16 v2, 0x42940000    # 74.0f

    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 1144
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 1145
    const/high16 v5, 0x43480000    # 200.0f

    invoke-static {p0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr p2, v1

    sub-int/2addr p2, v2

    sub-int/2addr p2, v3

    invoke-static {v5, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1146
    const/high16 v1, 0x42880000    # 68.0f

    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1148
    const/4 v5, 0x1

    invoke-static {p0, p2, v1, v5}, Lapp/patches/ui/HomeSkeletonHelper;->createWatchCardSkeleton(Landroid/content/Context;IIZ)Landroid/view/View;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1151
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1152
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1153
    invoke-static {p0, v2, v1, v0}, Lapp/patches/ui/HomeSkeletonHelper;->createWatchCardSkeleton(Landroid/content/Context;IIZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p3, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1155
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1157
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    neg-int p0, p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1158
    invoke-virtual {p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1159
    return-void
.end method

.method private static addPosterRowSection(Landroid/content/Context;Landroid/widget/LinearLayout;IZIIII)V
    .locals 16

    .line 1249
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p5

    move/from16 v3, p6

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1250
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v4, v6, v8, v7, v8}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1252
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1253
    const-string v7, "miku_skel_block|4"

    invoke-virtual {v6, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1254
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    move/from16 v10, p4

    int-to-float v10, v10

    .line 1255
    invoke-static {v0, v10}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41800000    # 16.0f

    invoke-static {v0, v11}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    const v12, 0x800013

    invoke-direct {v9, v10, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1254
    invoke-virtual {v4, v6, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1257
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1258
    invoke-virtual {v6, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1259
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 1260
    const/high16 v10, 0x42100000    # 36.0f

    invoke-static {v0, v10}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    const v12, 0x800015

    invoke-direct {v9, v10, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1259
    invoke-virtual {v4, v6, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1262
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1264
    move/from16 v9, p2

    int-to-float v9, v9

    invoke-static {v0, v9}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1265
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1267
    const/high16 v4, 0x41000000    # 8.0f

    if-eqz p3, :cond_1

    .line 1268
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1269
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1270
    invoke-static {v0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v6, v9, v8, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1271
    const/16 v9, 0x58

    const/16 v11, 0x46

    const/16 v12, 0x3e

    const/16 v13, 0x50

    const/16 v14, 0x48

    filled-new-array {v12, v13, v14, v9, v11}, [I

    move-result-object v9

    .line 1272
    move v11, v8

    :goto_0
    const/high16 v12, 0x41e00000    # 28.0f

    const/4 v13, 0x5

    if-ge v11, v13, :cond_0

    aget v13, v9, v11

    .line 1273
    new-instance v14, Landroid/view/View;

    invoke-direct {v14, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1274
    const-string v15, "miku_skel_surface|14"

    invoke-virtual {v14, v15}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1275
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v13, v13

    invoke-static {v0, v13}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v12}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v15, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1276
    invoke-static {v0, v4}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1277
    invoke-virtual {v6, v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1272
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 1279
    :cond_0
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1280
    invoke-static {v0, v12}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1281
    invoke-static {v0, v4}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1282
    invoke-virtual {v1, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1285
    :cond_1
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1286
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1287
    invoke-static {v0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v6, v9, v8, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1288
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1290
    add-int v5, v3, p7

    .line 1291
    nop

    :goto_1
    const/4 v9, 0x4

    const/high16 v11, 0x41200000    # 10.0f

    if-ge v8, v9, :cond_2

    .line 1292
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1293
    const-string v12, "miku_skel_surface|12"

    invoke-virtual {v9, v12}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 1295
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1296
    const-string v13, "miku_skel_topblock|12"

    invoke-virtual {v12, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1297
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v14, 0x30

    invoke-direct {v13, v2, v3, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1300
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1301
    invoke-virtual {v12, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1302
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float v14, v2

    const v15, 0x3f3851ec    # 0.72f

    mul-float/2addr v14, v15

    .line 1303
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v0, v11}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    const v15, 0x800053

    invoke-direct {v13, v14, v11, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1304
    invoke-static {v0, v4}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v13, v11}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 1305
    const/high16 v11, 0x41100000    # 9.0f

    invoke-static {v0, v11}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v13, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1306
    invoke-virtual {v9, v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1308
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1309
    invoke-static {v0, v4}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1310
    invoke-virtual {v6, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1291
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1313
    :cond_2
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1315
    invoke-static {v0, v11}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1316
    invoke-virtual {v1, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1317
    return-void
.end method

.method public static applyIncrementalSubTabUpdate(Lcom/transsion/home/adapter/suboperate/SubTabAdapter;Ljava/util/List;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsion/home/adapter/suboperate/SubTabAdapter;",
            "Ljava/util/List<",
            "Lcom/transsion/home/bean/OperateItem;",
            ">;)Z"
        }
    .end annotation

    .line 474
    const/4 v0, 0x0

    if-eqz p0, :cond_f

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 477
    :cond_0
    invoke-virtual {p0}, Lcom/transsion/home/adapter/suboperate/SubTabAdapter;->getData()Ljava/util/List;

    move-result-object v1

    .line 478
    if-eqz v1, :cond_e

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_4

    .line 481
    :cond_1
    sget-object v2, Lapp/patches/ui/HomeSkeletonHelper;->sGson:Lcom/google/gson/Gson;

    if-nez v2, :cond_2

    .line 482
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    sput-object v2, Lapp/patches/ui/HomeSkeletonHelper;->sGson:Lcom/google/gson/Gson;

    .line 485
    :cond_2
    :try_start_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_3

    .line 486
    return v0

    .line 488
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    .line 489
    new-array v3, v2, [Z

    .line 490
    nop

    .line 491
    move v4, v0

    move v5, v4

    :goto_0
    const/4 v6, 0x1

    if-ge v4, v2, :cond_a

    .line 492
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/home/bean/OperateItem;

    .line 493
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/home/bean/OperateItem;

    .line 494
    if-eqz v7, :cond_9

    if-nez v8, :cond_4

    goto :goto_2

    .line 497
    :cond_4
    invoke-virtual {v7}, Lcom/transsion/home/bean/OperateItem;->getType()Ljava/lang/String;

    move-result-object v9

    .line 498
    invoke-virtual {v8}, Lcom/transsion/home/bean/OperateItem;->getType()Ljava/lang/String;

    move-result-object v10

    .line 499
    if-nez v9, :cond_5

    if-eqz v10, :cond_6

    goto :goto_1

    :cond_5
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    .line 500
    :goto_1
    return v0

    .line 502
    :cond_6
    invoke-virtual {v7, v8}, Lcom/transsion/home/bean/OperateItem;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_miku_diff_json

    goto :cond_8

    :cond_miku_diff_json
    sget-object v9, Lapp/patches/ui/HomeSkeletonHelper;->sGson:Lcom/google/gson/Gson;

    invoke-virtual {v9, v7}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 503
    sget-object v9, Lapp/patches/ui/HomeSkeletonHelper;->sGson:Lcom/google/gson/Gson;

    invoke-virtual {v9, v8}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 504
    if-eqz v7, :cond_7

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    .line 505
    :cond_7
    aput-boolean v6, v3, v4

    .line 506
    add-int/lit8 v5, v5, 0x1

    .line 491
    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 495
    :cond_9
    :goto_2
    return v0

    .line 509
    :cond_a
    if-nez v5, :cond_b

    .line 510
    return v6

    .line 512
    :cond_b
    move v4, v0

    :goto_3
    if-ge v4, v2, :cond_d

    .line 513
    aget-boolean v5, v3, v4

    if-eqz v5, :cond_c

    .line 514
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/transsion/home/bean/OperateItem;

    invoke-interface {v1, v4, v5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 515
    invoke-virtual {p0, v4}, Lcom/transsion/home/adapter/suboperate/SubTabAdapter;->notifyItemChanged(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 512
    :cond_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 518
    :cond_d
    return v6

    .line 519
    :catchall_0
    move-exception p0

    .line 520
    return v0

    .line 479
    :cond_e
    :goto_4
    return v0

    .line 475
    :cond_f
    :goto_5
    return v0
.end method

.method private static applyThemeRecursive(Landroid/view/View;Landroid/content/Context;IIII)V
    .locals 9

    .line 901
    if-nez p0, :cond_0

    .line 902
    return-void

    .line 904
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 905
    instance-of v1, v0, Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    .line 906
    check-cast v0, Ljava/lang/String;

    .line 907
    const-string v1, "miku_skel_hero_fade"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v3, 0xffffff

    if-eqz v1, :cond_1

    .line 908
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    and-int/2addr v3, p2

    const/high16 v4, -0x5a000000

    or-int/2addr v3, v4

    filled-new-array {v2, v3, p2}, [I

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 912
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 913
    goto/16 :goto_1

    :cond_1
    const-string v1, "miku_skel_hero_top"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 914
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    and-int/2addr v3, p2

    const/high16 v4, -0x80000000

    or-int/2addr v3, v4

    filled-new-array {v3, v2}, [I

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 918
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 919
    goto/16 :goto_1

    :cond_2
    const-string v1, "miku_skel_block|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 920
    invoke-static {v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->parseFloatSuffix(Ljava/lang/String;Ljava/lang/String;)F

    move-result v0

    .line 921
    invoke-static {p1, p4, v0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->makeRoundedBox(Landroid/content/Context;IFI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 922
    goto :goto_1

    :cond_3
    const-string v1, "miku_skel_topblock|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 923
    invoke-static {v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->parseFloatSuffix(Ljava/lang/String;Ljava/lang/String;)F

    move-result v0

    .line 924
    invoke-static {p1, p4, v0}, Lapp/patches/ui/HomeSkeletonHelper;->makeTopRoundedBox(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 925
    goto :goto_1

    :cond_4
    const-string v1, "miku_skel_surface|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 926
    invoke-static {v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->parseFloatSuffix(Ljava/lang/String;Ljava/lang/String;)F

    move-result v0

    .line 927
    invoke-static {p1, p3, v0, p5}, Lapp/patches/ui/HomeSkeletonHelper;->makeRoundedBox(Landroid/content/Context;IFI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 928
    goto :goto_1

    :cond_5
    const-string v1, "miku_skel_chip|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 929
    invoke-static {v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->parseFloatSuffix(Ljava/lang/String;Ljava/lang/String;)F

    move-result v0

    .line 930
    invoke-static {p1, p4, v0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->makeRoundedBox(Landroid/content/Context;IFI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 931
    goto :goto_1

    :cond_6
    const-string v1, "miku_skel_episode|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 932
    invoke-static {v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->parseFloatSuffix(Ljava/lang/String;Ljava/lang/String;)F

    move-result v0

    .line 933
    invoke-static {p1, p4, v0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->makeRoundedBox(Landroid/content/Context;IFI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 934
    :cond_7
    const-string v1, "miku_episode_skeleton"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    instance-of v0, p0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    if-eqz v0, :cond_8

    .line 935
    invoke-virtual {p0, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 936
    move-object v0, p0

    check-cast v0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->configureShimmerLinear(Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;)V

    goto :goto_1

    .line 934
    :cond_8
    :goto_0
    nop

    .line 939
    :cond_9
    :goto_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_a

    .line 940
    check-cast p0, Landroid/view/ViewGroup;

    .line 941
    nop

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_a

    .line 942
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    move-object v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    invoke-static/range {v3 .. v8}, Lapp/patches/ui/HomeSkeletonHelper;->applyThemeRecursive(Landroid/view/View;Landroid/content/Context;IIII)V

    .line 941
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 945
    :cond_a
    return-void
.end method

.method public static applyThemedImageOptions(Lcom/bumptech/glide/request/RequestOptions;Landroid/content/Context;Landroid/widget/ImageView;II)Lcom/bumptech/glide/request/RequestOptions;
    .locals 2

    .line 327
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 328
    return-object v0

    .line 330
    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v0

    .line 331
    :goto_0
    if-nez p1, :cond_3

    .line 332
    return-object p0

    .line 335
    :cond_3
    const/4 p2, 0x1

    if-nez p3, :cond_4

    move v0, p2

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    .line 336
    :goto_1
    if-nez v0, :cond_6

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 337
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p3

    .line 338
    const-string v1, "image_default"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "cl37"

    .line 339
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "short_tv_cl37"

    .line 340
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ic_img_placeholder"

    .line 341
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ic_default_cover"

    .line 342
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ic_default_video"

    .line 343
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "home_ic_default_res"

    .line 344
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "short_tv_ic_default_video"

    .line 345
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "placeholder"

    .line 346
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "skeleton"

    .line 347
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "image_skeleton"

    .line 348
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    .line 349
    :cond_5
    goto :goto_2

    .line 356
    :catchall_0
    move-exception p1

    goto :goto_3

    .line 352
    :cond_6
    move p2, v0

    :goto_2
    if-eqz p2, :cond_7

    .line 353
    new-instance p2, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;

    invoke-direct {p2, p1, p4}, Lapp/patches/ui/HomeSkeletonHelper$MikuGrayscalePlaceholderDrawable;-><init>(Landroid/content/Context;I)V

    .line 354
    invoke-virtual {p0, p2}, Lcom/bumptech/glide/request/RequestOptions;->placeholder(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/request/RequestOptions;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p0, p1

    .line 357
    :cond_7
    nop

    .line 358
    :goto_3
    :try_start_ds
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->AT_MOST:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/BaseRequestOptions;->downsample(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/request/RequestOptions;

    if-eqz v0, :cond_ds_done

    move-object p0, v0
    :try_end_ds
    .catchall {:try_start_ds .. :try_end_ds} :catchall_ds

    :catchall_ds
    :cond_ds_done
    return-object p0
.end method

.method public static areHomeTabsEquivalent(Lcom/transsion/home/bean/AppTab;Lcom/transsion/home/bean/AppTab;)Z
    .locals 8

    .line 1320
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 1321
    return v0

    .line 1323
    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_10

    if-nez p1, :cond_1

    goto/16 :goto_8

    .line 1326
    :cond_1
    invoke-virtual {p0}, Lcom/transsion/home/bean/AppTab;->getHomeTabs()Ljava/util/List;

    move-result-object p0

    .line 1327
    invoke-virtual {p1}, Lcom/transsion/home/bean/AppTab;->getHomeTabs()Ljava/util/List;

    move-result-object p1

    .line 1328
    if-eqz p0, :cond_f

    if-nez p1, :cond_2

    goto/16 :goto_7

    .line 1331
    :cond_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    .line 1332
    if-eqz v2, :cond_e

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_3

    goto :goto_6

    .line 1335
    :cond_3
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_d

    .line 1336
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/home/bean/HomeTabItem;

    .line 1337
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/transsion/home/bean/HomeTabItem;

    .line 1338
    if-ne v4, v5, :cond_4

    .line 1339
    goto :goto_4

    .line 1341
    :cond_4
    if-eqz v4, :cond_c

    if-nez v5, :cond_5

    goto :goto_5

    .line 1344
    :cond_5
    invoke-virtual {v4}, Lcom/transsion/home/bean/HomeTabItem;->getTabId()Ljava/lang/Integer;

    move-result-object v6

    .line 1345
    invoke-virtual {v5}, Lcom/transsion/home/bean/HomeTabItem;->getTabId()Ljava/lang/Integer;

    move-result-object v7

    .line 1346
    if-nez v6, :cond_6

    if-eqz v7, :cond_7

    goto :goto_1

    :cond_6
    invoke-virtual {v6, v7}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 1347
    :goto_1
    return v1

    .line 1349
    :cond_7
    invoke-virtual {v4}, Lcom/transsion/home/bean/HomeTabItem;->getName()Ljava/lang/String;

    move-result-object v6

    .line 1350
    invoke-virtual {v5}, Lcom/transsion/home/bean/HomeTabItem;->getName()Ljava/lang/String;

    move-result-object v7

    .line 1351
    if-nez v6, :cond_8

    if-eqz v7, :cond_9

    goto :goto_2

    :cond_8
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    .line 1352
    :goto_2
    return v1

    .line 1354
    :cond_9
    invoke-virtual {v4}, Lcom/transsion/home/bean/HomeTabItem;->getTabCode()Ljava/lang/String;

    move-result-object v4

    .line 1355
    invoke-virtual {v5}, Lcom/transsion/home/bean/HomeTabItem;->getTabCode()Ljava/lang/String;

    move-result-object v5

    .line 1356
    if-nez v4, :cond_a

    if-eqz v5, :cond_b

    goto :goto_3

    :cond_a
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 1357
    :goto_3
    return v1

    .line 1335
    :cond_b
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1342
    :cond_c
    :goto_5
    return v1

    .line 1360
    :cond_d
    return v0

    .line 1333
    :cond_e
    :goto_6
    return v1

    .line 1329
    :cond_f
    :goto_7
    return v1

    .line 1324
    :cond_10
    :goto_8
    return v1
.end method

.method private static buildUnifiedShimmer()Lcom/transsion/baseui/widget/shimmer/a;
    .locals 3

    .line 379
    :try_start_0
    const-string v0, "com.transsion.baseui.widget.shimmer.a$a"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 380
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    .line 381
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 382
    invoke-virtual {v0, v1}, Lcom/transsion/baseui/widget/shimmer/a$b;->e(Z)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 383
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/transsion/baseui/widget/shimmer/a$b;->f(F)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 384
    const v1, 0x3f051eb8    # 0.52f

    invoke-virtual {v0, v1}, Lcom/transsion/baseui/widget/shimmer/a$b;->n(F)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 385
    const-wide/16 v1, 0x3b6

    invoke-virtual {v0, v1, v2}, Lcom/transsion/baseui/widget/shimmer/a$b;->j(J)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 386
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Lcom/transsion/baseui/widget/shimmer/a$b;->q(J)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 387
    const v1, 0x3ec28f5c    # 0.38f

    invoke-virtual {v0, v1}, Lcom/transsion/baseui/widget/shimmer/a$b;->u(F)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 388
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/transsion/baseui/widget/shimmer/a$b;->t(F)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 389
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/transsion/baseui/widget/shimmer/a$b;->p(I)Lcom/transsion/baseui/widget/shimmer/a$b;

    .line 390
    invoke-virtual {v0}, Lcom/transsion/baseui/widget/shimmer/a$b;->a()Lcom/transsion/baseui/widget/shimmer/a;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 391
    :catchall_0
    move-exception v0

    .line 392
    const/4 v0, 0x0

    return-object v0
.end method

.method public static configureShimmer(Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;)V
    .locals 1

    .line 397
    if-nez p0, :cond_0

    .line 398
    return-void

    .line 400
    :cond_0
    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->buildUnifiedShimmer()Lcom/transsion/baseui/widget/shimmer/a;

    move-result-object v0

    .line 401
    if-eqz v0, :cond_1

    .line 402
    invoke-virtual {p0, v0}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->setShimmer(Lcom/transsion/baseui/widget/shimmer/a;)Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    .line 404
    :cond_1
    return-void
.end method

.method public static configureShimmerLinear(Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;)V
    .locals 1

    .line 407
    if-nez p0, :cond_0

    .line 408
    return-void

    .line 410
    :cond_0
    invoke-static {}, Lapp/patches/ui/HomeSkeletonHelper;->buildUnifiedShimmer()Lcom/transsion/baseui/widget/shimmer/a;

    move-result-object v0

    .line 411
    if-eqz v0, :cond_1

    .line 412
    invoke-virtual {p0, v0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->setShimmer(Lcom/transsion/baseui/widget/shimmer/a;)Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    .line 414
    :cond_1
    invoke-virtual {p0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 415
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->showShimmer(Z)V

    .line 416
    invoke-virtual {p0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->startShimmer()V

    goto :goto_0

    .line 418
    :cond_2
    invoke-virtual {p0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->stopShimmer()V

    .line 420
    :goto_0
    return-void
.end method

.method public static consumeBgRefresh(I)Z
    .locals 1

    .line 463
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sPendingBgRefreshTabs:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static createWatchCardSkeleton(Landroid/content/Context;IIZ)Landroid/view/View;
    .locals 9

    .line 1162
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1163
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1165
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1166
    const-string v0, "miku_skel_surface|14"

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1167
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1168
    const/high16 v1, 0x42600000    # 56.0f

    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    const/16 v3, 0x50

    const/4 v4, -0x1

    invoke-direct {v0, v4, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1169
    invoke-virtual {p1, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1171
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1172
    const-string v0, "miku_skel_block|8"

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1173
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1174
    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, 0x800053

    invoke-direct {v0, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1175
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 1176
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1177
    invoke-virtual {p1, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1179
    if-eqz p3, :cond_0

    .line 1180
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1181
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1182
    const/16 p3, 0x10

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1184
    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1185
    const-string v0, "miku_skel_block|4"

    invoke-virtual {p3, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1186
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42ec0000    # 118.0f

    invoke-static {p0, v6}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41500000    # 13.0f

    invoke-static {p0, v7}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1188
    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1189
    invoke-virtual {p3, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1190
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42ac0000    # 86.0f

    invoke-static {p0, v5}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {p0, v6}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1191
    invoke-static {p0, v3}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1192
    invoke-virtual {p2, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1194
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 1195
    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v3, -0x2

    invoke-direct {p3, v3, v0, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1196
    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 1197
    invoke-virtual {p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1199
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1200
    const-string p3, "miku_skel_chip|15"

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1201
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 1202
    const/high16 v0, 0x428c0000    # 70.0f

    invoke-static {p0, v0}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-static {p0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v1

    const v3, 0x800055

    invoke-direct {p3, v0, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1203
    invoke-static {p0, v2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 1204
    invoke-static {p0, v7}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1205
    invoke-virtual {p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1208
    :cond_0
    return-object p1
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 1

    .line 117
    nop

    .line 118
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    .line 121
    :cond_0
    const/high16 p0, 0x40400000    # 3.0f

    :goto_0
    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static ensureHomeSkeleton(Landroidx/fragment/app/Fragment;Landroid/view/ViewGroup;I)V
    .locals 12

    .line 1029
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1030
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/filter/HomeTabFilter;->isKidsTabId(Ljava/lang/Integer;)Z

    move-result v2

    .line 1031
    const-string v0, "miku_home_skeleton_root"

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 1032
    if-eqz v3, :cond_0

    .line 1033
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V

    .line 1034
    return-void

    .line 1038
    :cond_0
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 1039
    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1040
    if-eqz v5, :cond_1

    .line 1041
    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1038
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1045
    :cond_2
    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveCanvasColor(Landroid/content/Context;)I

    move-result v4

    .line 1046
    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 1048
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1049
    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 1050
    invoke-virtual {v9, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1051
    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1052
    invoke-virtual {v9, v3}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 1054
    new-instance v10, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    invoke-direct {v10, v1}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;-><init>(Landroid/content/Context;)V

    .line 1055
    const-string v4, "miku_home_skeleton_shimmer"

    invoke-virtual {v10, v4}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->setTag(Ljava/lang/Object;)V

    .line 1056
    invoke-virtual {v10, v3}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->setClipChildren(Z)V

    .line 1057
    invoke-virtual {v10, v3}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->setClipToPadding(Z)V

    .line 1058
    invoke-static {v10}, Lapp/patches/ui/HomeSkeletonHelper;->configureShimmer(Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;)V

    .line 1060
    move v4, v2

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1061
    const-string v5, "miku_home_skeleton_content"

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1062
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1063
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1064
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1066
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 1067
    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1068
    iget v6, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1069
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 1070
    iget v7, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v8, 0x0

    cmpl-float v7, v7, v8

    if-lez v7, :cond_3

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_1

    :cond_3
    const/high16 v0, 0x40400000    # 3.0f

    .line 1071
    :goto_1
    int-to-float v6, v6

    div-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 1072
    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v7

    .line 1075
    nop

    .line 1077
    :try_start_0
    invoke-static {v1}, Lcom/transsion/baseui/util/b;->a(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1079
    goto :goto_2

    .line 1078
    :catchall_0
    move-exception v0

    move v0, v3

    .line 1080
    :goto_2
    if-eqz v0, :cond_4

    const/4 v0, 0x4

    goto :goto_3

    :cond_4
    const/4 v0, 0x3

    .line 1081
    :goto_3
    add-int/lit8 v6, v6, -0xc

    mul-int/lit8 v8, v0, 0x8

    sub-int/2addr v6, v8

    add-int/lit8 v6, v6, -0x18

    int-to-float v6, v6

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float/2addr v6, v8

    int-to-float v0, v0

    div-float/2addr v6, v0

    .line 1082
    invoke-static {v1, v6}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 1083
    int-to-float v0, v6

    const v8, 0x3fb1eb85    # 1.39f

    mul-float/2addr v0, v8

    float-to-int v0, v0

    .line 1084
    const/high16 v8, 0x41d80000    # 27.0f

    invoke-static {v1, v8}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 1086
    const/high16 v11, 0x42900000    # 72.0f

    if-eqz v4, :cond_5

    .line 1088
    const/high16 p0, 0x42a40000    # 82.0f

    invoke-static {v1, p0}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    add-int/2addr v7, p0

    invoke-static {v1, v11}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v2, v3, v7, v3, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1089
    invoke-static {v1, v2, v3}, Lapp/patches/ui/HomeSkeletonHelper;->addCategoryChipsSection(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    .line 1090
    const/4 v4, 0x0

    const/16 v5, 0x9c

    const/16 v3, 0x12

    move v7, v0

    invoke-static/range {v1 .. v8}, Lapp/patches/ui/HomeSkeletonHelper;->addPosterRowSection(Landroid/content/Context;Landroid/widget/LinearLayout;IZIIII)V

    .line 1091
    const/16 v5, 0x86

    invoke-static/range {v1 .. v8}, Lapp/patches/ui/HomeSkeletonHelper;->addPosterRowSection(Landroid/content/Context;Landroid/widget/LinearLayout;IZIIII)V

    .line 1092
    const/16 v5, 0xa4

    invoke-static/range {v1 .. v8}, Lapp/patches/ui/HomeSkeletonHelper;->addPosterRowSection(Landroid/content/Context;Landroid/widget/LinearLayout;IZIIII)V

    goto :goto_4

    .line 1094
    :cond_5
    move v4, v7

    move v7, v0

    invoke-static {p0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->hasTrendingSubFilters(Landroidx/fragment/app/Fragment;I)Z

    move-result p0

    .line 1095
    invoke-static {v1, v11}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v2, v3, v3, v3, p2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1096
    invoke-static {v1, v2, v5, v4}, Lapp/patches/ui/HomeSkeletonHelper;->addHeroBannerAndWatchCard(Landroid/content/Context;Landroid/widget/LinearLayout;II)V

    .line 1097
    const/16 p2, 0xe

    invoke-static {v1, v2, p2}, Lapp/patches/ui/HomeSkeletonHelper;->addCategoryChipsSection(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    .line 1098
    const/16 v3, 0x12

    const/16 v5, 0x76

    move v4, p0

    invoke-static/range {v1 .. v8}, Lapp/patches/ui/HomeSkeletonHelper;->addPosterRowSection(Landroid/content/Context;Landroid/widget/LinearLayout;IZIIII)V

    .line 1099
    const/4 v4, 0x0

    const/16 v5, 0x8a

    invoke-static/range {v1 .. v8}, Lapp/patches/ui/HomeSkeletonHelper;->addPosterRowSection(Landroid/content/Context;Landroid/widget/LinearLayout;IZIIII)V

    .line 1102
    :goto_4
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    const/4 v0, -0x1

    invoke-direct {p0, v0, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v2, p0}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1104
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1107
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 1109
    invoke-virtual {p1, v9, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1110
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V

    .line 1111
    return-void
.end method

.method public static getEpisodePillColor(Landroid/content/Context;)I
    .locals 0

    .line 186
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->resolveBlockColor(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method private static getGrayLogoPaint()Landroid/graphics/Paint;
    .locals 3

    .line 228
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sGrayLogoPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 229
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 230
    new-instance v1, Landroid/graphics/ColorMatrix;

    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 231
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 232
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 233
    const/16 v1, 0x58

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 234
    sput-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sGrayLogoPaint:Landroid/graphics/Paint;

    .line 236
    :cond_0
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sGrayLogoPaint:Landroid/graphics/Paint;

    return-object v0
.end method

.method public static getImageTransition(Landroid/content/Context;)Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;
    .locals 1

    .line 362
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 363
    sget-object p0, Lapp/patches/ui/HomeSkeletonHelper;->sFadeTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    if-nez p0, :cond_0

    .line 364
    new-instance p0, Lcom/bumptech/glide/request/transition/DrawableCrossFadeFactory$Builder;

    const/16 v0, 0xdc

    invoke-direct {p0, v0}, Lcom/bumptech/glide/request/transition/DrawableCrossFadeFactory$Builder;-><init>(I)V

    .line 365
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/transition/DrawableCrossFadeFactory$Builder;->setCrossFadeEnabled(Z)Lcom/bumptech/glide/request/transition/DrawableCrossFadeFactory$Builder;

    move-result-object p0

    .line 366
    invoke-virtual {p0}, Lcom/bumptech/glide/request/transition/DrawableCrossFadeFactory$Builder;->build()Lcom/bumptech/glide/request/transition/DrawableCrossFadeFactory;

    move-result-object p0

    .line 367
    invoke-static {p0}, Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;->with(Lcom/bumptech/glide/request/transition/TransitionFactory;)Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    move-result-object p0

    sput-object p0, Lapp/patches/ui/HomeSkeletonHelper;->sFadeTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    .line 369
    :cond_0
    sget-object p0, Lapp/patches/ui/HomeSkeletonHelper;->sFadeTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    return-object p0

    .line 371
    :cond_1
    sget-object p0, Lapp/patches/ui/HomeSkeletonHelper;->sNoAnimTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    if-nez p0, :cond_2

    .line 372
    new-instance p0, Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    invoke-direct {p0}, Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;-><init>()V

    sput-object p0, Lapp/patches/ui/HomeSkeletonHelper;->sNoAnimTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    .line 374
    :cond_2
    sget-object p0, Lapp/patches/ui/HomeSkeletonHelper;->sNoAnimTransition:Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    return-object p0
.end method

.method private static declared-synchronized getMikuLogoBitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 8

    const-class v0, Lapp/patches/ui/HomeSkeletonHelper;

    monitor-enter v0

    .line 202
    :try_start_0
    sget-boolean v1, Lapp/patches/ui/HomeSkeletonHelper;->sMikuLogoSearched:Z

    if-eqz v1, :cond_0

    .line 203
    sget-object p0, Lapp/patches/ui/HomeSkeletonHelper;->sMikuLogoBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    return-object p0

    .line 205
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lapp/patches/ui/HomeSkeletonHelper;->sMikuLogoSearched:Z

    .line 206
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_2

    .line 209
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 210
    const-string v3, "ic_forground_logo"

    const-string v4, "ic_home_mb_logo"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 211
    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x2

    if-ge v4, v5, :cond_3

    aget-object v5, v3, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 213
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const-string v7, "mipmap"

    invoke-virtual {v6, v5, v7, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 214
    if-eqz v5, :cond_2

    .line 215
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-static {v6, v5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 216
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v6

    if-nez v6, :cond_2

    .line 217
    sput-object v5, Lapp/patches/ui/HomeSkeletonHelper;->sMikuLogoBitmap:Landroid/graphics/Bitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 218
    monitor-exit v0

    return-object v5

    .line 222
    :cond_2
    goto :goto_1

    .line 221
    :catchall_0
    move-exception v5

    .line 211
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 224
    :cond_3
    monitor-exit v0

    return-object v1

    .line 207
    :cond_4
    :goto_2
    monitor-exit v0

    return-object v1

    .line 201
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static getPlaceholderColor(Landroid/content/Context;)I
    .locals 0

    .line 198
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->resolveBlockColor(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method private static getStatusBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 125
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 127
    if-lez v0, :cond_0

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 131
    :cond_0
    const/high16 v0, 0x41e00000    # 28.0f

    invoke-static {p0, v0}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static hasAdapterContent(Landroidx/recyclerview/widget/RecyclerView;)Z
    .locals 2

    .line 467
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 470
    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p0

    if-lez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 468
    :cond_2
    :goto_0
    return v0
.end method

.method private static hasTrendingSubFilters(Landroidx/fragment/app/Fragment;I)Z
    .locals 1

    .line 1010
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lcom/miku/filter/HomeTabFilter;->isKidsTabId(Ljava/lang/Integer;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1011
    return v0

    .line 1013
    :cond_0
    instance-of p1, p0, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;

    if-eqz p1, :cond_3

    .line 1015
    :try_start_0
    check-cast p0, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;

    invoke-virtual {p0}, Lcom/transsion/home/fragment/tab/BaseHomeSubFragment;->d0()Ljava/lang/String;

    move-result-object p0

    .line 1016
    if-eqz p0, :cond_2

    .line 1017
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1018
    const-string p1, "anime"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "kid"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    .line 1019
    :cond_1
    return v0

    .line 1023
    :cond_2
    goto :goto_0

    .line 1022
    :catchall_0
    move-exception p0

    .line 1025
    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static hideFilterLoadingView(Landroid/view/View;)V
    .locals 3

    .line 1382
    if-nez p0, :cond_0

    .line 1383
    return-void

    .line 1385
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1386
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    .line 1387
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1388
    return-void

    .line 1390
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1391
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1392
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1393
    return-void

    .line 1395
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1396
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1397
    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lapp/patches/ui/HomeSkeletonHelper;->EASE_OUT:Landroid/view/animation/Interpolator;

    .line 1398
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1399
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lapp/patches/ui/HomeSkeletonHelper$4;

    invoke-direct {v1, p0}, Lapp/patches/ui/HomeSkeletonHelper$4;-><init>(Landroid/view/View;)V

    .line 1400
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1407
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1408
    return-void
.end method

.method public static hideSubTabSkeletonImmediate(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    .line 649
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p0, :cond_0

    .line 650
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 651
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 652
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 653
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 655
    :cond_0
    if-eqz p1, :cond_1

    .line 656
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 657
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    .line 658
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->setTranslationY(F)V

    .line 660
    :cond_1
    return-void
.end method

.method private static isKnownMovieDetail(Landroidx/fragment/app/Fragment;)Z
    .locals 6

    .line 681
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 682
    return v0

    .line 685
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 686
    const/4 v2, 0x2

    const/4 v3, 0x1

    const-string v4, "subject_type"

    if-eqz v1, :cond_3

    :try_start_1
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 687
    invoke-virtual {v1, v4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 688
    if-ne v1, v3, :cond_1

    .line 689
    return v3

    .line 691
    :cond_1
    if-eq v1, v2, :cond_2

    if-le v1, v2, :cond_3

    .line 692
    :cond_2
    return v0

    .line 695
    :cond_3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 696
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 697
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 698
    invoke-virtual {v1, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 699
    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 700
    if-ne v1, v3, :cond_4

    .line 701
    return v3

    .line 703
    :cond_4
    if-ne v1, v2, :cond_5

    .line 704
    return v0

    .line 708
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v1, ".MovieDetailFragment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return p0

    .line 709
    :catchall_0
    move-exception p0

    .line 710
    return v0
.end method

.method private static isOledEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 149
    :try_start_0
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->isEnabled(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 150
    :catchall_0
    move-exception p0

    .line 151
    const/4 p0, 0x0

    return p0
.end method

.method public static isSkeletonTreeRoot(Landroid/view/View;)Z
    .locals 2

    .line 850
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 851
    return v0

    .line 853
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 854
    const-string v1, "miku_home_skeleton_root"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 855
    const-string v1, "miku_detail_skeleton_root"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 856
    const-string v1, "miku_episode_skeleton"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 857
    const-string v1, "miku_all_ep_skeleton"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 854
    :cond_2
    return v0
.end method

.method public static isSubTabRevealed(I)Z
    .locals 1

    .line 451
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedHomeTabs:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static loadCachedSubTabData(I)Lcom/transsion/home/bean/SubOperateData;
    .locals 4

    .line 423
    const/4 v0, 0x0

    if-gtz p0, :cond_0

    .line 424
    return-object v0

    .line 427
    :cond_0
    :try_start_0
    sget-object v1, Lrl/e;->a:Lrl/e;

    invoke-virtual {v1}, Lrl/e;->b()Lcom/tencent/mmkv/MMKV;

    move-result-object v1

    .line 428
    if-nez v1, :cond_1

    .line 429
    return-object v0

    .line 431
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sub_operation_prefix_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, ""

    invoke-virtual {v1, p0, v2}, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 432
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 435
    :cond_2
    const-class v1, Lcom/transsion/home/bean/SubOperateData;

    invoke-static {p0, v1}, Lcom/blankj/utilcode/util/o;->d(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    .line 436
    instance-of v1, p0, Lcom/transsion/home/bean/SubOperateData;

    if-nez v1, :cond_3

    .line 437
    return-object v0

    .line 439
    :cond_3
    check-cast p0, Lcom/transsion/home/bean/SubOperateData;

    .line 440
    invoke-virtual {p0}, Lcom/transsion/home/bean/SubOperateData;->getItems()Ljava/util/List;

    move-result-object v1

    .line 441
    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_4

    goto :goto_0

    .line 444
    :cond_4
    return-object p0

    .line 442
    :cond_5
    :goto_0
    return-object v0

    .line 433
    :cond_6
    :goto_1
    return-object v0

    .line 445
    :catchall_0
    move-exception p0

    .line 446
    return-object v0
.end method

.method private static makeRoundedBox(Landroid/content/Context;IFI)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 956
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 957
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 958
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 959
    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-lez p1, :cond_0

    .line 960
    invoke-static {p0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 962
    :cond_0
    if-eqz p3, :cond_1

    .line 963
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 965
    :cond_1
    return-object v0
.end method

.method private static makeTopRoundedBox(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 969
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 970
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 971
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 972
    invoke-static {p0, p2}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    .line 973
    const/16 p1, 0x8

    new-array p1, p1, [F

    aput p0, p1, v1

    const/4 p2, 0x1

    aput p0, p1, p2

    const/4 p2, 0x2

    aput p0, p1, p2

    const/4 p2, 0x3

    aput p0, p1, p2

    const/4 p0, 0x4

    const/4 p2, 0x0

    aput p2, p1, p0

    const/4 p0, 0x5

    aput p2, p1, p0

    const/4 p0, 0x6

    aput p2, p1, p0

    const/4 p0, 0x7

    aput p2, p1, p0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 974
    return-object v0
.end method

.method public static markNeedsBgRefresh(I)V
    .locals 1

    .line 459
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sPendingBgRefreshTabs:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 460
    return-void
.end method

.method public static markSubTabRevealed(I)V
    .locals 1

    .line 455
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedHomeTabs:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 456
    return-void
.end method

.method public static onDetailFragmentDestroy(Landroidx/fragment/app/Fragment;)V
    .locals 2

    .line 841
    if-eqz p0, :cond_0

    .line 842
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedDetailFragments:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 843
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 844
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 847
    :cond_0
    return-void
.end method

.method public static onSubTabPause(Landroid/view/View;)V
    .locals 0

    .line 675
    if-eqz p0, :cond_0

    .line 676
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 678
    :cond_0
    return-void
.end method

.method public static onSubTabResume(Landroidx/fragment/app/Fragment;Landroid/view/View;I)V
    .locals 0

    .line 663
    if-nez p1, :cond_0

    .line 664
    return-void

    .line 666
    :cond_0
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V

    .line 667
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 668
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->startShimmerInTree(Landroid/view/View;)V

    goto :goto_0

    .line 670
    :cond_1
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 672
    :goto_0
    return-void
.end method

.method public static onSubTabViewCreated(Landroidx/fragment/app/Fragment;Landroid/view/View;I)V
    .locals 2

    .line 525
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 526
    return-void

    .line 528
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 529
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {p0, v1, p2}, Lapp/patches/ui/HomeSkeletonHelper;->ensureHomeSkeleton(Landroidx/fragment/app/Fragment;Landroid/view/ViewGroup;I)V

    .line 530
    sget-object v1, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedHomeTabs:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    .line 531
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 532
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 533
    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 534
    return-void

    .line 536
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 537
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 538
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isResumed()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 539
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->startShimmerInTree(Landroid/view/View;)V

    goto :goto_0

    .line 541
    :cond_2
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 543
    :goto_0
    return-void
.end method

.method private static parseFloatSuffix(Ljava/lang/String;Ljava/lang/String;)F
    .locals 0

    .line 949
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 950
    :catchall_0
    move-exception p0

    .line 951
    const/4 p0, 0x0

    return p0
.end method

.method public static prepareDetailSkeleton(Landroidx/fragment/app/Fragment;Landroid/view/View;)V
    .locals 2

    .line 715
    if-nez p1, :cond_0

    .line 716
    return-void

    .line 718
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 720
    :try_start_0
    const-string v1, "miku_episode_skeleton"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 721
    if-eqz v1, :cond_2

    .line 722
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->isKnownMovieDetail(Landroidx/fragment/app/Fragment;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x8

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 724
    :cond_2
    const-string p0, "miku_home_skeleton_shimmer"

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 725
    instance-of v1, p0, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    if-eqz v1, :cond_3

    .line 726
    check-cast p0, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->configureShimmer(Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;)V

    .line 728
    :cond_3
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V

    .line 729
    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 730
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->startShimmerInTree(Landroid/view/View;)V

    goto :goto_1

    .line 732
    :cond_4
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 735
    :goto_1
    goto :goto_2

    .line 734
    :catchall_0
    move-exception p0

    .line 736
    :goto_2
    return-void
.end method

.method public static prepareFilterLoadingView(Landroid/view/View;)V
    .locals 1

    .line 1372
    if-nez p0, :cond_0

    .line 1373
    return-void

    .line 1375
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1376
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1377
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1378
    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->resolveCanvasColor(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1379
    return-void
.end method

.method public static preparePageStatusLoadingView(Landroid/view/View;)V
    .locals 1

    .line 1411
    if-nez p0, :cond_0

    .line 1412
    return-void

    .line 1414
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1415
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1416
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1417
    invoke-static {v0}, Lapp/patches/ui/HomeSkeletonHelper;->resolveCanvasColor(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1418
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V

    .line 1419
    return-void
.end method

.method public static resolveBlockColor(Landroid/content/Context;)I
    .locals 2

    .line 175
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    const-string v0, "gray_10"

    const v1, -0xebebec    # -1.9683E38f

    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveThemeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 178
    :cond_0
    const-string v0, "module_04"

    const v1, -0xe7e7e8

    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveThemeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static resolveCanvasColor(Landroid/content/Context;)I
    .locals 2

    .line 157
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    const/high16 p0, -0x1000000

    return p0

    .line 161
    :cond_0
    :try_start_0
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->resolveBgColor(Landroid/content/Context;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 162
    :catchall_0
    move-exception v0

    .line 163
    const-string v0, "bg_01"

    const v1, -0xf4f4f1

    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveThemeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static resolveChipColor(Landroid/content/Context;)I
    .locals 0

    .line 182
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->resolveBlockColor(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static resolveDividerColor(Landroid/content/Context;)I
    .locals 2

    .line 190
    const-string v0, "line_01"

    const v1, 0x1fffffff

    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveThemeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static resolveStrokeColor(Landroid/content/Context;)I
    .locals 0

    .line 194
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, 0x1affffff

    goto :goto_0

    :cond_0
    const p0, 0x1fffffff

    :goto_0
    return p0
.end method

.method public static resolveSurfaceColor(Landroid/content/Context;)I
    .locals 2

    .line 168
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->isOledEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    const-string v0, "miku_card_bg"

    const v1, -0xf0f0f1

    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveThemeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 171
    :cond_0
    const-string v0, "module_02"

    const v1, -0xebebec    # -1.9683E38f

    invoke-static {p0, v0, v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveThemeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static resolveThemeColor(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    .line 135
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 137
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 138
    if-eqz p1, :cond_0

    .line 139
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 142
    :cond_0
    goto :goto_0

    .line 141
    :catchall_0
    move-exception p0

    .line 144
    :cond_1
    :goto_0
    return p2
.end method

.method public static revealDetailContent(Landroidx/fragment/app/Fragment;Landroid/widget/FrameLayout;)V
    .locals 7

    .line 739
    if-nez p1, :cond_0

    .line 740
    return-void

    .line 742
    :cond_0
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 743
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 745
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v0

    .line 746
    :goto_0
    const/4 v2, 0x1

    if-eqz v1, :cond_2

    sget-object v3, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedDetailFragments:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    move v3, v0

    .line 747
    :goto_1
    if-eqz v1, :cond_3

    .line 748
    sget-object v4, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedDetailFragments:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 751
    :cond_3
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 752
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v4

    if-nez v4, :cond_4

    .line 753
    const-string v4, "miku_detail_skeleton_root"

    invoke-virtual {p1, v4}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_4

    move v4, v2

    goto :goto_2

    :cond_4
    move v4, v0

    .line 754
    :goto_2
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v5

    if-nez v5, :cond_5

    move v0, v2

    .line 755
    :cond_5
    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_b

    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    if-eqz v4, :cond_6

    if-eqz v3, :cond_6

    goto/16 :goto_4

    .line 761
    :cond_6
    if-nez v4, :cond_7

    .line 762
    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 763
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 764
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 765
    const-wide/16 v0, 0xb4

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->EASE_OUT:Landroid/view/animation/Interpolator;

    .line 766
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 767
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Lapp/patches/ui/HomeSkeletonHelper$2;

    invoke-direct {v0, p1}, Lapp/patches/ui/HomeSkeletonHelper$2;-><init>(Landroid/widget/FrameLayout;)V

    .line 768
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 776
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 777
    return-void

    .line 780
    :cond_7
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    goto :goto_3

    :cond_8
    move-object p0, v0

    .line 781
    :goto_3
    nop

    .line 782
    if-eqz p0, :cond_9

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 783
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "cdl"

    invoke-virtual {v3, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 784
    if-eqz v3, :cond_9

    .line 785
    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 788
    :cond_9
    nop

    .line 789
    if-eqz v0, :cond_a

    .line 790
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 791
    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 792
    const/high16 p0, 0x41400000    # 12.0f

    invoke-static {v1, p0}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationY(F)V

    .line 794
    :cond_a
    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 795
    new-instance p0, Lapp/patches/ui/HomeSkeletonHelper$3;

    invoke-direct {p0, p1, v0}, Lapp/patches/ui/HomeSkeletonHelper$3;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;)V

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 838
    return-void

    .line 756
    :cond_b
    :goto_4
    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 757
    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 758
    return-void
.end method

.method public static revealSubTabContent(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)V
    .locals 5

    .line 574
    if-eqz p0, :cond_0

    .line 575
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 576
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 578
    :cond_0
    if-eqz p1, :cond_1

    .line 579
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 581
    :cond_1
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedHomeTabs:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 582
    sget-object v1, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedHomeTabs:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 584
    const/4 p2, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_3
    move-object v1, p2

    .line 585
    :goto_0
    const/4 v2, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_4

    const/4 v3, 0x1

    goto :goto_1

    :cond_4
    move v3, v2

    .line 586
    :goto_1
    const/high16 v4, 0x3f800000    # 1.0f

    if-nez p3, :cond_8

    if-nez v0, :cond_8

    if-eqz v3, :cond_8

    if-eqz p1, :cond_8

    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result p3

    if-nez p3, :cond_5

    goto :goto_2

    .line 598
    :cond_5
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/View;

    if-eqz p3, :cond_6

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    .line 599
    :cond_6
    const/high16 p3, 0x41400000    # 12.0f

    invoke-static {v1, p3}, Lapp/patches/ui/HomeSkeletonHelper;->dp(Landroid/content/Context;F)I

    move-result p3

    int-to-float p3, p3

    .line 600
    invoke-virtual {p1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    .line 601
    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->setTranslationY(F)V

    .line 602
    invoke-virtual {p0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 603
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 604
    if-eqz p2, :cond_7

    .line 605
    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveCanvasColor(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 607
    :cond_7
    new-instance p2, Lapp/patches/ui/HomeSkeletonHelper$1;

    invoke-direct {p2, p1, p0}, Lapp/patches/ui/HomeSkeletonHelper$1;-><init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 646
    return-void

    .line 587
    :cond_8
    :goto_2
    if-eqz p1, :cond_9

    .line 588
    invoke-virtual {p1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    .line 589
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setTranslationY(F)V

    .line 591
    :cond_9
    if-eqz p0, :cond_a

    .line 592
    invoke-virtual {p0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 593
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 595
    :cond_a
    return-void
.end method

.method public static shouldAnimate(Landroid/content/Context;)Z
    .locals 5

    .line 96
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 97
    return v2

    .line 99
    :cond_0
    if-eqz p0, :cond_2

    .line 100
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 101
    const-string v1, "animator_duration_scale"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v1, v3}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v1

    .line 102
    const/4 v4, 0x0

    cmpg-float v1, v1, v4

    if-gtz v1, :cond_1

    .line 103
    return v2

    .line 105
    :cond_1
    const-string v1, "transition_animation_scale"

    invoke-static {p0, v1, v3}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    cmpg-float p0, p0, v4

    if-gtz p0, :cond_2

    .line 107
    return v2

    .line 110
    :cond_2
    return v0

    .line 111
    :catchall_0
    move-exception p0

    .line 112
    return v0
.end method

.method public static shouldSkipPendingEpisodeSkeleton(Landroid/view/ViewGroup;)Z
    .locals 5

    .line 1422
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1426
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1427
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "resourceRv"

    const-string v4, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1428
    if-eqz v1, :cond_1

    .line 1429
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1430
    if-eqz p0, :cond_1

    .line 1431
    const/4 p0, 0x1

    return p0

    .line 1435
    :cond_1
    goto :goto_0

    .line 1434
    :catchall_0
    move-exception p0

    .line 1436
    :goto_0
    return v0

    .line 1423
    :cond_2
    :goto_1
    return v0
.end method

.method public static startShimmerInTree(Landroid/view/View;)V
    .locals 3

    .line 978
    if-nez p0, :cond_0

    .line 979
    return-void

    .line 981
    :cond_0
    const-string v0, "miku_home_skeleton_shimmer"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 982
    instance-of v1, v0, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 983
    check-cast v0, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    .line 984
    invoke-virtual {v0, v2}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->showShimmer(Z)V

    .line 985
    invoke-virtual {v0}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->startShimmer()V

    .line 987
    :cond_1
    const-string v0, "miku_episode_skeleton"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 988
    instance-of v0, p0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    if-eqz v0, :cond_2

    .line 989
    check-cast p0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    .line 990
    invoke-virtual {p0, v2}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->showShimmer(Z)V

    .line 991
    invoke-virtual {p0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->startShimmer()V

    .line 993
    :cond_2
    return-void
.end method

.method public static startSubTabLoading(Landroidx/fragment/app/Fragment;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 546
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 547
    return-void

    .line 550
    :cond_0
    sget-object v0, Lapp/patches/ui/HomeSkeletonHelper;->sRevealedHomeTabs:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p2}, Lapp/patches/ui/HomeSkeletonHelper;->hasAdapterContent(Landroidx/recyclerview/widget/RecyclerView;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 554
    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_2

    .line 555
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 556
    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    .line 557
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setTranslationY(F)V

    .line 559
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 560
    move-object p2, p1

    check-cast p2, Landroid/view/ViewGroup;

    invoke-static {p0, p2, p3}, Lapp/patches/ui/HomeSkeletonHelper;->ensureHomeSkeleton(Landroidx/fragment/app/Fragment;Landroid/view/ViewGroup;I)V

    .line 561
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V

    .line 562
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 563
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 564
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 565
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isResumed()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p2}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 566
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->startShimmerInTree(Landroid/view/View;)V

    goto :goto_0

    .line 568
    :cond_3
    invoke-static {p1}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 570
    :goto_0
    return-void

    .line 551
    :cond_4
    :goto_1
    invoke-static {p1, p2}, Lapp/patches/ui/HomeSkeletonHelper;->hideSubTabSkeletonImmediate(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)V

    .line 552
    return-void
.end method

.method public static stopShimmerInTree(Landroid/view/View;)V
    .locals 2

    .line 996
    if-nez p0, :cond_0

    .line 997
    return-void

    .line 999
    :cond_0
    const-string v0, "miku_home_skeleton_shimmer"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 1000
    instance-of v1, v0, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    if-eqz v1, :cond_1

    .line 1001
    check-cast v0, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;

    invoke-virtual {v0}, Lcom/transsion/baseui/widget/shimmer/ShimmerFrameLayout;->stopShimmer()V

    .line 1003
    :cond_1
    const-string v0, "miku_episode_skeleton"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 1004
    instance-of v0, p0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    if-eqz v0, :cond_2

    .line 1005
    check-cast p0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    invoke-virtual {p0}, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;->stopShimmer()V

    .line 1007
    :cond_2
    return-void
.end method

.method public static syncEpisodeFragmentSkeletonState(Landroid/view/View;Z)Z
    .locals 8

    .line 1440
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1441
    return v0

    .line 1444
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    const-string v2, "miku_episode_skeleton"

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 1445
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 1446
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v3

    :goto_0
    if-ltz v4, :cond_2

    .line 1447
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1448
    if-eqz v5, :cond_1

    if-eq v5, p0, :cond_1

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1449
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1450
    invoke-static {v5}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 1451
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 1446
    :cond_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 1457
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1458
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 1459
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "resourceRv"

    invoke-virtual {v4, v7, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 1460
    if-eqz v4, :cond_3

    .line 1461
    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 1462
    instance-of v5, v4, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v5, :cond_3

    .line 1463
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView;

    .line 1464
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v4

    if-lez v4, :cond_3

    .line 1465
    move p1, v0

    .line 1471
    :cond_3
    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 1472
    if-nez p0, :cond_4

    .line 1473
    return v0

    .line 1475
    :cond_4
    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_6

    .line 1476
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1477
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 1478
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->syncSkeletonThemeColors(Landroid/view/View;)V

    .line 1479
    instance-of p1, p0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    if-eqz p1, :cond_5

    .line 1480
    check-cast p0, Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;

    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->configureShimmerLinear(Lcom/transsion/baseui/widget/shimmer/ShimmerLinearLayout;)V

    .line 1482
    :cond_5
    return v3

    .line 1485
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1486
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->stopShimmerInTree(Landroid/view/View;)V

    .line 1487
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->shouldAnimate(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 1488
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 1489
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1490
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1491
    const-wide/16 v1, 0xb4

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v1, Lapp/patches/ui/HomeSkeletonHelper;->EASE_OUT:Landroid/view/animation/Interpolator;

    .line 1492
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1493
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v1, Lapp/patches/ui/HomeSkeletonHelper$5;

    invoke-direct {v1, p0}, Lapp/patches/ui/HomeSkeletonHelper$5;-><init>(Landroid/view/View;)V

    .line 1494
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1502
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 1504
    :cond_7
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 1505
    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 1507
    :goto_1
    return v0
.end method

.method public static syncMagicIndicator(Lnet/lucode/hackware/magicindicator/MagicIndicator;I)V
    .locals 2

    .line 1364
    if-eqz p0, :cond_1

    if-gez p1, :cond_0

    goto :goto_0

    .line 1367
    :cond_0
    invoke-virtual {p0, p1}, Lnet/lucode/hackware/magicindicator/MagicIndicator;->onPageSelected(I)V

    .line 1368
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lnet/lucode/hackware/magicindicator/MagicIndicator;->onPageScrolled(IFI)V

    .line 1369
    return-void

    .line 1365
    :cond_1
    :goto_0
    return-void
.end method

.method public static syncSkeletonThemeColors(Landroid/view/View;)V
    .locals 10

    .line 861
    if-nez p0, :cond_0

    .line 862
    return-void

    .line 864
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 865
    nop

    .line 866
    invoke-static {p0}, Lapp/patches/ui/HomeSkeletonHelper;->isSkeletonTreeRoot(Landroid/view/View;)Z

    move-result v0

    const-string v2, "miku_episode_skeleton"

    const-string v3, "miku_detail_skeleton_root"

    const-string v4, "miku_home_skeleton_root"

    if-nez v0, :cond_4

    .line 867
    invoke-virtual {p0, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 868
    if-nez v0, :cond_1

    .line 869
    invoke-virtual {p0, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 871
    :cond_1
    if-nez v0, :cond_2

    .line 872
    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 874
    :cond_2
    if-nez v0, :cond_3

    .line 875
    const-string v0, "miku_all_ep_skeleton"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 877
    :cond_3
    if-eqz v0, :cond_4

    .line 878
    goto :goto_0

    .line 882
    :cond_4
    move-object v0, p0

    :goto_0
    move-object v5, v2

    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveCanvasColor(Landroid/content/Context;)I

    move-result v2

    .line 883
    move-object v6, v3

    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveSurfaceColor(Landroid/content/Context;)I

    move-result v3

    .line 884
    move-object v7, v4

    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveBlockColor(Landroid/content/Context;)I

    move-result v4

    .line 885
    move-object v8, v5

    invoke-static {v1}, Lapp/patches/ui/HomeSkeletonHelper;->resolveStrokeColor(Landroid/content/Context;)I

    move-result v5

    .line 887
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_1

    .line 892
    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 893
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_2

    .line 888
    :cond_6
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_7

    .line 889
    invoke-virtual {p0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 891
    :cond_7
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 896
    :cond_8
    :goto_2
    invoke-static/range {v0 .. v5}, Lapp/patches/ui/HomeSkeletonHelper;->applyThemeRecursive(Landroid/view/View;Landroid/content/Context;IIII)V

    .line 897
    return-void
.end method
