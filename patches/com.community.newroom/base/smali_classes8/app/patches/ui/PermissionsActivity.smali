.class public final Lapp/patches/ui/PermissionsActivity;
.super Landroid/app/Activity;
.source "PermissionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/PermissionsActivity$StatusRow;,
        Lapp/patches/ui/PermissionsActivity$SwitchRow;,
        Lapp/patches/ui/PermissionsActivity$BackChevronView;,
        Lapp/patches/ui/PermissionsActivity$ChevronRightView;
    }
.end annotation


# static fields
.field private static final COLOR_CARD_BG:I = -0xf0f0f1

.field private static final COLOR_CARD_BORDER:I = 0x16ffffff

.field private static final COLOR_CRIMSON:I = -0x1af6ec

.field private static final COLOR_DIVIDER:I = 0x14ffffff

.field private static final COLOR_ERR_BG:I = 0x26e50914

.field private static final COLOR_ERR_TEXT:I = -0xbac6

.field private static final COLOR_OK_BG:I = 0x2234c759

.field private static final COLOR_OK_TEXT:I = -0xcb38a7

.field private static final COLOR_TEXT_PRIMARY:I = -0xa0a09

.field private static final COLOR_TEXT_SECONDARY:I = -0x67675e

.field private static final COLOR_WARN_BG:I = 0x22ff9f0a

.field private static final COLOR_WARN_TEXT:I = -0x60f6

.field private static final DEFAULT_DARK_BG:I = -0xf4f4f1

.field private static final OLED_BLACK:I = -0x1000000

.field private static final REQ_NOTIF:I = 0x1006

.field private static final REQ_STORAGE:I = 0x1005


# instance fields
.field private mBgBadge:Landroid/widget/TextView;

.field private mBlurView:Landroid/view/View;

.field private mCompleteNotifSwitch:Lapp/patches/ui/MikuSwitchView;

.field private mCompleteRow:Landroid/view/View;

.field private mContentLayout:Landroid/widget/LinearLayout;

.field private mFixNextBtn:Landroid/widget/TextView;

.field private mMasterNotifSwitch:Lapp/patches/ui/MikuSwitchView;

.field private mNotifSysBadge:Landroid/widget/TextView;

.field private mPipBadge:Landroid/widget/TextView;

.field private mProgressNotifSwitch:Lapp/patches/ui/MikuSwitchView;

.field private mProgressRow:Landroid/view/View;

.field private mRootLayout:Landroid/widget/FrameLayout;

.field private mScrollView:Landroid/widget/FrameLayout;

.field private mStorageBadge:Landroid/widget/TextView;

.field private mSuggestionNotifSwitch:Lapp/patches/ui/MikuSwitchView;

.field private mSuggestionRow:Landroid/view/View;

.field private mSummarySubtitle:Landroid/widget/TextView;

.field private mSummaryTitle:Landroid/widget/TextView;

.field private mTopBar:Landroid/widget/LinearLayout;

.field private mWidgetNotifSwitch:Lapp/patches/ui/MikuSwitchView;

.field private mWidgetRow:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lapp/patches/ui/PermissionsActivity;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->fixFirstMissingPermission()V

    return-void
.end method

.method static synthetic access$100(Lapp/patches/ui/PermissionsActivity;Z)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lapp/patches/ui/PermissionsActivity;->refreshAllStates(Z)V

    return-void
.end method

.method static synthetic access$200(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 37
    iget-object p0, p0, Lapp/patches/ui/PermissionsActivity;->mTopBar:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$300(Lapp/patches/ui/PermissionsActivity;F)I
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lapp/patches/ui/PermissionsActivity;)Landroid/view/View;
    .locals 0

    .line 37
    iget-object p0, p0, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lapp/patches/ui/PermissionsActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 37
    iget-object p0, p0, Lapp/patches/ui/PermissionsActivity;->mContentLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private applyBadge(Landroid/widget/TextView;Ljava/lang/String;I)V
    .locals 1

    .line 662
    if-nez p1, :cond_0

    .line 663
    return-void

    .line 665
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 666
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 667
    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {p0, v0}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 668
    const/4 v0, 0x2

    if-ne p3, v0, :cond_1

    .line 669
    const p3, 0x2234c759    # 2.4500083E-18f

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 670
    const p3, -0xcb38a7

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 671
    :cond_1
    const/4 v0, 0x1

    if-ne p3, v0, :cond_2

    .line 672
    const p3, 0x22ff9f0a

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 673
    const/16 p3, -0x60f6

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 675
    :cond_2
    const p3, 0x26e50914

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 676
    const p3, -0xbac6

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 678
    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 679
    return-void
.end method

