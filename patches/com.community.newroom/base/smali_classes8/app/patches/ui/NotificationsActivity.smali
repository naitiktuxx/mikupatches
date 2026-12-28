.class public final Lapp/patches/ui/NotificationsActivity;
.super Landroid/app/Activity;
.source "NotificationsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/patches/ui/NotificationsActivity$BackChevronView;,
        Lapp/patches/ui/NotificationsActivity$SwitchRow;
    }
.end annotation


# instance fields
.field private mCardContainer:Landroid/widget/LinearLayout;

.field private mCompleteRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

.field private mMasterRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

.field private mProgressRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

.field private mRootView:Landroid/view/View;

.field private mSuggestionRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

.field private mSystemOffBanner:Landroid/view/View;

.field private mWidgetRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;


# direct methods
.method static bridge synthetic -$$Nest$mcallPermBool(Lapp/patches/ui/NotificationsActivity;Ljava/lang/String;Z)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lapp/patches/ui/NotificationsActivity;->callPermBool(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcallPermSetBool(Lapp/patches/ui/NotificationsActivity;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lapp/patches/ui/NotificationsActivity;->callPermSetBool(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenSystemNotifSettings(Lapp/patches/ui/NotificationsActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/patches/ui/NotificationsActivity;->openSystemNotifSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshAllStates(Lapp/patches/ui/NotificationsActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lapp/patches/ui/NotificationsActivity;->refreshAllStates(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtriggerHaptic(Lapp/patches/ui/NotificationsActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lapp/patches/ui/NotificationsActivity;->triggerHaptic(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private applyCardBg(Landroid/view/View;)V
    .locals 3

    .line 214
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 215
    invoke-direct {p0}, Lapp/patches/ui/NotificationsActivity;->resolveCardBg()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 216
    const/4 v1, 0x1

    const v2, 0x16ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 217
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 218
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 219
    return-void
.end method

.method private buildUi()V
    .locals 16

    .line 222
    move-object/from16 v1, p0

    invoke-static {}, Lapp/patches/ui/NotificationsActivity;->isHindi()Z

    move-result v2

    .line 223
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 224
    invoke-direct {v1}, Lapp/patches/ui/NotificationsActivity;->resolveCanvasBg()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 225
    iput-object v3, v1, Lapp/patches/ui/NotificationsActivity;->mRootView:Landroid/view/View;

    .line 227
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 228
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 233
    const/16 v8, 0x10

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 234
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v1, v9}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v0

    invoke-direct {v1}, Lapp/patches/ui/NotificationsActivity;->getStatusBarHeightPx()I

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v1, v11}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v12

    add-int/2addr v10, v12

    const/high16 v12, 0x41800000    # 16.0f

    invoke-direct {v1, v12}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v13

    invoke-direct {v1, v9}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v14

    invoke-virtual {v6, v0, v10, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 236
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 237
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42300000    # 44.0f

    invoke-direct {v1, v13}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v14

    invoke-direct {v1, v13}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 238
    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    new-instance v0, Lapp/patches/ui/NotificationsActivity$BackChevronView;

    invoke-direct {v0, v1}, Lapp/patches/ui/NotificationsActivity$BackChevronView;-><init>(Landroid/content/Context;)V

    .line 240
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-direct {v1, v14}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v15

    invoke-direct {v1, v14}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v14

    const/16 v8, 0x11

    invoke-direct {v13, v15, v14, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v10, v0, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    invoke-virtual {v10, v5}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 242
    invoke-virtual {v10, v5}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 244
    :try_start_0
    const-string v0, "app.patches.ui.PermissionsHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v8, "attachBackPressEffect"

    new-array v13, v5, [Ljava/lang/Class;

    const-class v14, Landroid/view/View;

    aput-object v14, v13, v7

    .line 245
    invoke-virtual {v0, v8, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v8, v5, [Ljava/lang/Object;

    aput-object v10, v8, v7

    const/4 v13, 0x0

    invoke-virtual {v0, v13, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 247
    goto :goto_0

    .line 246
    :catchall_0
    move-exception v0

    .line 248
    :goto_0
    new-instance v0, Lapp/patches/ui/NotificationsActivity$1;

    invoke-direct {v0, v1}, Lapp/patches/ui/NotificationsActivity$1;-><init>(Lapp/patches/ui/NotificationsActivity;)V

    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 258
    if-eqz v2, :cond_0

    const-string v8, "\u0938\u0942\u091a\u0928\u093e\u090f\u0902"

    goto :goto_1

    :cond_0
    const-string v8, "Notifications"

    :goto_1
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 259
    const v8, -0xa0a09

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 260
    const/high16 v8, 0x41980000    # 19.0f

    const/4 v10, 0x2

    invoke-virtual {v0, v10, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 261
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 262
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 263
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v13, v7, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 265
    invoke-direct {v1, v11}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v11

    invoke-virtual {v13, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 266
    invoke-virtual {v6, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v0, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 271
    invoke-virtual {v0, v10}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 272
    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 274
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 275
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 276
    invoke-direct {v1, v12}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v13

    invoke-direct {v1, v9}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v9

    invoke-direct {v1, v12}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v12

    const/high16 v15, 0x42100000    # 36.0f

    invoke-direct {v1, v15}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v15

    invoke-virtual {v6, v13, v9, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 279
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 280
    if-eqz v2, :cond_1

    .line 281
    const-string v12, "\u0938\u093f\u0938\u094d\u091f\u092e \u0938\u0942\u091a\u0928\u093e\u090f\u0902 \u092c\u0902\u0926 \u0939\u0948\u0902 \u00b7 \u091a\u093e\u0932\u0942 \u0915\u0930\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u091f\u0948\u092a \u0915\u0930\u0947\u0902"

    goto :goto_2

    .line 282
    :cond_1
    const-string v12, "System notifications are off \u00b7 Tap to enable"

    .line 280
    :goto_2
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    const v12, -0xbac6

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 284
    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v9, v10, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 285
    invoke-static {v8, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 286
    const/16 v8, 0x10

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 287
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v1, v8}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v10

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v1, v12}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v13

    invoke-direct {v1, v8}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v15

    invoke-direct {v1, v12}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v7

    invoke-virtual {v9, v10, v13, v15, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 288
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 289
    const v10, 0x26e50914

    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 290
    invoke-direct {v1, v12}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 291
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 292
    new-instance v7, Lapp/patches/ui/NotificationsActivity$2;

    invoke-direct {v7, v1}, Lapp/patches/ui/NotificationsActivity$2;-><init>(Lapp/patches/ui/NotificationsActivity;)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 301
    invoke-direct {v1, v8}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 302
    const/16 v8, 0x8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 303
    iput-object v9, v1, Lapp/patches/ui/NotificationsActivity;->mSystemOffBanner:Landroid/view/View;

    .line 304
    invoke-virtual {v6, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 307
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 308
    invoke-direct {v1, v7}, Lapp/patches/ui/NotificationsActivity;->applyCardBg(Landroid/view/View;)V

    .line 309
    iput-object v7, v1, Lapp/patches/ui/NotificationsActivity;->mCardContainer:Landroid/widget/LinearLayout;

    .line 311
    nop

    .line 312
    if-eqz v2, :cond_2

    const-string v8, "\u0910\u092a \u0938\u0942\u091a\u0928\u093e\u090f\u0902 \u0938\u0915\u094d\u0937\u092e \u0915\u0930\u0947\u0902"

    goto :goto_3

    :cond_2
    const-string v8, "Allow app notifications"

    .line 313
    :goto_3
    if-eqz v2, :cond_3

    const-string v9, "\u0910\u092a \u0915\u0940 \u0938\u092d\u0940 \u0938\u0942\u091a\u0928\u093e\u090f\u0902 \u091a\u093e\u0932\u0942 \u092f\u093e \u092c\u0902\u0926 \u0915\u0930\u0947\u0902"

    goto :goto_4

    .line 314
    :cond_3
    const-string v9, "Turn OFF to block all Miku notifications even if allowed in System UI"

    :goto_4
    new-instance v10, Lapp/patches/ui/NotificationsActivity$3;

    invoke-direct {v10, v1}, Lapp/patches/ui/NotificationsActivity$3;-><init>(Lapp/patches/ui/NotificationsActivity;)V

    .line 311
    const/4 v12, 0x0

    invoke-direct {v1, v8, v9, v12, v10}, Lapp/patches/ui/NotificationsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/NotificationsActivity$SwitchRow;

    move-result-object v8

    iput-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mMasterRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    .line 326
    iget-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mMasterRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v8, v8, Lapp/patches/ui/NotificationsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 328
    nop

    .line 329
    if-eqz v2, :cond_4

    const-string v8, "\u0935\u0940\u0921\u093f\u092f\u094b \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u094d\u0930\u0917\u0924\u093f"

    goto :goto_5

    :cond_4
    const-string v8, "Downloading video"

    .line 330
    :goto_5
    if-eqz v2, :cond_5

    const-string v9, "\u091a\u0932 \u0930\u0939\u0947 \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0915\u0947 \u0932\u093f\u090f \u0932\u093e\u0907\u0935 \u092a\u094d\u0930\u0917\u0924\u093f \u0914\u0930 \u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u0938\u0942\u091a\u0928\u093e"

    goto :goto_6

    .line 331
    :cond_5
    const-string v9, "Live download progress bar and background download guard"

    :goto_6
    new-instance v10, Lapp/patches/ui/NotificationsActivity$4;

    invoke-direct {v10, v1}, Lapp/patches/ui/NotificationsActivity$4;-><init>(Lapp/patches/ui/NotificationsActivity;)V

    .line 328
    invoke-direct {v1, v8, v9, v5, v10}, Lapp/patches/ui/NotificationsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/NotificationsActivity$SwitchRow;

    move-result-object v8

    iput-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mProgressRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    .line 344
    iget-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mProgressRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v8, v8, Lapp/patches/ui/NotificationsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 346
    nop

    .line 347
    if-eqz v2, :cond_6

    const-string v8, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u0942\u0930\u094d\u0923 \u0914\u0930 \u0938\u094d\u0925\u093f\u0924\u093f"

    goto :goto_7

    :cond_6
    const-string v8, "Download finished & status"

    .line 348
    :goto_7
    if-eqz v2, :cond_7

    const-string v9, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u0942\u0930\u093e \u0939\u094b\u0928\u0947 \u092f\u093e \u0935\u093f\u092b\u0932 \u0939\u094b\u0928\u0947 \u092a\u0930 \u0938\u0942\u091a\u0928\u093e"

    goto :goto_8

    .line 349
    :cond_7
    const-string v9, "Alerts when a video finishes downloading or fails"

    :goto_8
    new-instance v10, Lapp/patches/ui/NotificationsActivity$5;

    invoke-direct {v10, v1}, Lapp/patches/ui/NotificationsActivity$5;-><init>(Lapp/patches/ui/NotificationsActivity;)V

    .line 346
    invoke-direct {v1, v8, v9, v5, v10}, Lapp/patches/ui/NotificationsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/NotificationsActivity$SwitchRow;

    move-result-object v8

    iput-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mCompleteRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    .line 362
    iget-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mCompleteRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v8, v8, Lapp/patches/ui/NotificationsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 364
    nop

    .line 365
    if-eqz v2, :cond_8

    const-string v8, "\u0938\u0941\u091d\u093e\u0935 \u0914\u0930 \u0930\u093f\u092e\u093e\u0907\u0902\u0921\u0930"

    goto :goto_9

    :cond_8
    const-string v8, "Suggestions & reminders"

    .line 366
    :goto_9
    if-eqz v2, :cond_9

    const-string v9, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0915\u093f\u090f \u0917\u090f \u0935\u0940\u0921\u093f\u092f\u094b \u0926\u0947\u0916\u0928\u0947 \u0915\u0947 \u0930\u093f\u092e\u093e\u0907\u0902\u0921\u0930 \u0914\u0930 \u0938\u0941\u091d\u093e\u0935 \u0938\u0942\u091a\u0928\u093e\u090f\u0902"

    goto :goto_a

    .line 367
    :cond_9
    const-string v9, "Evening watch reminders and recommended content alerts"

    :goto_a
    new-instance v10, Lapp/patches/ui/NotificationsActivity$6;

    invoke-direct {v10, v1}, Lapp/patches/ui/NotificationsActivity$6;-><init>(Lapp/patches/ui/NotificationsActivity;)V

    .line 364
    invoke-direct {v1, v8, v9, v5, v10}, Lapp/patches/ui/NotificationsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/NotificationsActivity$SwitchRow;

    move-result-object v8

    iput-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mSuggestionRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    .line 380
    iget-object v8, v1, Lapp/patches/ui/NotificationsActivity;->mSuggestionRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v8, v8, Lapp/patches/ui/NotificationsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 382
    nop

    .line 383
    if-eqz v2, :cond_a

    const-string v8, "\u0938\u0942\u091a\u0928\u093e \u0935\u093f\u091c\u0947\u091f \u0926\u093f\u0916\u093e\u090f\u0902"

    goto :goto_b

    :cond_a
    const-string v8, "Show notification widget"

    .line 384
    :goto_b
    if-eqz v2, :cond_b

    const-string v2, "\u0938\u0915\u094d\u0937\u092e \u0939\u094b\u0928\u0947 \u092a\u0930, \u0906\u092a\u0915\u0940 \u0938\u093f\u0938\u094d\u091f\u092e \u0938\u0947\u091f\u093f\u0902\u0917\u094d\u0938 \u0915\u0947 \u0905\u0928\u0941\u0938\u093e\u0930 \u0938\u0942\u091a\u0928\u093e \u0935\u093f\u091c\u0947\u091f \u091a\u093e\u0932\u0942/\u092c\u0902\u0926 \u0939\u094b\u0924\u093e \u0939\u0948\u0964"

    goto :goto_c

    .line 385
    :cond_b
    const-string v2, "When enabled, notification widget matches your system settings"

    :goto_c
    new-instance v9, Lapp/patches/ui/NotificationsActivity$7;

    invoke-direct {v9, v1}, Lapp/patches/ui/NotificationsActivity$7;-><init>(Lapp/patches/ui/NotificationsActivity;)V

    .line 382
    invoke-direct {v1, v8, v2, v5, v9}, Lapp/patches/ui/NotificationsActivity;->createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/NotificationsActivity$SwitchRow;

    move-result-object v2

    iput-object v2, v1, Lapp/patches/ui/NotificationsActivity;->mWidgetRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    .line 398
    iget-object v2, v1, Lapp/patches/ui/NotificationsActivity;->mWidgetRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v2, v2, Lapp/patches/ui/NotificationsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    invoke-virtual {v0, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 403
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    invoke-direct {v2, v11, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    invoke-virtual {v1, v3}, Lapp/patches/ui/NotificationsActivity;->setContentView(Landroid/view/View;)V

    .line 408
    return-void
.end method

.method private callPermBool(Ljava/lang/String;Z)Z
    .locals 5

    .line 95
    :try_start_0
    const-string v0, "app.patches.ui.PermissionsHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 96
    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p0, v0, v4

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 97
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return p2

    .line 98
    :catchall_0
    move-exception p1

    .line 99
    return p2
.end method

.method private callPermSetBool(Ljava/lang/String;Z)V
    .locals 6

    .line 105
    :try_start_0
    const-string v0, "app.patches.ui.PermissionsHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 106
    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p0, v0, v4

    aput-object p2, v0, v5

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    goto :goto_0

    .line 107
    :catchall_0
    move-exception p1

    .line 109
    :goto_0
    return-void
.end method

.method private createSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Lapp/patches/ui/NotificationsActivity$SwitchRow;
    .locals 17

    .line 411
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 412
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 414
    const/4 v6, -0x1

    const/high16 v0, 0x41800000    # 16.0f

    if-eqz p3, :cond_0

    .line 415
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 416
    const v8, 0x14ffffff

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 417
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 418
    invoke-direct {v1, v0}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 419
    invoke-direct {v1, v0}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 420
    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    :cond_0
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 424
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 425
    const/16 v9, 0x10

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 426
    const/high16 v9, 0x42600000    # 56.0f

    invoke-direct {v1, v9}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 427
    invoke-direct {v1, v0}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v1, v10}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v0}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v0

    invoke-direct {v1, v10}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v10

    invoke-virtual {v7, v9, v11, v0, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 428
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 429
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 430
    move-object/from16 v0, p4

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 432
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 433
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {v1, v0}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v0}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v0

    invoke-direct {v10, v11, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 434
    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v1, v11}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 435
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 436
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 438
    const/4 v13, 0x2

    :try_start_0
    const-string v0, "app.patches.ui.SettingsIconHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 439
    const-string v14, "applyToImageView"

    new-array v15, v13, [Ljava/lang/Class;

    const-class v16, Landroid/widget/ImageView;

    aput-object v16, v15, v8

    const-class v16, Ljava/lang/CharSequence;

    aput-object v16, v15, v5

    invoke-virtual {v0, v14, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v14, v13, [Ljava/lang/Object;

    aput-object v12, v14, v8

    aput-object v2, v14, v5

    .line 440
    const/4 v15, 0x0

    invoke-virtual {v0, v15, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 442
    goto :goto_0

    .line 441
    :catchall_0
    move-exception v0

    .line 443
    :goto_0
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x41b00000    # 22.0f

    invoke-direct {v1, v14}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v15

    invoke-direct {v1, v14}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v14

    const/16 v6, 0x11

    invoke-direct {v0, v15, v14, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v12, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 447
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 448
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 449
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    const v2, -0xa0a09

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 451
    const/high16 v2, 0x41680000    # 14.5f

    invoke-virtual {v0, v13, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 452
    const-string v2, "sans-serif-medium"

    invoke-static {v2, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 453
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 454
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 456
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 457
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 458
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 459
    const v3, -0x67675e

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 460
    invoke-virtual {v2, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 461
    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-direct {v1, v3}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 462
    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {v1, v3}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v8, v3, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 463
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 466
    :cond_1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v8, v3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 467
    invoke-direct {v1, v11}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 468
    invoke-virtual {v7, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 470
    invoke-direct {v1}, Lapp/patches/ui/NotificationsActivity;->createSwitchView()Landroid/view/View;

    move-result-object v0

    .line 471
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-direct {v1, v5}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v5

    const/high16 v8, 0x41c80000    # 25.0f

    invoke-direct {v1, v8}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v8

    invoke-direct {v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 473
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    new-instance v2, Lapp/patches/ui/NotificationsActivity$SwitchRow;

    move-object v3, v4

    move-object v4, v7

    move-object v5, v9

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lapp/patches/ui/NotificationsActivity$SwitchRow;-><init>(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    return-object v2
.end method

.method private createSwitchView()Landroid/view/View;
    .locals 5

    .line 141
    :try_start_0
    const-string v0, "app.patches.ui.MikuSwitchView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 142
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 143
    invoke-virtual {v0, v4}, Landroid/view/View;->setClickable(Z)V

    .line 144
    invoke-virtual {v0, v4}, Landroid/view/View;->setFocusable(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    return-object v0

    .line 146
    :catchall_0
    move-exception v0

    .line 147
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 81
    invoke-virtual {p0}, Lapp/patches/ui/NotificationsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private getStatusBarHeightPx()I
    .locals 4

    .line 170
    invoke-virtual {p0}, Lapp/patches/ui/NotificationsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 171
    if-lez v0, :cond_0

    .line 172
    invoke-virtual {p0}, Lapp/patches/ui/NotificationsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    return v0

    .line 174
    :cond_0
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-direct {p0, v0}, Lapp/patches/ui/NotificationsActivity;->dp(F)I

    move-result v0

    return v0
.end method

.method private static isHindi()Z
    .locals 5

    .line 86
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "app.patches.ui.PermissionsHelper"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isHindi"

    new-array v4, v0, [Ljava/lang/Class;

    .line 87
    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 86
    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 88
    :catchall_0
    move-exception v1

    .line 89
    return v0
.end method

.method private openSystemNotifSettings()V
    .locals 6

    .line 113
    :try_start_0
    const-string v0, "app.patches.ui.PermissionsHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "openAppNotificationSettings"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 114
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    goto :goto_0

    .line 115
    :catchall_0
    move-exception v0

    .line 117
    :goto_0
    return-void
.end method

.method private refreshAllStates(Z)V
    .locals 10

    .line 490
    const-string v0, "isSystemNotificationsEnabled"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lapp/patches/ui/NotificationsActivity;->callPermBool(Ljava/lang/String;Z)Z

    move-result v0

    .line 491
    const-string v2, "isMasterNotificationsEnabled"

    invoke-direct {p0, v2, v1}, Lapp/patches/ui/NotificationsActivity;->callPermBool(Ljava/lang/String;Z)Z

    move-result v2

    .line 492
    const-string v3, "isDownloadProgressEnabled"

    invoke-direct {p0, v3, v1}, Lapp/patches/ui/NotificationsActivity;->callPermBool(Ljava/lang/String;Z)Z

    move-result v3

    .line 493
    const-string v4, "isDownloadCompleteEnabled"

    invoke-direct {p0, v4, v1}, Lapp/patches/ui/NotificationsActivity;->callPermBool(Ljava/lang/String;Z)Z

    move-result v4

    .line 494
    const-string v5, "isSuggestionsEnabled"

    invoke-direct {p0, v5, v1}, Lapp/patches/ui/NotificationsActivity;->callPermBool(Ljava/lang/String;Z)Z

    move-result v5

    .line 495
    const-string v6, "isNotificationWidgetEnabled"

    invoke-direct {p0, v6, v1}, Lapp/patches/ui/NotificationsActivity;->callPermBool(Ljava/lang/String;Z)Z

    move-result v6

    .line 497
    iget-object v7, p0, Lapp/patches/ui/NotificationsActivity;->mSystemOffBanner:Landroid/view/View;

    const/4 v8, 0x0

    if-eqz v7, :cond_1

    .line 498
    iget-object v7, p0, Lapp/patches/ui/NotificationsActivity;->mSystemOffBanner:Landroid/view/View;

    if-eqz v0, :cond_0

    const/16 v9, 0x8

    goto :goto_0

    :cond_0
    move v9, v8

    :goto_0
    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    .line 501
    :cond_1
    iget-object v7, p0, Lapp/patches/ui/NotificationsActivity;->mMasterRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v7, v7, Lapp/patches/ui/NotificationsActivity$SwitchRow;->toggle:Landroid/view/View;

    invoke-direct {p0, v7, v2, p1}, Lapp/patches/ui/NotificationsActivity;->setSwitchChecked(Landroid/view/View;ZZ)V

    .line 502
    iget-object v7, p0, Lapp/patches/ui/NotificationsActivity;->mProgressRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v7, v7, Lapp/patches/ui/NotificationsActivity$SwitchRow;->toggle:Landroid/view/View;

    invoke-direct {p0, v7, v3, p1}, Lapp/patches/ui/NotificationsActivity;->setSwitchChecked(Landroid/view/View;ZZ)V

    .line 503
    iget-object v3, p0, Lapp/patches/ui/NotificationsActivity;->mCompleteRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v3, v3, Lapp/patches/ui/NotificationsActivity$SwitchRow;->toggle:Landroid/view/View;

    invoke-direct {p0, v3, v4, p1}, Lapp/patches/ui/NotificationsActivity;->setSwitchChecked(Landroid/view/View;ZZ)V

    .line 504
    iget-object v3, p0, Lapp/patches/ui/NotificationsActivity;->mSuggestionRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v3, v3, Lapp/patches/ui/NotificationsActivity$SwitchRow;->toggle:Landroid/view/View;

    invoke-direct {p0, v3, v5, p1}, Lapp/patches/ui/NotificationsActivity;->setSwitchChecked(Landroid/view/View;ZZ)V

    .line 505
    iget-object v3, p0, Lapp/patches/ui/NotificationsActivity;->mWidgetRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    iget-object v3, v3, Lapp/patches/ui/NotificationsActivity$SwitchRow;->toggle:Landroid/view/View;

    invoke-direct {p0, v3, v6, p1}, Lapp/patches/ui/NotificationsActivity;->setSwitchChecked(Landroid/view/View;ZZ)V

    .line 507
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity;->mMasterRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    invoke-direct {p0, p1, v0}, Lapp/patches/ui/NotificationsActivity;->setRowForegroundState(Lapp/patches/ui/NotificationsActivity$SwitchRow;Z)V

    .line 508
    if-eqz v0, :cond_2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v1, v8

    .line 509
    :goto_1
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity;->mProgressRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    invoke-direct {p0, p1, v1}, Lapp/patches/ui/NotificationsActivity;->setRowForegroundState(Lapp/patches/ui/NotificationsActivity$SwitchRow;Z)V

    .line 510
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity;->mCompleteRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    invoke-direct {p0, p1, v1}, Lapp/patches/ui/NotificationsActivity;->setRowForegroundState(Lapp/patches/ui/NotificationsActivity$SwitchRow;Z)V

    .line 511
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity;->mSuggestionRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    invoke-direct {p0, p1, v1}, Lapp/patches/ui/NotificationsActivity;->setRowForegroundState(Lapp/patches/ui/NotificationsActivity$SwitchRow;Z)V

    .line 512
    iget-object p1, p0, Lapp/patches/ui/NotificationsActivity;->mWidgetRow:Lapp/patches/ui/NotificationsActivity$SwitchRow;

    invoke-direct {p0, p1, v1}, Lapp/patches/ui/NotificationsActivity;->setRowForegroundState(Lapp/patches/ui/NotificationsActivity$SwitchRow;Z)V

    .line 513
    return-void
.end method

.method private resolveCanvasBg()I
    .locals 6

    .line 121
    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "resolveCanvasBgColor"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 122
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 123
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 125
    :cond_0
    goto :goto_0

    .line 124
    :catchall_0
    move-exception v0

    .line 126
    :goto_0
    const v0, -0xf5f5f3

    return v0
.end method

.method private resolveCardBg()I
    .locals 6

    .line 131
    :try_start_0
    const-string v0, "app.patches.ui.OledModeHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "resolveCardBgColor"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 132
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 133
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 135
    :cond_0
    goto :goto_0

    .line 134
    :catchall_0
    move-exception v0

    .line 136
    :goto_0
    const v0, -0xebebe8

    return v0
.end method

.method private setRowForegroundState(Lapp/patches/ui/NotificationsActivity$SwitchRow;Z)V
    .locals 3

    .line 479
    if-nez p1, :cond_0

    return-void

    .line 481
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    const v1, 0x3ee66666    # 0.45f

    .line 482
    :goto_0
    iget-object v2, p1, Lapp/patches/ui/NotificationsActivity$SwitchRow;->root:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 483
    iget-object v0, p1, Lapp/patches/ui/NotificationsActivity$SwitchRow;->clickRow:Landroid/view/View;

    invoke-virtual {v0, p2}, Landroid/view/View;->setEnabled(Z)V

    .line 484
    iget-object p2, p1, Lapp/patches/ui/NotificationsActivity$SwitchRow;->iconView:Landroid/view/View;

    if-eqz p2, :cond_2

    iget-object p2, p1, Lapp/patches/ui/NotificationsActivity$SwitchRow;->iconView:Landroid/view/View;

    invoke-virtual {p2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 485
    :cond_2
    iget-object p2, p1, Lapp/patches/ui/NotificationsActivity$SwitchRow;->textColumn:Landroid/view/View;

    invoke-virtual {p2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 486
    iget-object p1, p1, Lapp/patches/ui/NotificationsActivity$SwitchRow;->toggle:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 487
    return-void
.end method

.method private setSwitchChecked(Landroid/view/View;ZZ)V
    .locals 5

    .line 152
    if-nez p1, :cond_0

    return-void

    .line 154
    :cond_0
    if-eqz p3, :cond_1

    :try_start_0
    const-string p3, "setCheckedAnimated"

    goto :goto_0

    :cond_1
    const-string p3, "setCheckedInstant"

    .line 155
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, p3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p2, v0, v4

    invoke-virtual {p3, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    goto :goto_1

    .line 156
    :catchall_0
    move-exception p1

    .line 158
    :goto_1
    return-void
.end method

.method private setupWindowChrome()V
    .locals 4

    .line 179
    :try_start_0
    invoke-virtual {p0}, Lapp/patches/ui/NotificationsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 180
    if-nez v0, :cond_0

    return-void

    .line 181
    :cond_0
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 182
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 183
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 184
    invoke-direct {p0}, Lapp/patches/ui/NotificationsActivity;->resolveCanvasBg()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 185
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 186
    nop

    .line 187
    const/16 v3, 0x500

    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 188
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_1

    .line 189
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 192
    :cond_1
    goto :goto_0

    .line 191
    :catchall_0
    move-exception v0

    .line 193
    :goto_0
    return-void
.end method

.method private triggerHaptic(Landroid/view/View;)V
    .locals 6

    .line 162
    :try_start_0
    const-string v0, "app.patches.ui.MikuFxHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "performTak"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/view/View;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 163
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 164
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    goto :goto_0

    .line 165
    :catchall_0
    move-exception p1

    .line 167
    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 197
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 198
    invoke-direct {p0}, Lapp/patches/ui/NotificationsActivity;->setupWindowChrome()V

    .line 199
    invoke-direct {p0}, Lapp/patches/ui/NotificationsActivity;->buildUi()V

    .line 200
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lapp/patches/ui/NotificationsActivity;->refreshAllStates(Z)V

    .line 201
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 205
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 206
    invoke-direct {p0}, Lapp/patches/ui/NotificationsActivity;->resolveCanvasBg()I

    move-result v0

    .line 207
    iget-object v1, p0, Lapp/patches/ui/NotificationsActivity;->mRootView:Landroid/view/View;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lapp/patches/ui/NotificationsActivity;->mRootView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 208
    :cond_0
    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity;->mCardContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/patches/ui/NotificationsActivity;->mCardContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lapp/patches/ui/NotificationsActivity;->applyCardBg(Landroid/view/View;)V

    .line 209
    :cond_1
    invoke-direct {p0}, Lapp/patches/ui/NotificationsActivity;->setupWindowChrome()V

    .line 210
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lapp/patches/ui/NotificationsActivity;->refreshAllStates(Z)V

    .line 211
    return-void
.end method
