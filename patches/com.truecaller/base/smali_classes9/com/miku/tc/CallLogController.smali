.class final Lcom/miku/tc/CallLogController;
.super Ljava/lang/Object;
.source "CallLogController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/miku/tc/CallLogController$CallRowRefs;
    }
.end annotation


# static fields
.field private static final BULK_LIMIT:I = 0x258

.field private static final CACHE_TTL_MS:J = 0x7530L

.field private static final COLOR_BADGE:I = -0x777774

.field private static final COLOR_GREY_ICON:I = -0x797976

.field private static final COLOR_INFO_DARK:I = -0x6e6e6f

.field private static final COLOR_INFO_LIGHT:I = -0x94918b

.field private static final COLOR_NAME_MISSED:I = -0xb2b3

.field private static final COLOR_NAME_NORMAL:I = -0xe0e0f

.field private static final COLOR_RED_ICON:I = -0xb2b3

.field private static final COLOR_SPAM:I = -0x1181de

.field private static final COLOR_SPAM_ICON:I = -0x177ac7

.field private static final COLOR_SUBTITLE:I = -0x6a6a6b

.field private static final COLOR_TIME:I = -0x6d6d6e

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final PAT_DATE_TOK:Ljava/util/regex/Pattern;

.field private static final PAT_SPLIT_DOT:Ljava/util/regex/Pattern;

.field private static final PAT_TIME_TOK:Ljava/util/regex/Pattern;

.field private static volatile sAllList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sFeatureMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sFieldB0Filter:Ljava/lang/reflect/Field;

.field private static sFieldB0List:Ljava/lang/reflect/Field;

.field private static sFieldEventType:Ljava/lang/reflect/Field;

.field private static sFieldItemEvent:Ljava/lang/reflect/Field;

.field private static sFldNumber:Ljava/lang/reflect/Field;

.field private static sFldTitle:Ljava/lang/reflect/Field;

.field private static sFldTs:Ljava/lang/reflect/Field;

.field private static sItemFieldsResolved:Z

.field private static volatile sLastLoadMs:J

.field private static volatile sLoading:Z

.field private static volatile sMissedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sMissedOnly:Z