.method private buildUi()V
    .locals 16

    .line 193
    move-object/from16 v1, p0

    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v2

    .line 194
    invoke-direct {v1}, Lapp/patches/ui/PermissionsActivity;->getStatusBarHeightPx()I

    move-result v3

    .line 196
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    .line 197
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    const v4, -0xf4f4f1

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 200
    const/4 v5, 0x0

    const/4 v6, 0x1

    :try_start_0
    const-string v0, "androidx.core.widget.NestedScrollView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 201
    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v5

    invoke-virtual {v0, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    goto :goto_0

    .line 202
    :catchall_0
    move-exception v0

    .line 203
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    .line 205
    :goto_0
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    const-string v7, "miku_blur_target"

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 206
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->setVerticalScrollBarEnabled(Z)V

    .line 207
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->setOverScrollMode(I)V

    .line 208
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 209
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 211
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 212
    iput-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mContentLayout:Landroid/widget/LinearLayout;

    .line 213
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v8

    const/high16 v9, 0x42700000    # 60.0f

    invoke-direct {v1, v9}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v9

    add-int/2addr v9, v3

    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x41e00000    # 28.0f

    invoke-direct {v1, v11}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v11

    invoke-virtual {v0, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 217
    invoke-direct {v1}, Lapp/patches/ui/PermissionsActivity;->createCardContainer()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 218
    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v9

    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v10

    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v12

    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 220
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 221
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 222
    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 224
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 225
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 226
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v5, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 227
    const/high16 v15, 0x41400000    # 12.0f

    invoke-direct {v1, v15}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v10

    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 229
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v10, v1, Lapp/patches/ui/PermissionsActivity;->mSummaryTitle:Landroid/widget/TextView;

    .line 230
    iget-object v10, v1, Lapp/patches/ui/PermissionsActivity;->mSummaryTitle:Landroid/widget/TextView;

    const v13, -0xa0a09

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 231
    iget-object v10, v1, Lapp/patches/ui/PermissionsActivity;->mSummaryTitle:Landroid/widget/TextView;

    const/high16 v15, 0x41780000    # 15.5f

    invoke-virtual {v10, v7, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 232
    iget-object v10, v1, Lapp/patches/ui/PermissionsActivity;->mSummaryTitle:Landroid/widget/TextView;

    const-string v15, "sans-serif-medium"

    invoke-static {v15, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 233
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mSummaryTitle:Landroid/widget/TextView;

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 235
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    .line 236
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    const v10, -0x67675e

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 237
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v4, v7, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 238
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v1, v10}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v13

    invoke-virtual {v4, v5, v13, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 239
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v1, v13}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v4, v13, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 240
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    invoke-virtual {v9, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    .line 245
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    const-string v11, "\u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    goto :goto_1

    :cond_0
    const-string v11, "Fix Missing"

    :goto_1
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    const/4 v11, -0x1

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 247
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    const/high16 v12, 0x41500000    # 13.0f

    invoke-virtual {v4, v7, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 248
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    invoke-static {v15, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 249
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {v1, v12}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v13

    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v1, v14}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v10

    invoke-direct {v1, v12}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v14}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v7

    invoke-virtual {v4, v13, v10, v11, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 250
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 251
    const v7, -0x1af6ec

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 252
    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {v1, v7}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 253
    iget-object v7, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 254
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setClickable(Z)V

    .line 255
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 256
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    new-instance v7, Lapp/patches/ui/PermissionsActivity$1;

    invoke-direct {v7, v1}, Lapp/patches/ui/PermissionsActivity$1;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 266
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    if-eqz v2, :cond_1

    const-string v4, "\u0910\u092a \u0905\u0928\u0941\u092e\u0924\u093f\u092f\u093e\u0901"

    goto :goto_2

    :cond_1
    const-string v4, "App permissions"

    :goto_2
    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->createSectionHeader(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    invoke-direct {v1}, Lapp/patches/ui/PermissionsActivity;->createCardContainer()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 274
    nop

    .line 275
    if-eqz v2, :cond_2

    const-string v7, "\u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u092e\u0947\u0902 \u091a\u0932\u093e\u090f\u0902"

    goto :goto_3

    :cond_2
    const-string v7, "Run in background"

    .line 276
    :goto_3
    if-eqz v2, :cond_3

    const-string v8, "\u0910\u092a \u092c\u0902\u0926 \u092f\u093e \u0938\u094d\u0915\u094d\u0930\u0940\u0928 \u0932\u0949\u0915 \u0939\u094b\u0928\u0947 \u092a\u0930 \u092d\u0940 \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0938\u0941\u091a\u093e\u0930\u0942 \u0930\u0942\u092a \u0938\u0947 \u091c\u093e\u0930\u0940 \u0930\u0916\u0947\u0902"

    goto :goto_4

    .line 277
    :cond_3
    const-string v8, "Keep downloads running smoothly when switching apps or locking screen"

    :goto_4
    new-instance v9, Lapp/patches/ui/PermissionsActivity$2;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$2;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 274
    invoke-direct {v1, v7, v8, v5, v9}, Lapp/patches/ui/PermissionsActivity;->createStatusRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$StatusRow;

    move-result-object v7

    .line 285
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->badge:Landroid/widget/TextView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mBgBadge:Landroid/widget/TextView;

    .line 286
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 289
    nop

    .line 290
    if-eqz v2, :cond_4

    const-string v7, "\u0938\u094d\u091f\u094b\u0930\u0947\u091c \u0914\u0930 \u0917\u0948\u0932\u0930\u0940"

    goto :goto_5

    :cond_4
    const-string v7, "Storage & gallery"

    .line 291
    :goto_5
    if-eqz v2, :cond_5

    const-string v8, "\u0935\u0940\u0921\u093f\u092f\u094b \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0915\u0930\u0947\u0902 \u0914\u0930 \u0938\u0940\u0927\u0947 \u092b\u094b\u0928 \u0915\u0940 \u0917\u0948\u0932\u0930\u0940 \u092e\u0947\u0902 \u0938\u0939\u0947\u091c\u0947\u0902"

    goto :goto_6

    .line 292
    :cond_5
    const-string v8, "Download videos and save them directly into your phone gallery"

    :goto_6
    new-instance v9, Lapp/patches/ui/PermissionsActivity$3;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$3;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 289
    invoke-direct {v1, v7, v8, v6, v9}, Lapp/patches/ui/PermissionsActivity;->createStatusRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$StatusRow;

    move-result-object v7

    .line 300
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->badge:Landroid/widget/TextView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mStorageBadge:Landroid/widget/TextView;

    .line 301
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 304
    invoke-static {v1}, Lapp/patches/ui/PermissionsHelper;->isPipSupported(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 305
    nop

    .line 306
    if-eqz v2, :cond_6

    const-string v7, "\u092a\u093f\u0915\u094d\u091a\u0930-\u0907\u0928-\u092a\u093f\u0915\u094d\u091a\u0930 \u0905\u0928\u0941\u092e\u0924\u093f"

    goto :goto_7

    :cond_6
    const-string v7, "Picture-in-Picture permission"

    .line 307
    :goto_7
    if-eqz v2, :cond_7

    const-string v8, "\u092b\u094d\u0932\u094b\u091f\u093f\u0902\u0917 \u092e\u093f\u0928\u0940-\u092a\u094d\u0932\u0947\u092f\u0930 \u0935\u093f\u0902\u0921\u094b \u0916\u094b\u0932\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0938\u093f\u0938\u094d\u091f\u092e \u0905\u0928\u0941\u092e\u0924\u093f"

    goto :goto_8

    .line 308
    :cond_7
    const-string v8, "System permission required to shrink video into a floating window"

    :goto_8
    new-instance v9, Lapp/patches/ui/PermissionsActivity$4;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$4;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 305
    invoke-direct {v1, v7, v8, v6, v9}, Lapp/patches/ui/PermissionsActivity;->createStatusRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$StatusRow;

    move-result-object v7

    .line 316
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->badge:Landroid/widget/TextView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mPipBadge:Landroid/widget/TextView;

    .line 317
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    :cond_8
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 323
    if-eqz v2, :cond_9

    const-string v4, "\u0938\u0942\u091a\u0928\u093e\u090f\u0902"

    goto :goto_9

    :cond_9
    const-string v4, "Notifications"

    :goto_9
    invoke-direct {v1, v4}, Lapp/patches/ui/PermissionsActivity;->createSectionHeader(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    invoke-direct {v1}, Lapp/patches/ui/PermissionsActivity;->createCardContainer()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 328
    nop

    .line 329
    if-eqz v2, :cond_a

    const-string v7, "\u0938\u093f\u0938\u094d\u091f\u092e \u0938\u0942\u091a\u0928\u093e \u0905\u0928\u0941\u092e\u0924\u093f"

    goto :goto_a

    :cond_a
    const-string v7, "System notification permission"

    .line 330
    :goto_a
    if-eqz v2, :cond_b

    const-string v8, "\u0915\u093f\u0938\u0940 \u092d\u0940 \u0938\u0942\u091a\u0928\u093e \u0915\u094b \u0926\u093f\u0916\u093e\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f Android \u0938\u093f\u0938\u094d\u091f\u092e \u0905\u0928\u0941\u092e\u0924\u093f"

    goto :goto_b

    .line 331
    :cond_b
    const-string v8, "Android system permission required to display notifications"

    :goto_b
    new-instance v9, Lapp/patches/ui/PermissionsActivity$5;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$5;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 328
    invoke-direct {v1, v7, v8, v5, v9}, Lapp/patches/ui/PermissionsActivity;->createStatusRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$StatusRow;

    move-result-object v7

    .line 339
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->badge:Landroid/widget/TextView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mNotifSysBadge:Landroid/widget/TextView;

    .line 340
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$StatusRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 343
    nop

    .line 344
    if-eqz v2, :cond_c

    const-string v7, "\u0910\u092a \u0938\u0942\u091a\u0928\u093e\u090f\u0902 \u0938\u0915\u094d\u0937\u092e \u0915\u0930\u0947\u0902"

    goto :goto_c

    :cond_c
    const-string v7, "Allow app notifications"

    .line 345
    :goto_c
    if-eqz v2, :cond_d

    const-string v8, "\u0938\u093f\u0938\u094d\u091f\u092e \u0905\u0928\u0941\u092e\u0924\u093f \u091a\u093e\u0932\u0942 \u0939\u094b\u0928\u0947 \u092a\u0930 \u092d\u0940 \u0910\u092a \u0915\u0940 \u0938\u092d\u0940 \u0938\u0942\u091a\u0928\u093e\u090f\u0902 \u092c\u0902\u0926 \u0915\u0930\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0907\u0938\u0947 \u092c\u0902\u0926 \u0915\u0930\u0947\u0902"

    goto :goto_d

    .line 346
    :cond_d
    const-string v8, "Turn OFF to block all Miku notifications even if allowed in System UI"

    :goto_d
    new-instance v9, Lapp/patches/ui/PermissionsActivity$6;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$6;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 343
    invoke-direct {v1, v7, v8, v6, v9}, Lapp/patches/ui/PermissionsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$SwitchRow;

    move-result-object v7

    .line 359
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->toggle:Lapp/patches/ui/MikuSwitchView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mMasterNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    .line 360
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 363
    nop

    .line 364
    if-eqz v2, :cond_e

    const-string v7, "\u0935\u0940\u0921\u093f\u092f\u094b \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u094d\u0930\u0917\u0924\u093f"

    goto :goto_e

    :cond_e
    const-string v7, "Downloading video"

    .line 365
    :goto_e
    if-eqz v2, :cond_f

    const-string v8, "\u091a\u0932 \u0930\u0939\u0947 \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0915\u0947 \u0932\u093f\u090f \u0932\u093e\u0907\u0935 \u092a\u094d\u0930\u0917\u0924\u093f \u0914\u0930 \u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u0938\u0942\u091a\u0928\u093e"

    goto :goto_f

    .line 366
    :cond_f
    const-string v8, "Live download progress bar and background download guard"

    :goto_f
    new-instance v9, Lapp/patches/ui/PermissionsActivity$7;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$7;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 363
    invoke-direct {v1, v7, v8, v6, v9}, Lapp/patches/ui/PermissionsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$SwitchRow;

    move-result-object v7

    .line 376
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->toggle:Lapp/patches/ui/MikuSwitchView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mProgressNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    .line 377
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mProgressRow:Landroid/view/View;

    .line 378
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 381
    nop

    .line 382
    if-eqz v2, :cond_10

    const-string v7, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u0942\u0930\u094d\u0923 \u0914\u0930 \u0938\u094d\u0925\u093f\u0924\u093f"

    goto :goto_10

    :cond_10
    const-string v7, "Download finished & status"

    .line 383
    :goto_10
    if-eqz v2, :cond_11

    const-string v8, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u0942\u0930\u093e \u0939\u094b\u0928\u0947 \u092f\u093e \u0935\u093f\u092b\u0932 \u0939\u094b\u0928\u0947 \u092a\u0930 \u0938\u0942\u091a\u0928\u093e"

    goto :goto_11

    .line 384
    :cond_11
    const-string v8, "Alerts when a video finishes downloading or fails"

    :goto_11
    new-instance v9, Lapp/patches/ui/PermissionsActivity$8;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$8;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 381
    invoke-direct {v1, v7, v8, v6, v9}, Lapp/patches/ui/PermissionsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$SwitchRow;

    move-result-object v7

    .line 394
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->toggle:Lapp/patches/ui/MikuSwitchView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mCompleteNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    .line 395
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mCompleteRow:Landroid/view/View;

    .line 396
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 399
    nop

    .line 400
    if-eqz v2, :cond_12

    const-string v7, "\u0938\u0941\u091d\u093e\u0935 \u0914\u0930 \u0930\u093f\u092e\u093e\u0907\u0902\u0921\u0930"

    goto :goto_12

    :cond_12
    const-string v7, "Suggestions & reminders"

    .line 401
    :goto_12
    if-eqz v2, :cond_13

    const-string v8, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0915\u093f\u090f \u0917\u090f \u0935\u0940\u0921\u093f\u092f\u094b \u0926\u0947\u0916\u0928\u0947 \u0915\u0947 \u0930\u093f\u092e\u093e\u0907\u0902\u0921\u0930 \u0914\u0930 \u0938\u0941\u091d\u093e\u0935 \u0938\u0942\u091a\u0928\u093e\u090f\u0902"

    goto :goto_13

    .line 402
    :cond_13
    const-string v8, "Evening watch reminders and recommended content alerts"

    :goto_13
    new-instance v9, Lapp/patches/ui/PermissionsActivity$9;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$9;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 399
    invoke-direct {v1, v7, v8, v6, v9}, Lapp/patches/ui/PermissionsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$SwitchRow;

    move-result-object v7

    .line 412
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->toggle:Lapp/patches/ui/MikuSwitchView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mSuggestionNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    .line 413
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mSuggestionRow:Landroid/view/View;

    .line 414
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    nop

    .line 418
    if-eqz v2, :cond_14

    const-string v7, "\u0938\u0942\u091a\u0928\u093e \u0935\u093f\u091c\u0947\u091f \u0926\u093f\u0916\u093e\u090f\u0902"

    goto :goto_14

    :cond_14
    const-string v7, "Show notification widget"

    .line 419
    :goto_14
    if-eqz v2, :cond_15

    const-string v8, "\u0938\u0915\u094d\u0937\u092e \u0939\u094b\u0928\u0947 \u092a\u0930, \u0906\u092a\u0915\u0940 \u0938\u093f\u0938\u094d\u091f\u092e \u0938\u0947\u091f\u093f\u0902\u0917\u094d\u0938 \u0915\u0947 \u0905\u0928\u0941\u0938\u093e\u0930 \u0938\u0942\u091a\u0928\u093e \u0935\u093f\u091c\u0947\u091f \u091a\u093e\u0932\u0942/\u092c\u0902\u0926 \u0939\u094b\u0924\u093e \u0939\u0948\u0964"

    goto :goto_15

    .line 420
    :cond_15
    const-string v8, "When enabled, notification widget on/off to match your system settings."

    :goto_15
    new-instance v9, Lapp/patches/ui/PermissionsActivity$10;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$10;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    .line 417
    invoke-direct {v1, v7, v8, v6, v9}, Lapp/patches/ui/PermissionsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$SwitchRow;

    move-result-object v7

    .line 430
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->toggle:Lapp/patches/ui/MikuSwitchView;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mWidgetNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    .line 431
    iget-object v8, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    iput-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mWidgetRow:Landroid/view/View;

    .line 432
    iget-object v7, v7, Lapp/patches/ui/PermissionsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 437
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 438
    if-eqz v2, :cond_16

    const-string v7, "\u0938\u093f\u0938\u094d\u091f\u092e \u0910\u092a \u091c\u093e\u0928\u0915\u093e\u0930\u0940 \u0916\u094b\u0932\u0947\u0902"

    goto :goto_16

    :cond_16
    const-string v7, "Open System App Info"

    :goto_16
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    const v7, -0xa0a09

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 440
    const/4 v7, 0x2

    invoke-virtual {v4, v7, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 441
    invoke-static {v15, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 442
    const/16 v7, 0x11

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 443
    const/high16 v8, 0x41800000    # 16.0f

    invoke-direct {v1, v8}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v9

    invoke-direct {v1, v12}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v10

    invoke-direct {v1, v8}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v12}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v8

    invoke-virtual {v4, v9, v10, v11, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 444
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 445
    invoke-static {v1}, Lapp/patches/ui/OledModeHelper;->resolveCardBgColor(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 446
    const v9, 0x16ffffff

    invoke-virtual {v8, v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 447
    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {v1, v9}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 448
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 449
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setClickable(Z)V

    .line 450
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 451
    new-instance v8, Lapp/patches/ui/PermissionsActivity$11;

    invoke-direct {v8, v1}, Lapp/patches/ui/PermissionsActivity$11;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 458
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 460
    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v1, v11}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 461
    invoke-virtual {v0, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v8, v10, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v4, v1, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    invoke-direct {v1}, Lapp/patches/ui/PermissionsActivity;->createProgressiveBlurView()Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    .line 469
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    const/16 v4, 0x30

    if-eqz v0, :cond_17

    .line 470
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    const-string v8, "52"

    invoke-virtual {v0, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 471
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setClickable(Z)V

    .line 472
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setFocusable(Z)V

    .line 473
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 474
    const/high16 v10, 0x42b00000    # 88.0f

    invoke-direct {v1, v10}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v10

    add-int/2addr v10, v3

    const/4 v11, -0x1

    invoke-direct {v9, v11, v10, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 473
    invoke-virtual {v0, v8, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    :cond_17
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 478
    iput-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mTopBar:Landroid/widget/LinearLayout;

    .line 479
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 480
    const/16 v8, 0x10

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 481
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 482
    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v1, v8}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 483
    invoke-direct {v1, v14}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v8

    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {v1, v9}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v9

    invoke-virtual {v0, v8, v3, v9, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 485
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 486
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42300000    # 44.0f

    invoke-direct {v1, v10}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v10}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 487
    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 488
    invoke-virtual {v8, v6}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 489
    invoke-virtual {v8, v6}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 490
    new-instance v9, Lapp/patches/ui/PermissionsActivity$BackChevronView;

    invoke-direct {v9, v1}, Lapp/patches/ui/PermissionsActivity$BackChevronView;-><init>(Landroid/content/Context;)V

    .line 491
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x41b00000    # 22.0f

    invoke-direct {v1, v11}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v12

    invoke-direct {v1, v11}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v11

    invoke-direct {v10, v12, v11, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 492
    invoke-virtual {v8, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    invoke-static {v8}, Lapp/patches/ui/PermissionsHelper;->attachBackPressEffect(Landroid/view/View;)V

    .line 494
    new-instance v7, Lapp/patches/ui/PermissionsActivity$12;

    invoke-direct {v7, v1}, Lapp/patches/ui/PermissionsActivity$12;-><init>(Lapp/patches/ui/PermissionsActivity;)V

    invoke-virtual {v8, v7}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 500
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 502
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 503
    if-eqz v2, :cond_18

    const-string v2, "\u0905\u0928\u0941\u092e\u0924\u093f\u092f\u093e\u0901"

    goto :goto_17

    :cond_18
    const-string v2, "Permissions"

    :goto_17
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 504
    const v2, -0xa0a09

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 505
    const/high16 v2, 0x41980000    # 19.0f

    const/4 v8, 0x2

    invoke-virtual {v7, v8, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 506
    invoke-static {v15, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 507
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v1, v2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v2

    invoke-virtual {v7, v2, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 508
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 510
    iget-object v2, v1, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 511
    const/high16 v6, 0x42500000    # 52.0f

    invoke-direct {v1, v6}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v6

    add-int/2addr v6, v3

    const/4 v10, -0x1

    invoke-direct {v5, v10, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 510
    invoke-virtual {v2, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    new-instance v2, Lapp/patches/ui/PermissionsActivity$13;

    invoke-direct {v2, v1, v3}, Lapp/patches/ui/PermissionsActivity$13;-><init>(Lapp/patches/ui/PermissionsActivity;I)V

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 546
    iget-object v0, v1, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Lapp/patches/ui/PermissionsActivity;->setContentView(Landroid/view/View;)V

    .line 547
    invoke-direct {v1}, Lapp/patches/ui/PermissionsActivity;->updateBackgroundColor()V

    .line 548
    return-void
.end method

.method private createCardContainer()Landroid/widget/LinearLayout;
    .locals 4

    .line 692
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 693
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 694
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 695
    invoke-static {p0}, Lapp/patches/ui/OledModeHelper;->resolveCardBgColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 696
    const v3, 0x16ffffff

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 697
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 698
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 699
    return-object v0
.end method

.method private createDivider()Landroid/view/View;
    .locals 4

    .line 811
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 812
    const v1, 0x14ffffff

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 813
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 814
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 815
    invoke-direct {p0, v2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 816
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 817
    return-object v0
.end method

.method private createProgressiveBlurView()Landroid/view/View;
    .locals 4

    .line 552
    :try_start_0
    const-string v0, "app.patches.ui.ProgressiveBlurHeaderView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 553
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 554
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 555
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 556
    check-cast v0, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 559
    :cond_0
    goto :goto_0

    .line 558
    :catchall_0
    move-exception v0

    .line 560
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private createRowTextColumn(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 4

    .line 786
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 787
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 789
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 790
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 791
    const p1, -0xa0a09

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 792
    const/high16 p1, 0x41680000    # 14.5f

    const/4 v2, 0x2

    invoke-virtual {v1, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 793
    const-string p1, "sans-serif-medium"

    const/4 v3, 0x0

    invoke-static {p1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 794
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 795
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 796
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 798
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 799
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 800
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 801
    const p2, -0x67675e

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 802
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p1, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 803
    const/high16 p2, 0x40400000    # 3.0f

    invoke-direct {p0, p2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p2

    invoke-virtual {p1, v3, p2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 804
    const/high16 p2, 0x3fc00000    # 1.5f

    invoke-direct {p0, p2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p2

    int-to-float p2, p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 805
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 807
    :cond_0
    return-object v0
.end method

.method private createSectionHeader(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 682
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 683
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 684
    const p1, -0x67675e

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 685
    const/4 p1, 0x2

    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 686
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 687
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 688
    return-object v0
.end method

.method private createStatusRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$StatusRow;
    .locals 7

    .line 704
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 705
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 706
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 707
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 708
    new-instance v2, Lapp/patches/ui/PermissionsActivity$14;

    invoke-direct {v2, p0, p4}, Lapp/patches/ui/PermissionsActivity$14;-><init>(Lapp/patches/ui/PermissionsActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 718
    if-eqz p3, :cond_0

    .line 719
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->createDivider()Landroid/view/View;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 722
    :cond_0
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 723
    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 724
    const/16 v2, 0x10

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 725
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v4

    invoke-virtual {p3, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 727
    invoke-direct {p0, p1, p2}, Lapp/patches/ui/PermissionsActivity;->createRowTextColumn(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 728
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p2, p4, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 729
    const/high16 p4, 0x41200000    # 10.0f

    invoke-direct {p0, p4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 730
    invoke-virtual {p3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 732
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 733
    const/4 p2, 0x2

    const/high16 v3, 0x41380000    # 11.5f

    invoke-virtual {p1, p2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 734
    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 735
    invoke-direct {p0, p4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, p4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p4

    invoke-direct {p0, v3}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v3

    invoke-virtual {p1, p2, v4, p4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 736
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 737
    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 739
    new-instance p2, Lapp/patches/ui/PermissionsActivity$ChevronRightView;

    invoke-direct {p2, p0}, Lapp/patches/ui/PermissionsActivity$ChevronRightView;-><init>(Landroid/content/Context;)V

    .line 740
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v2}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v2

    invoke-direct {p4, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 741
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v1

    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 742
    invoke-virtual {p3, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 745
    new-instance p2, Lapp/patches/ui/PermissionsActivity$StatusRow;

    invoke-direct {p2, v0, p1}, Lapp/patches/ui/PermissionsActivity$StatusRow;-><init>(Landroid/view/View;Landroid/widget/TextView;)V

    return-object p2
.end method

.method private createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/PermissionsActivity$SwitchRow;
    .locals 5

    .line 750
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 751
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 752
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 753
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 754
    new-instance v1, Lapp/patches/ui/PermissionsActivity$15;

    invoke-direct {v1, p0, p4}, Lapp/patches/ui/PermissionsActivity$15;-><init>(Lapp/patches/ui/PermissionsActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 764
    if-eqz p3, :cond_0

    .line 765
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->createDivider()Landroid/view/View;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 768
    :cond_0
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 769
    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 770
    const/16 v1, 0x10

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 771
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v3

    invoke-virtual {p3, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 773
    invoke-direct {p0, p1, p2}, Lapp/patches/ui/PermissionsActivity;->createRowTextColumn(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 774
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, p4, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 775
    const/high16 p4, 0x41400000    # 12.0f

    invoke-direct {p0, p4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 776
    invoke-virtual {p3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 778
    new-instance p1, Lapp/patches/ui/MikuSwitchView;

    invoke-direct {p1, p0}, Lapp/patches/ui/MikuSwitchView;-><init>(Landroid/content/Context;)V

    .line 779
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42300000    # 44.0f

    invoke-direct {p0, p4}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result p4

    const/high16 v1, 0x41c80000    # 25.0f

    invoke-direct {p0, v1}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v1

    invoke-direct {p2, p4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 781
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 782
    new-instance p2, Lapp/patches/ui/PermissionsActivity$SwitchRow;

    invoke-direct {p2, v0, p1}, Lapp/patches/ui/PermissionsActivity$SwitchRow;-><init>(Landroid/view/View;Lapp/patches/ui/MikuSwitchView;)V

    return-object p2
.end method

.method private dp(F)I
    .locals 2

    .line 821
    nop

    .line 822
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 821
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private fixFirstMissingPermission()V
    .locals 1

    .line 572
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isBackgroundGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 573
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->requestOrOpenBackground(Landroid/app/Activity;)V

    goto :goto_0

    .line 574
    :cond_0
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isStorageGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 575
    const/16 v0, 0x1005

    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->requestOrOpenStorage(Landroid/app/Activity;I)V

    goto :goto_0

    .line 576
    :cond_1
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isPipSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isPipPermissionGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 577
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->openPipSettings(Landroid/content/Context;)V

    goto :goto_0

    .line 578
    :cond_2
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isSystemNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 579
    const/16 v0, 0x1006

    invoke-static {p0, v0}, Lapp/patches/ui/PermissionsHelper;->requestOrOpenNotifications(Landroid/app/Activity;I)V

    .line 581
    :cond_3
    :goto_0
    return-void
.end method

.method private getStatusBarHeightPx()I
    .locals 4

    .line 564
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 565
    if-lez v0, :cond_0

    .line 566
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    return v0

    .line 568
    :cond_0
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-direct {p0, v0}, Lapp/patches/ui/PermissionsActivity;->dp(F)I

    move-result v0

    return v0
.end method

.method private refreshAllStates(Z)V
    .locals 10

    .line 584
    invoke-static {}, Lapp/patches/ui/PermissionsHelper;->isHindi()Z

    move-result v0

    .line 586
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getGrantedCoreCount(Landroid/content/Context;)I

    move-result v1

    .line 587
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getTotalCoreCount(Landroid/content/Context;)I

    move-result v2

    .line 588
    nop

    .line 598
    iget-object v3, p0, Lapp/patches/ui/PermissionsActivity;->mSummaryTitle:Landroid/widget/TextView;

    .line 588
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lt v1, v2, :cond_2

    .line 589
    if-eqz v0, :cond_0

    .line 590
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0938\u092d\u0940 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0905\u0928\u0941\u092e\u0924\u093f\u092f\u093e\u0901 \u0938\u0915\u094d\u0930\u093f\u092f \u0939\u0948\u0902"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 591
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "All "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " permissions active"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 589
    :goto_0
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 592
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 593
    const-string v2, "\u092a\u094d\u0930\u092c\u0902\u0927\u0928 \u0915\u0947 \u0932\u093f\u090f \u0915\u093f\u0938\u0940 \u092d\u0940 \u0905\u0928\u0941\u092e\u0924\u093f \u092a\u0930 \u091f\u0948\u092a \u0915\u0930\u0947\u0902\u0964"

    goto :goto_1

    .line 594
    :cond_1
    const-string v2, "Tap any permission below to review or adjust its system setting."

    .line 592
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 595
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    .line 597
    :cond_2
    sub-int/2addr v2, v1

    .line 598
    if-eqz v0, :cond_3

    .line 599
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0905\u0928\u0941\u092e\u0924\u093f \u092a\u0930 \u0927\u094d\u092f\u093e\u0928 \u0926\u0947\u0928\u093e \u0906\u0935\u0936\u094d\u092f\u0915 \u0939\u0948"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 600
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v2, v4, :cond_4

    const-string v2, " permission needs attention"

    goto :goto_2

    :cond_4
    const-string v2, " permissions need attention"

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 598
    :goto_3
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 601
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mSummarySubtitle:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 602
    const-string v2, "\u0905\u0938\u094d\u0935\u0940\u0915\u0943\u0924 \u0905\u0928\u0941\u092e\u0924\u093f \u0915\u094b \u092a\u0941\u0928\u0903 \u0938\u0915\u094d\u0937\u092e \u0915\u0930\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0938\u0940\u0927\u0947 \u091f\u0948\u092a \u0915\u0930\u0947\u0902\u0964"

    goto :goto_4

    .line 603
    :cond_5
    const-string v2, "Tap any denied row to grant or jump directly to its system toggle."

    .line 601
    :goto_4
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 604
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mFixNextBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 608
    :goto_5
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isBackgroundGranted(Landroid/content/Context;)Z

    move-result v1

    .line 609
    iget-object v2, p0, Lapp/patches/ui/PermissionsActivity;->mBgBadge:Landroid/widget/TextView;

    .line 610
    const-string v3, "\u0905\u0928\u0941\u092e\u0924\u093f \u0939\u0948"

    const-string v6, "Allowed"

    if-eqz v1, :cond_7

    if-eqz v0, :cond_6

    move-object v7, v3

    goto :goto_6

    :cond_6
    move-object v7, v6

    goto :goto_6

    :cond_7
    if-eqz v0, :cond_8

    const-string v7, "\u092a\u094d\u0930\u0924\u093f\u092c\u0902\u0927\u093f\u0924"

    goto :goto_6

    :cond_8
    const-string v7, "Restricted"

    .line 611
    :goto_6
    const/4 v8, 0x2

    if-eqz v1, :cond_9

    move v1, v8

    goto :goto_7

    :cond_9
    move v1, v5

    .line 609
    :goto_7
    invoke-direct {p0, v2, v7, v1}, Lapp/patches/ui/PermissionsActivity;->applyBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 614
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->getStorageState(Landroid/content/Context;)I

    move-result v1

    .line 616
    const-string v2, "\u0905\u0938\u094d\u0935\u0940\u0915\u0943\u0924"

    const-string v7, "Denied"

    if-ne v1, v8, :cond_b

    .line 617
    if-eqz v0, :cond_a

    move-object v4, v3

    goto :goto_8

    :cond_a
    move-object v4, v6

    goto :goto_8

    .line 618
    :cond_b
    if-ne v1, v4, :cond_d

    .line 619
    if-eqz v0, :cond_c

    const-string v4, "\u0938\u0940\u092e\u093f\u0924"

    goto :goto_8

    :cond_c
    const-string v4, "Limited"

    goto :goto_8

    .line 621
    :cond_d
    if-eqz v0, :cond_e

    move-object v4, v2

    goto :goto_8

    :cond_e
    move-object v4, v7

    .line 623
    :goto_8
    iget-object v9, p0, Lapp/patches/ui/PermissionsActivity;->mStorageBadge:Landroid/widget/TextView;

    invoke-direct {p0, v9, v4, v1}, Lapp/patches/ui/PermissionsActivity;->applyBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 626
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mPipBadge:Landroid/widget/TextView;

    if-eqz v1, :cond_13

    .line 627
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isPipPermissionGranted(Landroid/content/Context;)Z

    move-result v1

    .line 628
    iget-object v4, p0, Lapp/patches/ui/PermissionsActivity;->mPipBadge:Landroid/widget/TextView;

    .line 629
    if-eqz v1, :cond_10

    if-eqz v0, :cond_f

    move-object v2, v3

    goto :goto_9

    :cond_f
    move-object v2, v6

    goto :goto_9

    :cond_10
    if-eqz v0, :cond_11

    goto :goto_9

    :cond_11
    move-object v2, v7

    .line 630
    :goto_9
    if-eqz v1, :cond_12

    move v1, v8

    goto :goto_a

    :cond_12
    move v1, v5

    .line 628
    :goto_a
    invoke-direct {p0, v4, v2, v1}, Lapp/patches/ui/PermissionsActivity;->applyBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 634
    :cond_13
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isSystemNotificationsEnabled(Landroid/content/Context;)Z

    move-result v1

    .line 635
    iget-object v2, p0, Lapp/patches/ui/PermissionsActivity;->mNotifSysBadge:Landroid/widget/TextView;

    .line 636
    if-eqz v1, :cond_15

    if-eqz v0, :cond_14

    goto :goto_b

    :cond_14
    move-object v3, v6

    goto :goto_b

    :cond_15
    if-eqz v0, :cond_16

    const-string v3, "\u092c\u094d\u0932\u0949\u0915"

    goto :goto_b

    :cond_16
    const-string v3, "Blocked"

    .line 637
    :goto_b
    if-eqz v1, :cond_17

    move v5, v8

    .line 635
    :cond_17
    invoke-direct {p0, v2, v3, v5}, Lapp/patches/ui/PermissionsActivity;->applyBadge(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 639
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isMasterNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 640
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mMasterNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    invoke-virtual {v1, v0, p1}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 641
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mProgressNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isDownloadProgressEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2, p1}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 642
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mCompleteNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isDownloadCompleteEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2, p1}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 643
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mSuggestionNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isSuggestionsEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2, p1}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 644
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mWidgetNotifSwitch:Lapp/patches/ui/MikuSwitchView;

    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->isNotificationWidgetEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2, p1}, Lapp/patches/ui/MikuSwitchView;->setChecked(ZZ)V

    .line 646
    if-eqz v0, :cond_18

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_c

    :cond_18
    const p1, 0x3ed70a3d    # 0.42f

    .line 647
    :goto_c
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mProgressRow:Landroid/view/View;

    invoke-direct {p0, v1, v0, p1}, Lapp/patches/ui/PermissionsActivity;->setRowEnabledState(Landroid/view/View;ZF)V

    .line 648
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mCompleteRow:Landroid/view/View;

    invoke-direct {p0, v1, v0, p1}, Lapp/patches/ui/PermissionsActivity;->setRowEnabledState(Landroid/view/View;ZF)V

    .line 649
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mSuggestionRow:Landroid/view/View;

    invoke-direct {p0, v1, v0, p1}, Lapp/patches/ui/PermissionsActivity;->setRowEnabledState(Landroid/view/View;ZF)V

    .line 650
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mWidgetRow:Landroid/view/View;

    invoke-direct {p0, v1, v0, p1}, Lapp/patches/ui/PermissionsActivity;->setRowEnabledState(Landroid/view/View;ZF)V

    .line 651
    return-void
.end method

.method private resolveCanvasBg()I
    .locals 6

    .line 137
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "app.patches.ui.OledModeHelper"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 138
    const-string v3, "resolveBgColor"

    new-array v4, v1, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 139
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 140
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_0

    .line 141
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 144
    :cond_0
    goto :goto_0

    .line 143
    :catchall_0
    move-exception v2

    .line 146
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 147
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v2, p0

    .line 148
    :goto_1
    const-string v3, "miku_oled_prefs"

    invoke-virtual {v2, v3, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 149
    const-string v2, "oled_enabled"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_2

    .line 150
    const/high16 v0, -0x1000000

    return v0

    .line 153
    :cond_2
    goto :goto_2

    .line 152
    :catchall_1
    move-exception v0

    .line 154
    :goto_2
    const v0, -0xf4f4f1

    return v0
.end method

.method private setRowEnabledState(Landroid/view/View;ZF)V
    .locals 0

    .line 654
    if-eqz p1, :cond_0

    .line 655
    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    .line 656
    invoke-virtual {p1, p2}, Landroid/view/View;->setClickable(Z)V

    .line 657
    invoke-virtual {p1, p3}, Landroid/view/View;->setAlpha(F)V

    .line 659
    :cond_0
    return-void
.end method

.method private setupWindowChrome()V
    .locals 3

    .line 111
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/patches/ui/PermissionsActivity;->requestWindowFeature(I)Z

    .line 112
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 113
    if-nez v0, :cond_0

    .line 114
    return-void

    .line 116
    :cond_0
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->resolveCanvasBg()I

    move-result v1

    .line 117
    const/high16 v2, -0x80000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 118
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 119
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 120
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 121
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 122
    if-eqz v0, :cond_2

    .line 123
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 124
    nop

    .line 125
    nop

    .line 126
    nop

    .line 128
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 129
    nop

    .line 131
    :cond_1
    const/16 v1, 0x500

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 133
    :cond_2
    return-void
.end method

.method private updateBackgroundColor()V
    .locals 6

    .line 158
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->resolveCanvasBg()I

    move-result v0

    .line 159
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    const v2, -0xf4f4f1

    if-eqz v1, :cond_0

    .line 160
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 162
    :cond_0
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    .line 163
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 165
    :cond_1
    invoke-virtual {p0}, Lapp/patches/ui/PermissionsActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 166
    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 167
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 168
    invoke-virtual {v1, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 169
    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 170
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 171
    if-eqz v1, :cond_2

    .line 172
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 175
    :cond_2
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_3

    .line 177
    :try_start_0
    const-string v1, "app.patches.ui.OledModeHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 178
    const-string v2, "applySurface"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Landroid/view/View;

    aput-object v5, v4, v3

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 179
    iget-object v2, p0, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    goto :goto_0

    .line 180
    :catchall_0
    move-exception v1

    .line 181
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mRootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 182
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_3

    .line 183
    iget-object v1, p0, Lapp/patches/ui/PermissionsActivity;->mScrollView:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 187
    :cond_3
    :goto_0
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    if-eqz v0, :cond_4

    .line 188
    iget-object v0, p0, Lapp/patches/ui/PermissionsActivity;->mBlurView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 190
    :cond_4
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 85
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 86
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->init(Landroid/content/Context;)V

    .line 87
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->setupWindowChrome()V

    .line 88
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->buildUi()V

    .line 89
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lapp/patches/ui/PermissionsActivity;->refreshAllStates(Z)V

    .line 90
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 101
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 102
    const/16 p2, 0x1005

    if-ne p1, p2, :cond_0

    .line 103
    invoke-static {p0, p3}, Lapp/patches/ui/PermissionsHelper;->handleStorageRequestResult(Landroid/app/Activity;[I)V

    goto :goto_0

    .line 104
    :cond_0
    const/16 p2, 0x1006

    if-ne p1, p2, :cond_1

    .line 105
    invoke-static {p0}, Lapp/patches/ui/PermissionsHelper;->handleNotificationRequestResult(Landroid/app/Activity;)V

    .line 107
    :cond_1
    :goto_0
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lapp/patches/ui/PermissionsActivity;->refreshAllStates(Z)V

    .line 108
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 94
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 95
    invoke-direct {p0}, Lapp/patches/ui/PermissionsActivity;->updateBackgroundColor()V

    .line 96
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lapp/patches/ui/PermissionsActivity;->refreshAllStates(Z)V

    .line 97
    return-void
.end method