.field private static sModelRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smapplyToVisibleRows()V
    .locals 0

    invoke-static {}, Lcom/miku/tc/CallLogController;->applyToVisibleRows()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrunBulkQuery(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/miku/tc/CallLogController;->runBulkQuery(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 57
    const-string v0, "\\s*[\u00b7\u2022]\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->PAT_SPLIT_DOT:Ljava/util/regex/Pattern;

    .line 58
    const-string v0, "\\b(am|pm|yesterday|today|mon|tue|wed|thu|fri|sat|sun|jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->PAT_DATE_TOK:Ljava/util/regex/Pattern;

    .line 61
    const-string v0, "\\d{1,2}:\\d{2}.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->PAT_TIME_TOK:Ljava/util/regex/Pattern;

    .line 83
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/miku/tc/CallLogController;->MAIN_HANDLER:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyToVisibleRows()V
    .locals 16

    .line 236
    const-string v1, "|"

    sget-object v2, Lcom/miku/tc/CallLogController;->sFeatureMap:Ljava/util/Map;

    .line 237
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getHistoryList()Landroid/view/ViewGroup;

    move-result-object v3

    .line 238
    if-eqz v2, :cond_f

    if-nez v3, :cond_0

    goto/16 :goto_6

    .line 239
    :cond_0
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    .line 240
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_e

    .line 241
    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 242
    if-nez v0, :cond_1

    move v15, v6

    goto/16 :goto_5

    .line 243
    :cond_1
    const v7, 0x5f4d4ba7

    invoke-virtual {v0, v7}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    .line 244
    instance-of v7, v0, Lcom/miku/tc/CallLogController$CallRowRefs;

    if-nez v7, :cond_2

    move v15, v6

    goto/16 :goto_5

    .line 245
    :cond_2
    move-object v7, v0

    check-cast v7, Lcom/miku/tc/CallLogController$CallRowRefs;

    .line 246
    iget-object v0, v7, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-nez v0, :cond_3

    move v15, v6

    goto/16 :goto_5

    .line 247
    :cond_3
    iget-object v0, v7, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    const v8, 0x5f4d4bb0

    invoke-virtual {v0, v8}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    .line 248
    instance-of v8, v0, Ljava/lang/String;

    if-nez v8, :cond_4

    move v15, v6

    goto/16 :goto_5

    .line 249
    :cond_4
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 250
    if-nez v8, :cond_7

    .line 251
    check-cast v0, Ljava/lang/String;

    .line 252
    const/16 v9, 0x7c

    invoke-virtual {v0, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    .line 253
    if-lez v9, :cond_6

    .line 255
    :try_start_0
    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 256
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 257
    const-wide/16 v13, 0x1

    move v15, v6

    sub-long v5, v11, v13

    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/Integer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 258
    if-nez v5, :cond_5

    add-long/2addr v11, v13

    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v8, v0

    goto :goto_1

    .line 259
    :catchall_0
    move-exception v0

    move-object v8, v5

    goto :goto_1

    .line 258
    :cond_5
    move-object v8, v5

    goto :goto_1

    .line 259
    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    move v15, v6

    :goto_1
    goto :goto_2

    .line 253
    :cond_6
    move v15, v6

    goto :goto_2

    .line 250
    :cond_7
    move v15, v6

    .line 262
    :goto_2
    if-nez v8, :cond_8

    goto :goto_5

    .line 263
    :cond_8
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 264
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v6, v7, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    const v8, 0x5f4d4bb1

    invoke-virtual {v6, v8}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 265
    const/16 v6, 0x8

    if-nez v5, :cond_a

    and-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_9

    goto :goto_3

    :cond_9
    move v5, v6

    goto :goto_4

    :cond_a
    :goto_3
    const/4 v5, 0x0

    .line 266
    :goto_4
    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_b

    const/4 v6, 0x0

    .line 267
    :cond_b
    iget-object v0, v7, Lcom/miku/tc/CallLogController$CallRowRefs;->voWifiBadge:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eq v0, v5, :cond_c

    iget-object v0, v7, Lcom/miku/tc/CallLogController$CallRowRefs;->voWifiBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 268
    :cond_c
    iget-object v0, v7, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eq v0, v6, :cond_d

    iget-object v0, v7, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 240
    :cond_d
    :goto_5
    add-int/lit8 v6, v15, 0x1

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 270
    :cond_e
    return-void

    .line 238
    :cond_f
    :goto_6
    return-void
.end method

.method private static asIv(Landroid/view/View;)Landroid/widget/ImageView;
    .locals 1

    .line 632
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/ImageView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static asTv(Landroid/view/View;)Landroid/widget/TextView;
    .locals 1

    .line 628
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static bindNativeCallRow(Landroid/view/View;Ljava/lang/Object;)V
    .locals 21

    .line 288
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-nez v2, :cond_0

    return-void

    .line 289
    :cond_0
    move-object v2, v0

    check-cast v2, Landroid/view/ViewGroup;

    .line 290
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 292
    const/high16 v0, 0x43300000    # 176.0f

    :try_start_0
    invoke-static {v3, v0}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v0

    .line 293
    const/high16 v4, 0x42ca0000    # 101.0f

    invoke-static {v3, v4}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v4

    .line 294
    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v3, v5}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v5

    .line 295
    const/high16 v6, 0x432b0000    # 171.0f

    invoke-static {v3, v6}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v6

    .line 296
    sget v7, Lcom/miku/tc/UiTheme;->sScreenWidthPx:I

    const v8, 0x44594000    # 869.0f

    invoke-static {v3, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v8

    sub-int/2addr v7, v8

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 298
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 299
    if-eqz v9, :cond_1

    iget v10, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v10, v0, :cond_1

    .line 300
    iput v0, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 301
    invoke-virtual {v2, v9}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    :cond_1
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getMinimumHeight()I

    move-result v9

    if-eq v9, v0, :cond_2

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setMinimumHeight(I)V

    .line 304
    :cond_2
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v0

    if-eqz v0, :cond_4

    .line 305
    :cond_3
    invoke-virtual {v2, v8, v8, v8, v8}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 307
    :cond_4
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 309
    :cond_5
    const v0, 0x5f4d4ba7

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v9

    .line 310
    instance-of v10, v9, Lcom/miku/tc/CallLogController$CallRowRefs;

    if-eqz v10, :cond_6

    check-cast v9, Lcom/miku/tc/CallLogController$CallRowRefs;

    goto :goto_0

    :cond_6
    const/4 v9, 0x0

    .line 311
    :goto_0
    if-nez v9, :cond_7

    .line 312
    invoke-static {v2, v3, v6, v7}, Lcom/miku/tc/CallLogController;->createOverlay(Landroid/view/ViewGroup;Landroid/content/Context;II)Lcom/miku/tc/CallLogController$CallRowRefs;

    move-result-object v9

    .line 313
    invoke-virtual {v2, v0, v9}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 317
    :cond_7
    const v0, 0x7f0a024e

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 318
    if-eqz v0, :cond_a

    .line 319
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 320
    if-eqz v6, :cond_a

    iget v7, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v7, v4, :cond_8

    iget v7, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v7, v4, :cond_a

    .line 321
    :cond_8
    iput v4, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 322
    iput v4, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 323
    instance-of v4, v6, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_9

    .line 324
    move-object v4, v6

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 325
    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 326
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 328
    :cond_9
    invoke-static {v6}, Lcom/miku/tc/CallLogController;->setConstraintVertCenter(Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 334
    :cond_a
    const v0, 0x7f0a0247

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 335
    const v0, 0x7f0a1488

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 336
    const v0, 0x7f0a1460

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 337
    const v0, 0x7f0a0f71

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->hideOnce(Landroid/view/View;)V

    .line 339
    const v0, 0x7f0a0100

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 340
    instance-of v0, v4, Landroid/widget/ImageView;

    if-eqz v0, :cond_d

    .line 341
    move-object v0, v4

    check-cast v0, Landroid/widget/ImageView;

    .line 342
    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v5

    if-eqz v5, :cond_b

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 343
    :cond_b
    invoke-static {v3}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_c

    const v5, -0x6e6e6f

    goto :goto_1

    :cond_c
    const v5, -0x94918b

    .line 344
    :goto_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const v7, 0x5f4d4ba4

    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    .line 345
    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 346
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v7, v5}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 350
    :cond_d
    const v0, 0x7f0a1475

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->asTv(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v5

    .line 351
    const v0, 0x7f0a1322

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->asTv(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v6

    .line 352
    const v0, 0x7f0a03e0

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/miku/tc/CallLogController;->asIv(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object v7

    .line 353
    const v0, 0x7f0a16ae

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v10

    .line 355
    const/4 v0, 0x4

    if-eqz v5, :cond_e

    invoke-virtual {v5}, Landroid/widget/TextView;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_e

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 356
    :cond_e
    if-eqz v6, :cond_f

    invoke-virtual {v6}, Landroid/widget/TextView;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_f

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 357
    :cond_f
    if-eqz v7, :cond_10

    invoke-virtual {v7}, Landroid/widget/ImageView;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_10

    invoke-virtual {v7, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 358
    :cond_10
    if-eqz v10, :cond_11

    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v11

    if-eq v11, v0, :cond_11

    invoke-virtual {v10, v0}, Landroid/view/View;->setVisibility(I)V

    .line 361
    :cond_11
    invoke-static {v1}, Lcom/miku/tc/CallLogController;->resolveItemFields(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 362
    nop

    .line 363
    nop

    .line 364
    nop

    .line 365
    const-string v11, ""

    const-wide/16 v12, 0x0

    if-eqz v1, :cond_15

    .line 367
    :try_start_1
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTitle:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_12

    .line 368
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTitle:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 369
    instance-of v14, v0, Ljava/lang/String;

    if-eqz v14, :cond_12

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object v14, v0

    goto :goto_2

    .line 371
    :cond_12
    move-object v14, v11

    :goto_2
    :try_start_2
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldNumber:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_13

    .line 372
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldNumber:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 373
    instance-of v15, v0, Ljava/lang/String;

    if-eqz v15, :cond_13

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v15, v0

    goto :goto_3

    .line 375
    :cond_13
    move-object v15, v11

    :goto_3
    :try_start_3
    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTs:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_14

    sget-object v0, Lcom/miku/tc/CallLogController;->sFldTs:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    .line 376
    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v15, v11

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v14, v11

    move-object v15, v14

    :cond_14
    :goto_4
    goto :goto_5

    .line 365
    :cond_15
    move-object v14, v11

    move-object v15, v14

    .line 378
    :goto_5
    :try_start_4
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    if-eqz v5, :cond_16

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 379
    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    .line 381
    :cond_16
    if-eqz v6, :cond_17

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_17
    move-object v0, v11

    .line 382
    :goto_6
    if-eqz v10, :cond_18

    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_18

    const/4 v5, 0x1

    goto :goto_7

    :cond_18
    move v5, v8

    .line 385
    :goto_7
    nop

    .line 386
    nop

    .line 387
    const v6, -0xb2b3

    if-eqz v7, :cond_1a

    .line 388
    const v10, 0x5f4d4ba6    # 1.47931E19f

    invoke-virtual {v7, v10}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v10

    .line 389
    const/16 p0, 0x1

    instance-of v1, v10, Ljava/lang/Integer;

    if-eqz v1, :cond_1b

    .line 390
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 391
    const v10, 0x7f06008e

    if-eq v1, v10, :cond_19

    if-eqz v1, :cond_19

    if-eq v1, v6, :cond_19

    invoke-static {v1}, Lcom/miku/tc/CallLogController;->isRed(I)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 392
    :cond_19
    nop

    .line 393
    move/from16 v10, p0

    move v1, v6

    goto :goto_8

    .line 387
    :cond_1a
    const/16 p0, 0x1

    .line 399
    :cond_1b
    const v1, -0x797976

    move v10, v8

    :goto_8
    nop

    .line 400
    nop

    .line 401
    nop

    .line 402
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_24

    .line 403
    sget-object v6, Lcom/miku/tc/CallLogController;->PAT_SPLIT_DOT:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v0

    .line 404
    move v6, v8

    move-object/from16 v16, v11

    move-object/from16 v17, v16

    move-object/from16 v18, v15

    :goto_9
    array-length v8, v0

    if-ge v6, v8, :cond_22

    .line 405
    aget-object v8, v0, v6

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 406
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v19

    if-eqz v19, :cond_1c

    move/from16 v19, v1

    move-object/from16 v20, v4

    goto :goto_c

    .line 407
    :cond_1c
    move/from16 v19, v1

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 408
    move-object/from16 v20, v4

    const-string v4, "spam"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "scam"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "fraud"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "harass"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1d

    goto :goto_b

    .line 410
    :cond_1d
    sget-object v4, Lcom/miku/tc/CallLogController;->PAT_DATE_TOK:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-nez v4, :cond_1f

    sget-object v4, Lcom/miku/tc/CallLogController;->PAT_TIME_TOK:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_a

    .line 412
    :cond_1e
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 413
    move-object/from16 v18, v8

    goto :goto_c

    .line 411
    :cond_1f
    :goto_a
    move-object/from16 v16, v8

    goto :goto_c

    .line 409
    :cond_20
    :goto_b
    move-object/from16 v17, v8

    .line 404
    :cond_21
    :goto_c
    add-int/lit8 v6, v6, 0x1

    move/from16 v1, v19

    move-object/from16 v4, v20

    const/4 v8, 0x0

    goto :goto_9

    .line 416
    :cond_22
    move/from16 v19, v1

    move-object/from16 v20, v4

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_23

    array-length v1, v0

    if-lez v1, :cond_23

    .line 417
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v4, v18

    goto :goto_d

    .line 421
    :cond_23
    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v4, v18

    goto :goto_d

    .line 402
    :cond_24
    move/from16 v19, v1

    move-object/from16 v20, v4

    move-object v0, v11

    move-object v1, v0

    move-object v4, v15

    .line 421
    :goto_d
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_25

    if-nez v10, :cond_25

    .line 422
    const v6, -0x177ac7

    goto :goto_e

    .line 426
    :cond_25
    move/from16 v6, v19

    :goto_e
    invoke-static {v9, v3, v15, v12, v13}, Lcom/miku/tc/CallLogController;->getFeaturesTagged(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;Ljava/lang/String;J)I

    move-result v3

    .line 427
    iget-object v8, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz v8, :cond_26

    .line 428
    iget-object v8, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    const v13, 0x5f4d4bb1

    invoke-virtual {v8, v13, v12}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 430
    :cond_26
    if-nez v5, :cond_28

    and-int/lit8 v5, v3, 0x2

    if-eqz v5, :cond_27

    goto :goto_f

    :cond_27
    const/4 v5, 0x0

    goto :goto_10

    :cond_28
    :goto_f
    move/from16 v5, p0

    .line 431
    :goto_10
    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_29

    move/from16 v3, p0

    goto :goto_11

    :cond_29
    const/4 v3, 0x0

    .line 433
    :goto_11
    iget-object v8, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->nameTv:Landroid/widget/TextView;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 434
    iget-object v8, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->nameTv:Landroid/widget/TextView;

    if-eqz v10, :cond_2a

    const v10, -0xb2b3

    goto :goto_12

    :cond_2a
    const v10, -0xe0e0f

    :goto_12
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 436
    const/16 v8, 0x8

    if-eqz v7, :cond_2c

    invoke-virtual {v7}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_2c

    .line 437
    invoke-virtual {v7}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v10}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v10

    .line 438
    if-eqz v10, :cond_2b

    invoke-virtual {v10}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    goto :goto_13

    :cond_2b
    invoke-virtual {v7}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    :goto_13
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 439
    invoke-virtual {v7, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 440
    iget-object v6, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 441
    iget-object v6, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_2d

    iget-object v6, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_14

    .line 442
    :cond_2c
    iget-object v6, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getVisibility()I

    move-result v6

    if-eq v6, v8, :cond_2d

    .line 443
    iget-object v6, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_15

    .line 442
    :cond_2d
    :goto_14
    nop

    .line 446
    :goto_15
    if-eqz v5, :cond_2e

    const/4 v5, 0x0

    goto :goto_16

    :cond_2e
    move v5, v8

    .line 447
    :goto_16
    iget-object v6, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->voWifiBadge:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getVisibility()I

    move-result v6

    if-eq v6, v5, :cond_2f

    iget-object v6, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->voWifiBadge:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 448
    :cond_2f
    if-eqz v3, :cond_30

    const/4 v3, 0x0

    goto :goto_17

    :cond_30
    move v3, v8

    .line 449
    :goto_17
    iget-object v5, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getVisibility()I

    move-result v5

    if-eq v5, v3, :cond_31

    iget-object v5, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 451
    :cond_31
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    goto :goto_18

    :cond_32
    move-object v11, v4

    .line 452
    :goto_18
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_33

    .line 453
    iget-object v3, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 454
    iget-object v3, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_34

    iget-object v3, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_19

    .line 455
    :cond_33
    iget-object v3, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-eq v3, v8, :cond_34

    .line 456
    iget-object v3, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 459
    :cond_34
    :goto_19
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_35

    .line 460
    iget-object v3, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    iget-object v1, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_36

    iget-object v1, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1a

    .line 462
    :cond_35
    iget-object v1, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-eq v1, v8, :cond_36

    .line 463
    iget-object v1, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 466
    :cond_36
    :goto_1a
    iget-object v1, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->timeTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 470
    iget-object v1, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz v1, :cond_37

    iget-object v1, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v0, v0, -0x2

    if-ge v1, v0, :cond_37

    .line 471
    iget-object v0, v9, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 472
    if-eqz v20, :cond_37

    invoke-virtual/range {v20 .. v20}, Landroid/view/View;->bringToFront()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1b

    .line 474
    :catchall_3
    move-exception v0

    :cond_37
    :goto_1b
    nop

    .line 475
    return-void
.end method

.method private static createOverlay(Landroid/view/ViewGroup;Landroid/content/Context;II)Lcom/miku/tc/CallLogController$CallRowRefs;
    .locals 17

    .line 478
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p3

    new-instance v4, Lcom/miku/tc/CallLogController$CallRowRefs;

    const/4 v0, 0x0

    invoke-direct {v4, v0}, Lcom/miku/tc/CallLogController$CallRowRefs;-><init>(Lcom/miku/tc/CallLogController-IA;)V

    .line 479
    invoke-static {v2}, Lcom/miku/tc/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    .line 480
    const v5, 0x26ffffff

    const/high16 v6, 0x18000000

    if-eqz v0, :cond_0

    move v7, v5

    goto :goto_0

    :cond_0
    move v7, v6

    .line 481
    :goto_0
    const/high16 v8, 0x432b0000    # 171.0f

    invoke-static {v2, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v8

    .line 482
    new-instance v9, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;

    invoke-direct {v9, v8, v3, v7}, Lcom/miku/tc/HeaderAndDockViews$NativeRowDividerDrawable;-><init>(III)V

    .line 484
    const/4 v7, -0x1

    :try_start_0
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;

    .line 485
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v5, v6

    :goto_1
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-direct {v8, v0, v9, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 484
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    goto :goto_2

    .line 489
    :catchall_0
    move-exception v0

    .line 490
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 492
    :goto_2
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 493
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 494
    const/16 v6, 0x10

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 495
    const/4 v8, 0x0

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 497
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 498
    const/high16 v10, 0x42220000    # 40.5f

    invoke-static {v2, v10}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v9, v8, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 499
    const/16 v10, 0x1f4

    invoke-static {v10}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 500
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 501
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 502
    const v10, -0xe0e0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 503
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v10, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 508
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 509
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 511
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 512
    const/high16 v12, 0x41f00000    # 30.0f

    invoke-static {v2, v12}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v12

    .line 513
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 514
    const/4 v12, 0x5

    invoke-static {v2, v12}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 515
    invoke-virtual {v10, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    const-string v13, "Vo\nWiFi"

    const/high16 v14, 0x41800000    # 16.0f

    invoke-static {v2, v13, v14, v8}, Lcom/miku/tc/CallLogController;->makeBadge(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v13

    .line 518
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 521
    const/4 v15, 0x4

    invoke-static {v2, v15}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v15

    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 522
    invoke-virtual {v10, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 524
    const-string v14, "HD"

    const/high16 v15, 0x419c0000    # 19.5f

    invoke-static {v2, v14, v15, v5}, Lcom/miku/tc/CallLogController;->makeBadge(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v14

    .line 525
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 528
    invoke-static {v2, v12}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v12

    iput v12, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 529
    invoke-virtual {v10, v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 532
    const/high16 v15, 0x42060000    # 33.5f

    invoke-static {v2, v15}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v12, v8, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 533
    const/16 v16, 0x190

    invoke-static/range {v16 .. v16}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 534
    const v15, -0x6a6a6b

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 535
    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 536
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 537
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    new-instance v15, Landroid/widget/FrameLayout;

    invoke-direct {v15, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 542
    invoke-virtual {v15, v8}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 543
    invoke-virtual {v15, v8}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 545
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 548
    const/4 v7, 0x2

    invoke-static {v2, v7}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 549
    invoke-virtual {v0, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 552
    const/high16 v7, 0x41f80000    # 31.0f

    invoke-static {v2, v7}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 553
    invoke-static/range {v16 .. v16}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 554
    const v7, -0x1181de

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 555
    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 556
    const/16 v7, 0x8

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 557
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v7, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    const/high16 v7, 0x43600000    # 224.0f

    invoke-static {v2, v7}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v7

    add-int/2addr v7, v3

    .line 562
    move/from16 v11, p2

    invoke-virtual {v0, v11, v8, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 563
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v0, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 567
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 568
    const/high16 v7, 0x42000000    # 32.0f

    invoke-static {v2, v7}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v0, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 569
    invoke-static/range {v16 .. v16}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 570
    const v7, -0x6d6d6e

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 571
    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 572
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const v8, 0x800015

    const/4 v10, -0x2

    invoke-direct {v7, v10, v10, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 576
    const/high16 v8, 0x43000000    # 128.0f

    invoke-static {v2, v8}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v2, v3

    iput v2, v7, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 577
    invoke-virtual {v15, v0, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v2, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v15, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 583
    iput-object v15, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    .line 584
    iput-object v9, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->nameTv:Landroid/widget/TextView;

    .line 585
    iput-object v6, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->dirIcon:Landroid/widget/ImageView;

    .line 586
    iput-object v13, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->voWifiBadge:Landroid/widget/TextView;

    .line 587
    iput-object v14, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->hdBadge:Landroid/widget/TextView;

    .line 588
    iput-object v12, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->detailTv:Landroid/widget/TextView;

    .line 589
    iput-object v5, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->spamTv:Landroid/widget/TextView;

    .line 590
    iput-object v0, v4, Lcom/miku/tc/CallLogController$CallRowRefs;->timeTv:Landroid/widget/TextView;

    .line 591
    return-object v4
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .locals 4

    .line 180
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sLoading:Z

    if-eqz v0, :cond_0

    return-void

    .line 181
    :cond_0
    sget-object v0, Lcom/miku/tc/CallLogController;->sFeatureMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/miku/tc/CallLogController;->sLastLoadMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    return-void

    .line 182
    :cond_1
    const-string v0, "android.permission.READ_CALL_LOG"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 183
    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/CallLogController;->sLoading:Z

    .line 184
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 185
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/miku/tc/CallLogController$1;

    invoke-direct {v1, p0}, Lcom/miku/tc/CallLogController$1;-><init>(Landroid/content/Context;)V

    const-string p0, "MikuCallLogBulk"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 190
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 191
    return-void
.end method

.method static getFeatures(Landroid/content/Context;Ljava/lang/String;J)I
    .locals 1

    .line 150
    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2, p3}, Lcom/miku/tc/CallLogController;->getFeaturesTagged(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;Ljava/lang/String;J)I

    move-result p0

    return p0
.end method

.method private static getFeaturesTagged(Lcom/miku/tc/CallLogController$CallRowRefs;Landroid/content/Context;Ljava/lang/String;J)I
    .locals 5

    .line 165
    const v0, 0x5f4d4bb0

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 171
    :cond_0
    const-wide/32 v1, 0xea60

    div-long v1, p3, v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 172
    if-eqz p0, :cond_1

    iget-object v2, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz v2, :cond_1

    .line 173
    iget-object p0, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 175
    :cond_1
    invoke-static {p1}, Lcom/miku/tc/CallLogController;->ensureLoaded(Landroid/content/Context;)V

    .line 176
    sget-object p0, Lcom/miku/tc/CallLogController;->sFeatureMap:Ljava/util/Map;

    invoke-static {p0, p2, p3, p4}, Lcom/miku/tc/CallLogController;->lookupFeatures(Ljava/util/Map;Ljava/lang/String;J)I

    move-result p0

    return p0

    .line 166
    :cond_2
    :goto_0
    if-eqz p0, :cond_3

    iget-object p1, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 167
    iget-object p0, p0, Lcom/miku/tc/CallLogController$CallRowRefs;->overlay:Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 169
    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static hideOnce(Landroid/view/View;)V
    .locals 2

    .line 624
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 625
    :cond_0
    return-void
.end method

.method private static isBlue(I)Z
    .locals 2

    .line 644
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    const/16 v1, 0xa0

    if-le v0, v1, :cond_0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result p0

    const/16 v0, 0x82

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isGreen(I)Z
    .locals 2

    .line 640
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    const/16 v1, 0x8c

    if-le v0, v1, :cond_0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result p0

    const/16 v0, 0x82

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isMissedOnly()Z
    .locals 1

    .line 88
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    return v0
.end method

.method private static isRed(I)Z
    .locals 2

    .line 636
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/16 v1, 0xb4

    if-le v0, v1, :cond_0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    const/16 v1, 0x78

    if-ge v0, v1, :cond_0

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    if-ge p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static lookupFeatures(Ljava/util/Map;Ljava/lang/String;J)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "J)I"
        }
    .end annotation

    .line 154
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    const-wide/32 v1, 0xea60

    div-long/2addr p2, v1

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 157
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 158
    :cond_1
    const-wide/16 v3, 0x1

    sub-long v5, p2, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 159
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 160
    :cond_2
    add-long/2addr p2, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 161
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_3
    return v0

    .line 154
    :cond_4
    :goto_0
    return v0
.end method

.method private static makeBadge(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 3

    .line 595
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 596
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 597
    const p1, -0x777774

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 598
    const/16 v1, 0x258

    invoke-static {v1}, Lcom/miku/tc/UiTheme;->font(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 599
    invoke-static {p0, p2}, Lcom/miku/tc/UiTheme;->refPx(Landroid/content/Context;F)I

    move-result p2

    int-to-float p2, p2

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 600
    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 601
    const/4 p2, 0x0

    const v2, 0x3f59999a    # 0.85f

    invoke-virtual {v0, p2, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 602
    if-eqz p3, :cond_0

    .line 603
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 604
    const/4 p3, 0x2

    invoke-static {p0, p3}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 605
    sget p3, Lcom/miku/tc/UiTheme;->sDensity:F

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr p3, v2

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/4 v2, 0x1

    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-virtual {p2, p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 606
    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 607
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 608
    const/4 p1, 0x3

    invoke-static {p0, p1}, Lcom/miku/tc/UiTheme;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 609
    invoke-virtual {v0, p0, v1, p0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 611
    :cond_0
    const/16 p0, 0x8

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 612
    return-object v0
.end method

.method static markCallIconColor(Landroid/widget/ImageView;I)V
    .locals 1

    .line 273
    if-eqz p0, :cond_0

    const v0, 0x5f4d4ba6    # 1.47931E19f

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 274
    :cond_0
    return-void
.end method

.method static onCallsListUpdated(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 92
    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_0
    if-eqz p0, :cond_3

    .line 95
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/miku/tc/CallLogController;->sModelRef:Ljava/lang/ref/WeakReference;

    .line 96
    sget-object v0, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "c"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    .line 97
    :cond_1
    sget-object v0, Lcom/miku/tc/CallLogController;->sFieldB0Filter:Ljava/lang/reflect/Field;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "b"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFieldB0Filter:Ljava/lang/reflect/Field;

    .line 98
    :cond_2
    sget-object v0, Lcom/miku/tc/CallLogController;->sFieldB0Filter:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 99
    if-eqz p0, :cond_3

    const-string v0, "NONE"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 100
    return-object p1

    .line 103
    :cond_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 105
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 106
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_9

    .line 107
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 108
    if-nez v3, :cond_4

    goto :goto_1

    .line 109
    :cond_4
    sget-object v4, Lcom/miku/tc/CallLogController;->sFieldItemEvent:Ljava/lang/reflect/Field;

    if-nez v4, :cond_5

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "a"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Lcom/miku/tc/CallLogController;->sFieldItemEvent:Ljava/lang/reflect/Field;

    .line 110
    :cond_5
    sget-object v4, Lcom/miku/tc/CallLogController;->sFieldItemEvent:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 111
    if-nez v4, :cond_6

    goto :goto_1

    .line 112
    :cond_6
    sget-object v5, Lcom/miku/tc/CallLogController;->sFieldEventType:Ljava/lang/reflect/Field;

    if-nez v5, :cond_7

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "t"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    sput-object v5, Lcom/miku/tc/CallLogController;->sFieldEventType:Ljava/lang/reflect/Field;

    .line 113
    :cond_7
    sget-object v5, Lcom/miku/tc/CallLogController;->sFieldEventType:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_8

    .line 114
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    :cond_8
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 117
    :cond_9
    sput-object p0, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    .line 118
    sput-object v0, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    .line 119
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 120
    sget-boolean p1, Lcom/miku/tc/CallLogController;->sMissedOnly:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_a

    move-object p0, v0

    :cond_a
    return-object p0

    .line 121
    :catchall_0
    move-exception p0

    .line 122
    return-object p1
.end method

.method private static resolveItemFields(Ljava/lang/Object;)V
    .locals 1

    .line 277
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sItemFieldsResolved:Z

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_1

    .line 278
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miku/tc/CallLogController;->sItemFieldsResolved:Z

    .line 280
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 281
    const-string v0, "d"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFldTitle:Ljava/lang/reflect/Field;

    .line 282
    const-string v0, "e"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/miku/tc/CallLogController;->sFldNumber:Ljava/lang/reflect/Field;

    .line 283
    const-string v0, "k"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Lcom/miku/tc/CallLogController;->sFldTs:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 284
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 285
    return-void

    .line 277
    :cond_1
    :goto_1
    return-void
.end method

.method private static runBulkQuery(Landroid/content/Context;)V
    .locals 10

    .line 194
    new-instance v1, Ljava/util/HashMap;

    const/16 v0, 0x200

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 195
    nop

    .line 197
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Landroid/provider/CallLog$Calls;->CONTENT_URI:Landroid/net/Uri;

    const-string p0, "number"

    const-string v0, "date"

    const-string v6, "features"

    filled-new-array {p0, v0, v6}, [Ljava/lang/String;

    move-result-object v6

    const-string v9, "date DESC"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 204
    move p0, v2

    .line 205
    :goto_0
    if-eqz v3, :cond_4

    const/16 v0, 0x258

    if-ge p0, v0, :cond_4

    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 206
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 207
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 208
    const/4 v4, 0x1

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    const-wide/32 v7, 0xea60

    div-long/2addr v5, v7

    .line 209
    const/4 v7, 0x2

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 210
    and-int/lit8 v9, v8, 0x4

    if-eqz v9, :cond_0

    goto :goto_1

    :cond_0
    move v4, v2

    .line 211
    :goto_1
    and-int/lit8 v8, v8, 0x8

    if-eqz v8, :cond_1

    goto :goto_2

    :cond_1
    move v7, v2

    :goto_2
    or-int/2addr v4, v7

    .line 212
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "|"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 213
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 214
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    or-int/2addr v4, v5

    :cond_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 216
    :cond_3
    add-int/lit8 p0, p0, 0x1

    .line 217
    goto :goto_0

    .line 220
    :cond_4
    if-eqz v3, :cond_5

    .line 221
    :goto_3
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_4

    .line 218
    :catchall_1
    move-exception v0

    .line 220
    if-eqz v3, :cond_5

    .line 221
    goto :goto_3

    .line 224
    :cond_5
    :goto_4
    sput-object v1, Lcom/miku/tc/CallLogController;->sFeatureMap:Ljava/util/Map;

    .line 225
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/miku/tc/CallLogController;->sLastLoadMs:J

    .line 226
    sput-boolean v2, Lcom/miku/tc/CallLogController;->sLoading:Z

    .line 227
    sget-object p0, Lcom/miku/tc/CallLogController;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v0, Lcom/miku/tc/CallLogController$2;

    invoke-direct {v0}, Lcom/miku/tc/CallLogController$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 233
    return-void
.end method

.method private static setConstraintVertCenter(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 3

    .line 617
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 618
    const-string v1, "topToTop"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 619
    const-string v1, "bottomToBottom"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 620
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 621
    return-void
.end method

.method static setMissedOnly(Z)V
    .locals 6

    .line 127
    sget-boolean v0, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    if-ne v0, p0, :cond_0

    return-void

    .line 128
    :cond_0
    sput-boolean p0, Lcom/miku/tc/CallLogController;->sMissedOnly:Z

    .line 129
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/miku/tc/BlurEngine;->markDirty(Z)V

    .line 131
    :try_start_0
    sget-object v1, Lcom/miku/tc/CallLogController;->sModelRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/miku/tc/CallLogController;->sModelRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 132
    :goto_0
    if-eqz p0, :cond_2

    sget-object p0, Lcom/miku/tc/CallLogController;->sMissedList:Ljava/util/List;

    goto :goto_1

    :cond_2
    sget-object p0, Lcom/miku/tc/CallLogController;->sAllList:Ljava/util/List;

    .line 133
    :goto_1
    if-eqz v1, :cond_3

    sget-object v2, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_3

    if-eqz p0, :cond_3

    .line 134
    sget-object v2, Lcom/miku/tc/CallLogController;->sFieldB0List:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 136
    :catchall_0
    move-exception p0

    :cond_3
    :goto_2
    nop

    .line 138
    invoke-static {}, Lcom/miku/tc/ModernUiHelper;->getHistoryList()Landroid/view/ViewGroup;

    move-result-object p0

    .line 139
    if-nez p0, :cond_4

    return-void

    .line 141
    :cond_4
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getAdapter"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 142
    if-eqz v1, :cond_5

    .line 143
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "notifyDataSetChanged"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "scrollToPosition"

    new-array v0, v0, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v0, v3

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    .line 146
    :catchall_1
    move-exception p0

    :goto_3
    nop

    .line 147
    return-void
.end method
